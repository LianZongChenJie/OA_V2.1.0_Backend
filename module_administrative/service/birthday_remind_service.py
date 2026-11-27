from datetime import datetime
from typing import Any

from sqlalchemy.ext.asyncio import AsyncSession

from exceptions.exception import ServiceException
from module_admin.dao.user_dao import UserDao
from module_administrative.dao.msg_dao import MsgDao
from module_administrative.entity.do.msg_do import OaMsg
from module_basicdata.dao.public.template_dao import OaTemplateDao
from utils.birthday_util import is_birthday_in_month
from utils.log_util import logger


class BirthdayRemindService:
    """员工生日月度提醒服务层"""

    @classmethod
    async def get_template(cls, db: AsyncSession, template_id: int):
        template = await OaTemplateDao.get_template_by_Id(db, template_id)
        if not template:
            raise ServiceException(f'生日提醒模板不存在，template_id={template_id}')
        if template.types != 1:
            raise ServiceException('生日提醒只能使用普通消息模板')
        if template.status != 1:
            raise ServiceException('生日提醒模板已禁用')
        return template

    @classmethod
    async def get_receiver_user_ids(cls, db: AsyncSession, dept_ids: list[int], include_children: bool) -> list[int]:
        if not dept_ids:
            return []
        return await UserDao.get_user_ids_by_dept_ids(db, dept_ids, include_children)

    @classmethod
    async def get_birthday_users(cls, db: AsyncSession, month: int) -> list[dict[str, Any]]:
        users = await UserDao.get_birthday_users_by_month(db, month)
        return [user for user in users if is_birthday_in_month(user.get('birthday'), month)]

    @classmethod
    def render_template(cls, template, month: int, count: int) -> tuple[str, str]:
        now = datetime.now()
        month_text = f'{now.year}年{month:02d}月'
        date_text = now.strftime('%Y-%m-%d')
        link = template.msg_link or ''

        title = (template.msg_title_0 or '本月员工生日提醒')
        content = (template.msg_content_0 or '{month}共有 {count} 位员工过生日。')

        replacements = {
            '{month}': month_text,
            '{count}': str(count),
            '{link}': link,
            '{date}': date_text,
        }
        for key, value in replacements.items():
            title = title.replace(key, value)
            content = content.replace(key, value)
        return title, content

    @classmethod
    def build_messages(
        cls,
        receiver_user_ids: list[int],
        title: str,
        content: str,
        template_id: int,
    ) -> list[OaMsg]:
        now = int(datetime.now().timestamp())
        message_list = []
        for user_id in receiver_user_ids:
            msg = OaMsg()
            msg.title = title
            msg.content = content
            msg.template = str(template_id)
            msg.file_ids = ''
            msg.from_uid = 0
            msg.to_uid = user_id
            msg.message_id = 0
            msg.msg_id = 0
            msg.is_star = 0
            msg.read_time = 0
            msg.create_time = now
            msg.action_id = 0
            message_list.append(msg)
        return message_list

    @classmethod
    async def send_monthly_summary(
        cls,
        db: AsyncSession,
        template_id: int,
        dept_ids: list[int],
        include_children: bool = True,
    ) -> int:
        now = datetime.now()
        template = await cls.get_template(db, template_id)
        receiver_user_ids = await cls.get_receiver_user_ids(db, dept_ids, include_children)
        if not receiver_user_ids:
            logger.warning('生日提醒未发送：未找到人事/行政接收人')
            return 0

        birthday_users = await cls.get_birthday_users(db, now.month)
        if not birthday_users:
            logger.info(f'{now.year}年{now.month}月无员工生日，生日提醒未发送')
            return 0

        title, content = cls.render_template(template, now.month, len(birthday_users))
        message_list = cls.build_messages(receiver_user_ids, title, content, template_id)
        await MsgDao.add_list(db, message_list)
        logger.info(
            f'生日提醒发送成功：月份={now.year}-{now.month:02d}，生日人数={len(birthday_users)}，接收人数={len(receiver_user_ids)}'
        )
        return len(message_list)
