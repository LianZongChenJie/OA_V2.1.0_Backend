from datetime import datetime, timedelta
from typing import Any

from sqlalchemy import and_, delete, or_, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_administrative.entity.do.outs_do import OaOuts
from module_administrative.entity.vo.outs_vo import OutsModel, OutsPageQueryModel
from utils.cache_util import CacheUtil
from utils.page_util import PageUtil
from utils.log_util import logger


class OutsDao:
    """
    外出管理模块数据库操作层
    """

    @classmethod
    async def get_outs_detail_by_id(cls, db: AsyncSession, outs_id: int) -> OaOuts | None:
        """
        根据外出 id 获取外出详细信息

        :param db: orm 对象
        :param outs_id: 外出 id
        :return: 外出信息对象
        """
        outs_info = (
            (await db.execute(select(OaOuts).where(OaOuts.id == outs_id)))
            .scalars()
            .first()
        )

        return outs_info

    @classmethod
    async def get_outs_list(
            cls, db: AsyncSession, query_object: OutsPageQueryModel, user_id: int, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取外出列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param user_id: 当前用户 ID
        :param is_page: 是否开启分页
        :return: 外出列表信息对象
        """
        query = select(OaOuts).where(OaOuts.delete_time == 0)

        # 根据 tab 标签页筛选
        if query_object.tab is not None:
            if query_object.tab == 0:
                # 全部：各页签条件的并集（我申请的 OR 待我审批 OR 我已审批），超级管理员查看全部
                if CacheUtil.should_filter_by_owner(user_id):
                    query = query.where(
                        or_(
                            OaOuts.admin_id == user_id,
                            and_(OaOuts.check_uids.like(f'%{user_id}%'), OaOuts.check_status == 1),
                            and_(OaOuts.check_history_uids.like(f'%{user_id}%'), OaOuts.check_status == 2),
                        )
                    )
            elif query_object.tab == 1:
                # 我申请的：查询当前用户创建的记录（超级管理员查看全部）
                if CacheUtil.should_filter_by_owner(user_id):
                    query = query.where(OaOuts.admin_id == user_id)
            elif query_object.tab == 2:
                # 待我审批：查询当前用户是审批人，且状态为审核中的记录
                query = query.where(
                    OaOuts.check_uids.like(f'%{user_id}%'),
                    OaOuts.check_status == 1
                )
            elif query_object.tab == 3:
                # 我已审批：查询当前用户在历史审批人中，且状态为已通过
                query = query.where(
                    OaOuts.check_history_uids.like(f'%{user_id}%'),
                    OaOuts.check_status == 2
                )
        else:
            # 默认查询我申请的
            query = query.where(OaOuts.admin_id == user_id)

        if query_object.keywords:
            query = query.where(
                OaOuts.reason.like(f'%{query_object.keywords}%')
            )

        if query_object.check_status is not None:
            query = query.where(OaOuts.check_status == query_object.check_status)

        if query_object.admin_id is not None and query_object.admin_id > 0:
            query = query.where(OaOuts.admin_id == query_object.admin_id)

        query = query.order_by(OaOuts.create_time.desc()).distinct()

        outs_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return outs_list

    @classmethod
    async def add_outs_dao(cls, db: AsyncSession, outs: dict | OutsModel) -> OaOuts:
        """
        新增外出数据库操作

        :param db: orm 对象
        :param outs: 外出对象或字典
        :return:
        """
        if isinstance(outs, OutsModel):
            outs_dict = {
                k: v for k, v in outs.model_dump().items()
                if k not in {'admin_name', 'dept_name'}
            }
        else:
            outs_dict = outs

        logger.info(f"DAO层接收到的外出数据 - admin_id: {outs_dict.get('admin_id')}, did: {outs_dict.get('did')}")

        db_outs = OaOuts(**outs_dict)
        db.add(db_outs)
        await db.flush()

        return db_outs

    @classmethod
    async def edit_outs_dao(cls, db: AsyncSession, outs_id: int, outs: dict) -> None:
        """
        编辑外出数据库操作

        :param db: orm 对象
        :param outs_id: 外出 ID
        :param outs: 需要更新的外出字典
        :return:
        """
        await db.execute(
            update(OaOuts)
            .where(OaOuts.id == outs_id)
            .values(**outs)
        )

    @classmethod
    async def delete_outs_dao(cls, db: AsyncSession, outs: OutsModel) -> None:
        """
        删除外出数据库操作（逻辑删除）

        :param db: orm 对象
        :param outs: 外出对象
        :return:
        """
        update_time = outs.update_time if outs.update_time is not None else int(datetime.now().timestamp())
        delete_time = update_time
        await db.execute(
            update(OaOuts)
            .where(OaOuts.id.in_([outs.id]))
            .values(delete_time=delete_time, update_time=update_time)
        )

    @classmethod
    async def check_date_conflict(
            cls, db: AsyncSession, admin_id: int, start_date: int, end_date: int, exclude_id: int | None = None
    ) -> OaOuts | None:
        """检查外出日期是否冲突（按整天粒度，仅审核中/审核通过占用）"""
        start_day = datetime.fromtimestamp(start_date).replace(hour=0, minute=0, second=0, microsecond=0)
        end_day = datetime.fromtimestamp(end_date).replace(hour=0, minute=0, second=0, microsecond=0)
        new_day_start = int(start_day.timestamp())
        new_day_end = int((end_day + timedelta(days=1)).timestamp())

        query = select(OaOuts).where(
            OaOuts.admin_id == admin_id,
            OaOuts.delete_time == 0,
            OaOuts.check_status.in_([1, 2]),
            OaOuts.start_date < new_day_end,
            OaOuts.end_date > new_day_start,
        )
        if exclude_id:
            query = query.where(OaOuts.id != exclude_id)

        return (await db.execute(query.limit(1))).scalars().first()

    @classmethod
    async def hard_delete_outs(cls, db: AsyncSession, outs_id: int) -> None:
        """物理删除外出记录（提交审批失败时的补偿回滚）"""
        await db.execute(delete(OaOuts).where(OaOuts.id == outs_id))
        await db.commit()