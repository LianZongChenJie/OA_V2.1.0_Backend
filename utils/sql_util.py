import json
from datetime import date, datetime, time
from decimal import Decimal, InvalidOperation
from numbers import Number
from uuid import UUID

from sqlalchemy import String, cast, distinct, event, func, literal, text
from sqlalchemy.engine import Engine
from sqlalchemy.sql.dml import Insert, Update

from config.env import DataBaseConfig


def group_concat(column, separator: str = ',', is_distinct: bool = False):
    """
    字符串聚合，兼容 MySQL 的 group_concat 与 PostgreSQL 的 string_agg

    :param column: 待聚合的列
    :param separator: 分隔符
    :param is_distinct: 是否去重
    :return: SQLAlchemy 表达式
    """
    target = distinct(column) if is_distinct else column
    if DataBaseConfig.db_type == 'postgresql':
        return func.string_agg(target, literal(separator))
    return func.group_concat(target, literal(separator))


def find_in_set(value, column):
    """
    判断 value 是否存在于逗号分隔的 column 中，兼容 MySQL 的 find_in_set

    :param value: 待查找的值（可为字面量或列表达式）
    :param column: 逗号分隔的字符串列
    :return: SQLAlchemy 布尔表达式
    """
    if DataBaseConfig.db_type == 'postgresql':
        # 标量统一转字符串，避免 asyncpg 对 varchar 参数做严格类型校验
        if isinstance(value, bool):
            value = '1' if value else '0'
        elif isinstance(value, Number):
            value = str(value)
        return func.concat(',', cast(column, String), ',').like(
            func.concat('%,', cast(value, String), ',%')
        )
    return func.find_in_set(value, column) > 0


def raw_find_in_set(column: str, value) -> str:
    """
    生成原始 SQL 条件片段：判断 value 是否在逗号分隔的 column 中

    :param column: 列名（可带表别名，如 c.share_ids）
    :param value: 整数值
    :return: SQL 条件字符串
    """
    if DataBaseConfig.db_type == 'postgresql':
        return f"(',' || {column} || ',') LIKE '%,{value},%'"
    return f"FIND_IN_SET({value}, {column}) > 0"


def unix_to_char(column: str, format_str: str) -> str:
    """
    将 Unix 时间戳格式化为字符串的 SQL 片段，兼容 MySQL 的 FROM_UNIXTIME

    :param column: 时间戳列（SQL 片段）
    :param format_str: MySQL 格式串，如 '%Y-%m-%d %H:%i:%s'
    :return: SQL 片段
    """
    if DataBaseConfig.db_type == 'postgresql':
        pg_format = (
            format_str.replace('%Y', 'YYYY')
            .replace('%m', 'MM')
            .replace('%d', 'DD')
            .replace('%H', 'HH24')
            .replace('%i', 'MI')
            .replace('%s', 'SS')
        )
        return f"to_char(to_timestamp({column}) AT TIME ZONE 'Asia/Shanghai', '{pg_format}')"
    return f"FROM_UNIXTIME({column}, '{format_str}')"


def coerce_model_values(model_cls, values: dict) -> dict:
    """
    按 ORM 列类型规范化写入值，解决 Pydantic 序列化后的字符串与 PostgreSQL 严格参数类型不匹配的问题

    :param model_cls: SQLAlchemy 模型类
    :param values: 待写入的字段字典
    :return: 规范化后的字段字典
    """
    result = dict(values)
    coerce_table_values(model_cls.__table__, result)
    return result


def coerce_table_values(table, values: dict) -> dict:
    """
    按表列类型就地规范化写入值（字符串日期时间/数字转为对应 Python 类型）

    :param table: SQLAlchemy Table 对象
    :param values: 待写入的字段字典（就地修改）
    :return: 规范化后的字段字典
    """
    from datetime import datetime
    from decimal import Decimal, InvalidOperation

    from sqlalchemy import BigInteger, Date, DateTime, Float, Integer, Numeric, SmallInteger

    for key, value in list(values.items()):
        column = table.columns.get(key)
        if column is None or value is None:
            continue
        if isinstance(column.type, String) and isinstance(value, (int, float, Decimal)) and not isinstance(value, bool):
            values[key] = str(int(value)) if isinstance(value, float) and value.is_integer() else str(value)
            continue
        if not isinstance(value, str):
            continue
        text = value.strip()
        try:
            if isinstance(column.type, (DateTime, Date)):
                values[key] = datetime.fromisoformat(text) if text else None
            elif isinstance(column.type, (Integer, BigInteger, SmallInteger)):
                values[key] = int(float(text)) if text else None
            elif isinstance(column.type, Float):
                values[key] = float(text) if text else None
            elif isinstance(column.type, Numeric):
                values[key] = Decimal(text) if text else None
        except (ValueError, InvalidOperation):
            continue
    return values


# ------------------------------------------------------------------
# 数据库表/字段类型缓存与写入参数类型规范化
# ------------------------------------------------------------------

# {table_name: {column_name: category}}
_SCHEMA_TYPE_CACHE: dict[str, dict[str, str]] = {}

_INT_TYPES = {'smallint', 'integer', 'bigint', 'int2', 'int4', 'int8'}
_STR_TYPES = {'character varying', 'character', 'varchar', 'text', 'bpchar', 'name', 'citext'}
_NUMERIC_TYPES = {'numeric', 'decimal', 'real', 'double precision', 'float4', 'float8'}
_DATETIME_TYPES = {'timestamp without time zone', 'timestamp with time zone', 'timestamp'}
_DATE_TYPES = {'date'}
_TIME_TYPES = {'time without time zone', 'time with time zone', 'time'}


def _type_category(data_type: str) -> str:
    """将数据库字段类型归类，便于统一转换"""
    data_type = (data_type or '').lower()
    if data_type in _INT_TYPES:
        return 'int'
    if data_type in _STR_TYPES:
        return 'str'
    if data_type in _NUMERIC_TYPES:
        return 'numeric'
    if data_type in _DATETIME_TYPES:
        return 'datetime'
    if data_type in _DATE_TYPES:
        return 'date'
    if data_type in _TIME_TYPES:
        return 'time'
    if data_type in ('boolean', 'bool'):
        return 'bool'
    if data_type in ('json', 'jsonb'):
        return 'json'
    if data_type == 'bytea':
        return 'bytes'
    return 'other'


def build_schema_type_cache(rows) -> int:
    """
    根据 information_schema 查询结果构建表字段类型缓存

    :param rows: (table_name, column_name, data_type) 可迭代对象
    :return: 缓存的表数量
    """
    cache: dict[str, dict[str, str]] = {}
    for table_name, column_name, data_type in rows:
        cache.setdefault(table_name, {})[column_name] = _type_category(data_type)
    _SCHEMA_TYPE_CACHE.clear()
    _SCHEMA_TYPE_CACHE.update(cache)
    return len(cache)


async def init_schema_type_cache(conn) -> int:
    """
    应用启动时缓存所有表及字段类型

    :param conn: AsyncConnection
    :return: 缓存的表数量
    """
    if DataBaseConfig.db_type != 'postgresql':
        return 0
    result = await conn.execute(
        text(
            """
            SELECT table_name, column_name, data_type
            FROM information_schema.columns
            WHERE table_schema NOT IN ('pg_catalog', 'information_schema')
            """
        )
    )
    return build_schema_type_cache(result.all())


def get_schema_type_cache() -> dict[str, dict[str, str]]:
    """获取当前表字段类型缓存"""
    return _SCHEMA_TYPE_CACHE


def _coerce_value(category: str, value):
    """按数据库字段类型转换单个值"""
    if value is None or category in ('other', 'bytes'):
        return value
    try:
        if category == 'str':
            if isinstance(value, bool):
                return '1' if value else '0'
            if isinstance(value, int):
                return str(value)
            if isinstance(value, float):
                return str(int(value)) if value.is_integer() else str(value)
            if isinstance(value, Decimal):
                return str(value)
            if isinstance(value, datetime):
                return value.strftime('%Y-%m-%d %H:%M:%S')
            if isinstance(value, date):
                return value.isoformat()
            if isinstance(value, UUID):
                return str(value)
            return value
        if category == 'int':
            if isinstance(value, bool):
                return int(value)
            if isinstance(value, str):
                text_value = value.strip()
                return int(float(text_value)) if text_value else None
            if isinstance(value, float):
                return int(value) if value.is_integer() else value
            return value
        if category == 'numeric':
            if isinstance(value, str):
                text_value = value.strip()
                return Decimal(text_value) if text_value else None
            return value
        if category == 'datetime':
            if isinstance(value, str):
                text_value = value.strip()
                return datetime.fromisoformat(text_value.replace('Z', '+00:00')) if text_value else None
            if isinstance(value, date) and not isinstance(value, datetime):
                return datetime.combine(value, time.min)
            return value
        if category == 'date':
            if isinstance(value, str):
                text_value = value.strip()
                return date.fromisoformat(text_value[:10]) if text_value else None
            if isinstance(value, datetime):
                return value.date()
            return value
        if category == 'time':
            if isinstance(value, str):
                text_value = value.strip()
                return time.fromisoformat(text_value) if text_value else None
            return value
        if category == 'bool':
            if isinstance(value, bool):
                return value
            if isinstance(value, int):
                return bool(value)
            if isinstance(value, str):
                return value.strip().lower() in ('1', 'true', 't', 'yes', 'y', '是')
            return value
        if category == 'json':
            if isinstance(value, str):
                try:
                    return json.loads(value)
                except (ValueError, TypeError):
                    return value
            return value
    except (ValueError, TypeError, InvalidOperation):
        return value
    return value


def coerce_values_by_table(table_name: str, values: dict) -> dict:
    """
    按缓存中的表字段类型就地规范化写入值

    :param table_name: 表名
    :param values: 待写入字段字典
    :return: 规范化后的字段字典
    """
    column_types = _SCHEMA_TYPE_CACHE.get(table_name)
    if not column_types:
        return values
    for key, value in list(values.items()):
        category = column_types.get(key)
        if category:
            values[key] = _coerce_value(category, value)
    return values


_HOOK_REGISTERED = False


def register_sql_type_coercion() -> None:
    """
    注册 SQLAlchemy 执行前钩子：按缓存的字段类型转换 DML 参数

    覆盖 ORM flush 与 Core insert/update 两种写入方式。
    """
    global _HOOK_REGISTERED
    if _HOOK_REGISTERED:
        return

    @event.listens_for(Engine, 'before_execute', retval=True)
    def _coerce_dml_params(conn, clauseelement, multiparams, params, execution_options):
        if not _SCHEMA_TYPE_CACHE or not isinstance(clauseelement, (Insert, Update)):
            return clauseelement, multiparams, params
        table = getattr(clauseelement, 'table', None)
        if table is None:
            return clauseelement, multiparams, params
        column_types = _SCHEMA_TYPE_CACHE.get(table.name)
        if not column_types:
            return clauseelement, multiparams, params

        def _fix(parameters):
            if isinstance(parameters, dict):
                return coerce_values_by_table(table.name, dict(parameters))
            return parameters

        if multiparams:
            multiparams = tuple(_fix(item) for item in multiparams)
        if params:
            params = _fix(params)
        return clauseelement, multiparams, params

    _HOOK_REGISTERED = True
