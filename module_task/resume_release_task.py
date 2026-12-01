from datetime import datetime, timedelta

from config.database import AsyncSessionLocal
from module_admin.dao.resume_dao import ResumeDao
from utils.log_util import logger


async def job():
    """简历最近一次操作满一周自动释放，每天凌晨 1 点执行"""
    async with AsyncSessionLocal() as query_db:
        try:
            cutoff = datetime.now() - timedelta(days=7)
            resume_ids = await ResumeDao.get_expire_resume_ids(query_db, cutoff)
            count = 0
            if resume_ids:
                count = await ResumeDao.batch_release_resume(query_db, resume_ids)
                await query_db.commit()
            logger.info(f'简历自动释放任务执行成功，共释放 {count} 份')
        except Exception as e:
            await query_db.rollback()
            logger.error(f'简历自动释放任务执行失败: {e}')
            raise
        finally:
            await query_db.close()
