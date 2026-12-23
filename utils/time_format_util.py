import re
from copy import deepcopy
from datetime import date, datetime
from typing import Any

from dateutil.parser import parse


def timestamp_to_datetime(timestamp: int, fmt: str = '%Y-%m-%d %H:%M:%S') -> str:
    """
    将时间戳转换为格式化字符串
    
    :param timestamp: Unix时间戳（秒或毫秒）
    :param fmt: 格式化格式，默认为'%Y-%m-%d %H:%M:%S'
    :return: 格式化后的时间字符串
    """
    if not timestamp:
        return ''
    
    # 如果时间戳是毫秒级，转换为秒
    if timestamp > 1e10:
        timestamp = timestamp / 1000
    
    try:
        return datetime.fromtimestamp(timestamp).strftime(fmt)
    except Exception:
        return ''


def object_format_datetime(obj: Any) -> Any:
    """
    :param obj: 输入一个对象
    :return:对目标对象所有datetime类型的属性格式化
    """
    for attr in dir(obj):
        value = getattr(obj, attr)
        if isinstance(value, datetime):
            setattr(obj, attr, value.strftime('%Y-%m-%d %H:%M:%S'))
    return obj


def list_format_datetime(lst: list[Any]) -> list[Any]:
    """
    :param lst: 输入一个嵌套对象的列表
    :return: 对目标列表中所有对象的datetime类型的属性格式化
    """
    for obj in lst:
        for attr in dir(obj):
            value = getattr(obj, attr)
            if isinstance(value, datetime):
                setattr(obj, attr, value.strftime('%Y-%m-%d %H:%M:%S'))
    return lst


def format_datetime_dict_list(dicts: list[dict]) -> list[dict]:
    """
    递归遍历嵌套字典，并将 datetime 值转换为字符串格式

    :param dicts: 输入一个嵌套字典的列表
    :return: 对目标列表中所有字典的datetime类型的属性格式化
    """
    result = []

    for item in dicts:
        new_item = {}
        for k, v in item.items():
            if isinstance(v, dict):
                # 递归遍历子字典
                new_item[k] = format_datetime_dict_list([v])[0]
            elif isinstance(v, datetime):
                # 如果值是 datetime 类型，则格式化为字符串
                new_item[k] = v.strftime('%Y-%m-%d %H:%M:%S')
            else:
                # 否则保留原始值
                new_item[k] = v
        result.append(new_item)

    return result


class TimeFormatUtil:
    """
    时间格式化工具类
    """

    @classmethod
    def get_current_timestamp(cls) -> int:
        """
        获取当前时间戳（秒级）
        
        :return: 当前时间戳（秒）
        """
        return int(datetime.now().timestamp())

    @classmethod
    def format_time(cls, time_info: str | datetime, fmt: str = '%Y-%m-%d %H:%M:%S') -> str:
        """
        格式化时间字符串或datetime对象为指定格式

        :param time_info: 时间字符串或datetime对象
        :param fmt: 格式化格式，默认为'%Y-%m-%d %H:%M:%S'
        :return: 格式化后的时间字符串
        """
        if isinstance(time_info, datetime):
            format_date = time_info.strftime(fmt)
        else:
            try:
                date = parse(time_info)
                format_date = date.strftime(fmt)
            except Exception:
                format_date = time_info

        return format_date

    @classmethod
    def parse_date(cls, time_str: str) -> date | str:
        """
        解析时间字符串提取日期部分

        :param time_str: 时间字符串
        :return: 日期部分
        """
        try:
            dt = parse(time_str)
            return dt.date()
        except Exception:
            return time_str

    @classmethod
    def format_time_dict(cls, time_dict: dict, fmt: str = '%Y-%m-%d %H:%M:%S') -> dict:
        """
        格式化时间字典

        :param time_dict: 时间字典
        :param fmt: 格式化格式，默认为'%Y-%m-%d %H:%M:%S'
        :return: 格式化后的时间字典
        """
        copy_time_dict = deepcopy(time_dict)
        for k, v in copy_time_dict.items():
            if isinstance(v, (str, datetime)):
                copy_time_dict[k] = cls.format_time(v, fmt)
            elif isinstance(v, dict):
                copy_time_dict[k] = cls.format_time_dict(v, fmt)
            elif isinstance(v, list):
                copy_time_dict[k] = cls.format_time_list(v, fmt)
            else:
                copy_time_dict[k] = v

        return copy_time_dict

    @classmethod
    def format_time_list(cls, time_list: list, fmt: str = '%Y-%m-%d %H:%M:%S') -> list:
        """
        格式化时间列表

        :param time_list: 时间列表
        :param fmt: 格式化格式，默认为'%Y-%m-%d %H:%M:%S'
        :return: 格式化后的时间列表
        """
        format_time_list = []
        for item in time_list:
            if isinstance(item, (str, datetime)):
                format_item = cls.format_time(item, fmt)
            elif isinstance(item, dict):
                format_item = cls.format_time_dict(item, fmt)
            elif isinstance(item, list):
                format_item = cls.format_time_list(item, fmt)
            else:
                format_item = item

            format_time_list.append(format_item)

        return format_time_list


# 通用时间格式化占位符（区分大小写：MM 表示月份、mm 表示分钟）
TIME_FORMAT_TOKEN_MAP = {
    'YYYY': '%Y',
    'YY': '%y',
    'MM': '%m',
    'DD': '%d',
    'HH': '%H',
    'mm': '%M',
    'ss': '%S',
}
# 按长度降序匹配占位符，避免 YYYY 被 YY 截断
TIME_FORMAT_TOKEN_PATTERN = re.compile('|'.join(sorted(TIME_FORMAT_TOKEN_MAP, key=len, reverse=True)))
# 时间格式化串中允许出现的分隔符：- / . _ : 空格
TIME_FORMAT_SEPARATOR_PATTERN = re.compile(r'[-/._: ]')
TIME_FORMAT_ERROR_MESSAGE = (
    '文号规则编码必须为时间格式，支持 YYYY、YY、MM、DD、HH、mm、ss 及 - / . _ : 空格 分隔符'
)

DOC_NUM_RULE_DEFAULT_FORMAT = 'prefix+code+start_no'
DOC_NUM_RULE_DYNAMIC_FIELDS = ('prefix', 'code', 'start_no')
DOC_NUM_RULE_FORMAT_ERROR_MESSAGE = (
    '文号规则格式必须使用 + 分隔，且 prefix、code、start_no 各出现一次'
)


def normalize_doc_num_rule_format(rule_format: str | None) -> str:
    """
    校验并规范化文号规则格式，动态字段必须是 + 分隔的完整段

    :param rule_format: 文号规则格式，默认 prefix+code+start_no
    :return: 规范化后的文号规则格式
    """
    normalized_format = (rule_format or DOC_NUM_RULE_DEFAULT_FORMAT).strip()
    rule_parts = [part.strip() for part in normalized_format.split('+')]
    if any(not part for part in rule_parts) or any(
            rule_parts.count(field) != 1 for field in DOC_NUM_RULE_DYNAMIC_FIELDS
    ):
        raise ValueError(DOC_NUM_RULE_FORMAT_ERROR_MESSAGE)

    return '+'.join(rule_parts)


def render_doc_num_rule_format(
        rule_format: str | None,
        prefix: str | None,
        code: str | None,
        start_no: str | None,
        separator: str = '',
) -> str:
    """
    按文号规则格式替换动态字段，其他段作为固定内容保留

    :param rule_format: 文号规则格式
    :param prefix: 文号规则前缀
    :param code: 文号规则编码或其格式化结果
    :param start_no: 文号起始序号或实际序号
    :param separator: 各段之间的分隔符，规则文本使用 +，实际文号使用空字符串
    :return: 渲染后的规则文本或实际文号
    """
    normalized_format = normalize_doc_num_rule_format(rule_format)
    dynamic_values = {'prefix': prefix or '', 'code': code or '', 'start_no': start_no or ''}

    return separator.join(dynamic_values.get(part, part) for part in normalized_format.split('+'))


def build_strftime_format(time_format: str | None) -> str:
    """
    将通用时间格式化串转换为 strftime 格式串，如 YYYYMMDD -> %Y%m%d

    :param time_format: 通用时间格式化串，如 YYYYMMDD、YYYY-MM-DD HH:mm:ss
    :return: strftime 格式串
    """
    time_format = (time_format or '').strip()
    strftime_formats = []
    index = 0
    while index < len(time_format):
        token_match = TIME_FORMAT_TOKEN_PATTERN.match(time_format, index)
        if token_match:
            strftime_formats.append(TIME_FORMAT_TOKEN_MAP[token_match.group()])
            index = token_match.end()
            continue

        separator = time_format[index]
        if not TIME_FORMAT_SEPARATOR_PATTERN.match(separator):
            raise ValueError(TIME_FORMAT_ERROR_MESSAGE)
        strftime_formats.append(separator)
        index += 1

    # 至少包含一个时间占位符，避免纯分隔符或空串
    if not any(strftime_format.startswith('%') for strftime_format in strftime_formats):
        raise ValueError(TIME_FORMAT_ERROR_MESSAGE)

    return ''.join(strftime_formats)
