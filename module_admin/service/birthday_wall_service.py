from __future__ import annotations

from datetime import datetime
from typing import Any

from sqlalchemy.ext.asyncio import AsyncSession

from module_admin.dao.user_dao import UserDao
from utils.birthday_util import format_birthday_month_day, is_birthday_in_month, parse_birthday
from utils.common_util import CamelCaseUtil


class BirthdayWallService:
    """员工生日墙服务层"""

    @classmethod
    async def get_birthday_wall_list(cls, db: AsyncSession, month: str | None = None) -> list[dict[str, Any]]:
        if month:
            year_text, month_text = month.split('-')[:2]
            current_year = int(year_text)
            current_month = int(month_text)
        else:
            now = datetime.now()
            current_year = now.year
            current_month = now.month

        users = await UserDao.get_all_birthday_wall_users(db)
        result = []
        for user in users:
            item = dict(user)
            parsed = parse_birthday(item.get('birthday'))
            item['birthday_text'] = format_birthday_month_day(item.get('birthday'))
            item['birthday_month'] = parsed[0] if parsed else 99
            item['birthday_day'] = parsed[1] if parsed else 99
            item['is_current_month'] = is_birthday_in_month(item.get('birthday'), current_month)
            item['stat_month'] = f'{current_year}-{current_month:02d}'
            result.append(item)

        result.sort(key=lambda x: (
            not x['is_current_month'],
            x['birthday_month'],
            x['birthday_day'],
            x['user_id'],
        ))
        return CamelCaseUtil.transform_result(result)
