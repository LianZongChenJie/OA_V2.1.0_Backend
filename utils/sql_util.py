import json
import re
from datetime import date, datetime, time
from decimal import Decimal, InvalidOperation
from numbers import Number
from uuid import UUID

from sqlalchemy import (
    BigInteger,
    Boolean,
    Column,
    Date,
    DateTime,
    LargeBinary,
    Numeric,
    Select,
    String,
    Time,
    cast,
    desc,
    distinct,
    event,
    func,
    literal,
    text,
    update,
)
from sqlalchemy.engine import Engine
from sqlalchemy.sql.dml import Delete, Insert, Update
from sqlalchemy.sql.elements import BinaryExpression, BindParameter
from sqlalchemy.sql.functions import Function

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


def like_text(column, keyword):
    """
    对数值等非字符列（如主键 id、bigint 手机号）做模糊匹配

    PostgreSQL 不存在 bigint ~~ character varying 运算符，直接对数值列调用
    ``like`` 会抛出 “operator does not exist”；关键词含中文时也无法隐式转成数值。
    这里统一把列转成文本后再匹配，兼容中英文关键词。

    :param column: 待匹配的列
    :param keyword: 关键词（无需自带 %）
    :return: SQLAlchemy 布尔表达式
    """
    return cast(column, String).like(f'%{keyword}%')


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

# {table_name: [primary_key_column, ...]}，用于查询时追加主键倒序兜底排序
_SCHEMA_PK_CACHE: dict[str, list[str]] = {}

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
    应用启动时缓存所有表及字段类型，同时缓存每张表的主键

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
    table_count = build_schema_type_cache(result.all())

    pk_result = await conn.execute(
        text(
            """
            SELECT tc.table_name, kcu.column_name
            FROM information_schema.table_constraints tc
            JOIN information_schema.key_column_usage kcu
              ON tc.constraint_name = kcu.constraint_name
             AND tc.table_schema = kcu.table_schema
             AND tc.table_name = kcu.table_name
            WHERE tc.constraint_type = 'PRIMARY KEY'
              AND tc.table_schema NOT IN ('pg_catalog', 'information_schema')
            ORDER BY tc.table_name, kcu.ordinal_position
            """
        )
    )
    build_schema_pk_cache(pk_result.all())
    return table_count


def build_schema_pk_cache(rows) -> int:
    """
    根据 information_schema 查询结果构建表主键缓存

    :param rows: (table_name, column_name) 可迭代对象，按主键顺序排列
    :return: 缓存的表数量
    """
    cache: dict[str, list[str]] = {}
    for table_name, column_name in rows:
        cache.setdefault(table_name, []).append(column_name)
    _SCHEMA_PK_CACHE.clear()
    _SCHEMA_PK_CACHE.update(cache)
    return len(cache)


def get_schema_pk_cache() -> dict[str, list[str]]:
    """获取当前表主键缓存"""
    return _SCHEMA_PK_CACHE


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


def _as_query_column(element):
    """从表达式操作数中提取列对象（兼容 ORM 属性）"""
    if isinstance(element, Column):
        return element
    clause_element = getattr(element, '__clause_element__', None)
    if callable(clause_element):
        column = clause_element()
        if isinstance(column, Column):
            return column
    return None


def _iter_column_bind_pairs(clause):
    """遍历表达式树，找出「列 与 绑定参数」的成对关系"""
    stack = [clause]
    while stack:
        node = stack.pop()
        if isinstance(node, BinaryExpression):
            left, right = node.left, node.right
            column = _as_query_column(left)
            if column is not None and isinstance(right, BindParameter):
                yield column, right
            else:
                column = _as_query_column(right)
                if column is not None and isinstance(left, BindParameter):
                    yield column, left
        get_children = getattr(node, 'get_children', None)
        if get_children is not None:
            stack.extend(get_children())


def _coerce_bind_value(category: str, value):
    """按字段类型转换绑定参数值，兼容 IN 列表"""
    if isinstance(value, (list, tuple, set)):
        return [_coerce_value(category, item) for item in value]
    return _coerce_value(category, value)


# 字段类型类别对应的 SQLAlchemy 类型，用于修正绑定参数的 SQL 类型
_TYPE_CATEGORY_SA_TYPES = {
    'int': BigInteger(),
    'str': String(),
    'numeric': Numeric(),
    'datetime': DateTime(),
    'date': Date(),
    'time': Time(),
    'bool': Boolean(),
    'bytes': LargeBinary(),
}


def coerce_select_bind_params(clause, params) -> None:
    """
    按缓存中的字段类型规范化 SELECT 表达式中的绑定参数

    既转换参数值，又修正绑定参数的 SQL 类型，避免 asyncpg 按错误的
    参数类型生成 ``$1::VARCHAR`` 等占位符后，PostgreSQL 抛出
    “operator does not exist: bigint = character varying”。
    """
    if not _SCHEMA_TYPE_CACHE:
        return
    for column, bind in _iter_column_bind_pairs(clause):
        table = getattr(column, 'table', None)
        if table is None:
            continue
        category = _SCHEMA_TYPE_CACHE.get(table.name, {}).get(column.name)
        if not category:
            continue
        sa_type = _TYPE_CATEGORY_SA_TYPES.get(category)
        if sa_type is not None:
            bind.type = sa_type
        if isinstance(params, dict) and bind.key in params:
            params[bind.key] = _coerce_bind_value(category, params[bind.key])
        else:
            bind.value = _coerce_bind_value(category, bind.value)


def _unwrap_element(element):
    """剥离 Label、一元表达式等包装，取出底层的列或函数对象"""
    seen: set[int] = set()
    while element is not None and id(element) not in seen:
        seen.add(id(element))
        inner = getattr(element, 'element', None)
        if inner is None:
            break
        element = inner
    return element


def _select_is_aggregate(stmt: Select) -> bool:
    """判断查询是否为聚合查询（存在 GROUP BY 或聚合函数），这类查询不能按主键排序"""
    if stmt._group_by_clauses:
        return True
    return any(isinstance(_unwrap_element(column), Function) for column in stmt._raw_columns)


def _resolve_order_by_primary_key(stmt: Select) -> Column | None:
    """从查询结果列中解析出用于兜底排序的主键列，多个表时取第一个（主表）主键"""
    for column in stmt.selected_columns:
        table = getattr(column, 'table', None)
        if table is None:
            continue
        pk_columns = _SCHEMA_PK_CACHE.get(table.name)
        if pk_columns and column.name in pk_columns:
            return column
    return None


def _is_same_column(element, column: Column) -> bool:
    """比较排序表达式是否指向同一张表的同一个字段（避免主键排序被重复追加）"""
    target = _unwrap_element(element)
    if not isinstance(target, Column):
        return False
    table = getattr(target, 'table', None)
    return table is not None and table.name == column.table.name and target.name == column.name


def append_primary_key_order(stmt: Select) -> Select:
    """
    在查询已有的排序之后追加主键倒序，作为最终兜底排序

    - 聚合查询 / GROUP BY 无法按主键排序，直接跳过
    - 仅在结果列包含主键时追加，兼容 DISTINCT（否则 PostgreSQL 会报错）
    - DISTINCT ON 要求排序与 ON 列一致，跳过
    - 已经按该主键排序时跳过，避免重复排序
    """
    if not _SCHEMA_PK_CACHE or _select_is_aggregate(stmt):
        return stmt
    if getattr(stmt, '_distinct_on', ()):
        return stmt
    pk_column = _resolve_order_by_primary_key(stmt)
    if pk_column is None:
        return stmt
    if any(_is_same_column(clause, pk_column) for clause in stmt._order_by_clauses):
        return stmt
    return stmt.order_by(desc(pk_column))


def _coerce_dml_baked_values(clauseelement, table):
    """
    转换 Core 风格 Insert/Update 的 ``.values()`` 中内嵌绑定参数的值与类型。

    ``update().values(**kwargs)`` / ``insert().values(**kwargs)`` 会把值编译进
    ``clauseelement._values`` 的 BindParameter 中，不会出现在 ``before_execute``
    的 ``multiparams`` / ``params`` 里，因此全局参数转换（只处理 multiparams/params）
    会漏掉它们，导致 asyncpg 收到字符串形式的 date/datetime 参数而报错。
    这里按列类型就地改写 BindParameter 的 ``value`` 与 ``type``。
    """
    values = getattr(clauseelement, '_values', None)
    if not values or not _SCHEMA_TYPE_CACHE:
        return clauseelement
    column_types = _SCHEMA_TYPE_CACHE.get(table.name)
    if not column_types:
        return clauseelement
    for column, bind in list(values.items()):
        col_name = getattr(column, 'name', None)
        category = column_types.get(col_name) if col_name else None
        if not category:
            continue
        if isinstance(bind, BindParameter):
            sa_type = _TYPE_CATEGORY_SA_TYPES.get(category)
            if sa_type is not None:
                bind.type = sa_type
            bind.value = _coerce_bind_value(category, bind.value)
        else:
            values[column] = _coerce_value(category, bind)
    return clauseelement


def _is_unset_audit_value(value) -> bool:
    """判断审计时间字段是否未赋值（None/0/空串均视为未赋值）"""
    if value is None:
        return True
    if isinstance(value, (int, float, Decimal)) and not isinstance(value, bool):
        return value == 0
    return isinstance(value, str) and value.strip() in ('', '0')


def _sa_type_category(sa_type) -> str:
    """按 SQLAlchemy 列类型判断字段类别"""
    from sqlalchemy import BigInteger, Date, DateTime, Float, Integer, Numeric, SmallInteger, String, Time

    if isinstance(sa_type, (Integer, BigInteger, SmallInteger)):
        return 'int'
    if isinstance(sa_type, (Numeric, Float)):
        return 'numeric'
    if isinstance(sa_type, DateTime):
        return 'datetime'
    if isinstance(sa_type, Date):
        return 'date'
    if isinstance(sa_type, Time):
        return 'time'
    if isinstance(sa_type, String):
        return 'str'
    return 'other'


def _current_time_value(column):
    """按字段实际类型生成当前时间值（时间部分精确到秒，不带毫秒）"""
    category = _SCHEMA_TYPE_CACHE.get(column.table.name, {}).get(column.name)
    if not category:
        category = _sa_type_category(column.type)
    if category == 'datetime':
        return datetime.now().replace(microsecond=0)
    if category == 'date':
        return date.today()
    if category == 'time':
        return datetime.now().replace(microsecond=0).time()
    if category == 'numeric':
        return Decimal(str(int(datetime.now().timestamp())))
    if category == 'str':
        return datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    # 默认按 Unix 秒级时间戳处理
    return int(datetime.now().timestamp())


# 审计时间字段，写库时统一去掉毫秒，只保留到秒
_AUDIT_TIME_COLUMNS = ('create_time', 'update_time')

# 带毫秒的日期时间字符串，如 2026-12-22 10:30:45.123456
_AUDIT_SECOND_PATTERN = re.compile(r'^(\d{4}-\d{2}-\d{2}[ T]\d{2}:\d{2}:\d{2})\.\d+$')


def _truncate_audit_value(value):
    """审计时间值去掉毫秒，只保留到秒"""
    if isinstance(value, datetime):
        return value.replace(microsecond=0)
    if isinstance(value, str):
        match = _AUDIT_SECOND_PATTERN.match(value.strip())
        if match:
            return match.group(1)
    return value


def _truncate_dict_audit(parameters) -> None:
    """按列名传参的字典中，审计时间字段去掉毫秒"""
    if not isinstance(parameters, dict):
        return
    for column_name in _AUDIT_TIME_COLUMNS:
        if column_name not in parameters:
            continue
        value = parameters[column_name]
        truncated = _truncate_audit_value(value)
        if truncated is not value:
            parameters[column_name] = truncated


def _truncate_statement_audit(clauseelement, table):
    """Core insert/update 的 values() 中，审计时间字段去掉毫秒"""
    values = getattr(clauseelement, '_values', None)
    if not values:
        return clauseelement
    truncated_values = {}
    for key, existing in values.items():
        column_name = getattr(key, 'name', key if isinstance(key, str) else None)
        if column_name not in _AUDIT_TIME_COLUMNS or table.columns.get(column_name) is None:
            continue
        value = getattr(existing, 'value', existing)
        truncated = _truncate_audit_value(value)
        if truncated is not value:
            truncated_values[key] = truncated
    if not truncated_values:
        return clauseelement
    try:
        return clauseelement.values(truncated_values)
    except Exception:
        return clauseelement


def _fill_dict_audit(table, parameters, column_name: str) -> None:
    """为按列名传参的字典（ORM flush / executemany）补齐审计时间字段"""
    column = table.columns.get(column_name)
    if column is None or not isinstance(parameters, dict):
        return
    if not any(key in table.columns for key in parameters):
        return
    if _is_unset_audit_value(parameters.get(column_name)):
        parameters[column_name] = _current_time_value(column)


def _fill_statement_audit(clauseelement, table, column_name: str):
    """为 Core insert/update 的 values() 补齐审计时间字段"""
    column = table.columns.get(column_name)
    values = getattr(clauseelement, '_values', None)
    if column is None or not values:
        return clauseelement
    existing = values.get(column)
    if existing is None:
        # _values 的键可能是列对象，也可能是列名字符串
        existing = values.get(column_name)
    existing_value = getattr(existing, 'value', existing)
    if existing is not None and not _is_unset_audit_value(existing_value):
        return clauseelement
    try:
        return clauseelement.values({column: _current_time_value(column)})
    except Exception:
        return clauseelement


def fill_audit_time_fields(clauseelement, table, multiparams, params):
    """
    自动补齐审计时间字段：
    Insert 补 create_time，Update 补 update_time；
    并统一去掉毫秒，只保留到秒
    """
    column_name = 'create_time' if isinstance(clauseelement, Insert) else 'update_time'
    if table.columns.get(column_name) is None:
        return clauseelement
    clauseelement = _fill_statement_audit(clauseelement, table, column_name)
    clauseelement = _truncate_statement_audit(clauseelement, table)
    for parameter in multiparams or ():
        _fill_dict_audit(table, parameter, column_name)
        _truncate_dict_audit(parameter)
    _fill_dict_audit(table, params, column_name)
    _truncate_dict_audit(params)
    return clauseelement


def rewrite_delete_as_soft_delete(clauseelement, table):
    """表含 delete_time 时，把硬删除改写为软删除 UPDATE"""
    column = table.columns.get('delete_time')
    if column is None:
        return None
    try:
        statement = update(table).values({column: _current_time_value(column)})
        if clauseelement.whereclause is not None:
            statement = statement.where(clauseelement.whereclause)
        return statement
    except Exception:
        return None


async def sync_postgres_sequences(async_engine) -> dict[str, int]:
    """
    应用启动时自动把 PostgreSQL 的 serial/identity sequence 对齐到各表主键最大值。

    触发场景：使用 pg_dump/pg_restore、Navicat、COPY 等工具显式写入过主键值后，
    sequence 仍停留在旧值，下一次 ORM INSERT 会拿到已被占用的 id，报
    duplicate key value violates unique constraint 错误。

    对每张含自动主键的表执行：
        SELECT setval(seq, GREATEST(COALESCE((SELECT MAX(pk) FROM tbl), 0), 1), true)
    空表时给 1，避免 setval 拿到 0 触发 sequence minvalue 约束报错。

    :param async_engine: SQLAlchemy AsyncEngine
    :return: 本次成功同步的 sequence 数量
    """
    from config.database import Base
    from utils.log_util import logger

    if DataBaseConfig.db_type != 'postgresql':
        return {}

    synced: dict[str, int] = {}
    failed: list[tuple[str, str]] = []
    async with async_engine.begin() as conn:
        for table in Base.metadata.sorted_tables:
            pk_cols = [c for c in table.primary_key.columns if c.autoincrement]
            for col in pk_cols:
                try:
                    seq_name_row = await conn.execute(
                        text("SELECT pg_get_serial_sequence(:schema || '.' || :tbl, :col)"),
                        {"schema": table.schema or "public", "tbl": table.name, "col": col.name},
                    )
                    seq_name = seq_name_row.scalar()
                    if not seq_name:
                        continue
                    sql = (
                        "SELECT setval(:seq, "
                        "GREATEST(COALESCE((SELECT MAX("
                        + col.name
                        + ") FROM "
                        + (table.schema or "public")
                        + "."
                        + table.name
                        + "), 0), 1), true)"
                    )
                    result = await conn.execute(text(sql), {"seq": seq_name})
                    new_val = result.scalar()
                    synced[seq_name] = new_val
                except Exception as e:
                    failed.append((table.name, col.name))
                    logger.warning(f'sync sequence 跳过 {table.name}.{col.name}: {e}')
    if synced or failed:
        logger.info(
            f'PostgreSQL sequence 同步完成，成功 {len(synced)} 个'
            + (f'，跳过 {len(failed)} 个' if failed else '')
        )
    return synced


def register_sql_type_coercion() -> None:
    """
    注册 SQLAlchemy 执行前钩子：按缓存的字段类型转换 DML/SELECT 参数

    覆盖 ORM flush、Core insert/update 以及查询条件中的绑定参数；
    同时自动补齐 create_time/update_time，并支持 delete_time 软删除。
    """
    global _HOOK_REGISTERED
    if _HOOK_REGISTERED:
        return

    @event.listens_for(Engine, 'before_execute', retval=True)
    def _coerce_exec_params(conn, clauseelement, multiparams, params, execution_options):
        if isinstance(clauseelement, Select):
            if _SCHEMA_TYPE_CACHE:
                coerce_select_bind_params(clauseelement, params)
            clauseelement = append_primary_key_order(clauseelement)
            return clauseelement, multiparams, params

        if isinstance(clauseelement, Delete):
            table = getattr(clauseelement, 'table', None)
            if table is not None:
                soft_delete = rewrite_delete_as_soft_delete(clauseelement, table)
                if soft_delete is not None:
                    return soft_delete, multiparams, params
            return clauseelement, multiparams, params

        if not isinstance(clauseelement, (Insert, Update)):
            return clauseelement, multiparams, params
        table = getattr(clauseelement, 'table', None)
        if table is None:
            return clauseelement, multiparams, params

        clauseelement = fill_audit_time_fields(clauseelement, table, multiparams, params)

        if _SCHEMA_TYPE_CACHE:
            column_types = _SCHEMA_TYPE_CACHE.get(table.name)
            if column_types:
                def _fix(parameters):
                    if isinstance(parameters, dict):
                        return coerce_values_by_table(table.name, dict(parameters))
                    return parameters

                if multiparams:
                    multiparams = tuple(_fix(item) for item in multiparams)
                if params:
                    params = _fix(params)

        # 处理 Core 风格 insert().values()/update().values() 中内嵌在语句里的绑定参数
        # （它们不会出现在 multiparams/params 中，必须直接改写 clauseelement._values）
        clauseelement = _coerce_dml_baked_values(clauseelement, table)
        return clauseelement, multiparams, params

    _HOOK_REGISTERED = True
