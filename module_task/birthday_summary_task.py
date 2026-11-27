from config.database import AsyncSessionLocal
from module_administrative.service.birthday_remind_service import BirthdayRemindService
from utils.log_util import logger


def _parse_dept_ids(dept_ids: str) -> list[int]:
    if not dept_ids:
        return []
    result = []
    for item in str(dept_ids).split(','):
        value = item.strip()
        if value.isdigit():
            result.append(int(value))
    return result


def _parse_bool(value) -> bool:
    if isinstance(value, bool):
        return value
    return str(value).lower() in ('1', 'true', 'yes', 'y')


async def job(template_id: int, dept_ids: str, include_children: bool = True):
    """
    员工生日月度提醒任务。

    :param template_id: 普通消息模板ID
    :param dept_ids: 接收部门ID，多个用英文逗号分隔
    :param include_children: 是否包含子部门
    """
    async with AsyncSessionLocal() as query_db:
        try:
            parsed_dept_ids = _parse_dept_ids(dept_ids)
            if not parsed_dept_ids:
                raise ValueError('dept_ids不能为空')

            count = await BirthdayRemindService.send_monthly_summary(
                query_db,
                int(template_id),
                parsed_dept_ids,
                _parse_bool(include_children),
            )
            logger.info(f'员工生日月度提醒任务执行成功，共发送{count}条消息')
        except Exception as e:
            await query_db.rollback()
            logger.error(f'员工生日月度提醒任务执行失败: {e}')
            raise
        finally:
            await query_db.close()
