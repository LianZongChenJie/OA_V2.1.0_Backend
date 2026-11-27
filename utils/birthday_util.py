from __future__ import annotations

import re
from datetime import date, datetime


_BIRTHDAY_PATTERNS = [
    re.compile(r'^(\d{4})[-/.](\d{1,2})[-/.](\d{1,2})$'),
    re.compile(r'^(\d{1,2})[-/.](\d{1,2})$'),
]


def parse_birthday(value: object) -> tuple[int, int] | None:
    """从生日字符串中解析月、日。支持 YYYY-MM-DD、YYYY/MM/DD、MM-DD、MM/DD。"""
    if value is None:
        return None
    if isinstance(value, datetime):
        return value.month, value.day
    if isinstance(value, date):
        return value.month, value.day

    text = str(value).strip()
    if not text:
        return None

    for pattern in _BIRTHDAY_PATTERNS:
        match = pattern.match(text)
        if not match:
            continue
        parts = [int(item) for item in match.groups()]
        if len(parts) == 3:
            month, day = parts[1], parts[2]
        else:
            month, day = parts
        if 1 <= month <= 12 and 1 <= day <= 31:
            return month, day
    return None


def is_birthday_in_month(value: object, month: int) -> bool:
    parsed = parse_birthday(value)
    return parsed is not None and parsed[0] == month


def format_birthday_month_day(value: object) -> str:
    parsed = parse_birthday(value)
    if parsed is None:
        return ''
    return f'{parsed[0]:02d}-{parsed[1]:02d}'
