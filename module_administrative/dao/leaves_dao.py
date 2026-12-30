from datetime import datetime, timedelta
from typing import Any

from sqlalchemy import and_, delete, func, or_, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_administrative.entity.do.leaves_do import OaLeaves
from module_administrative.entity.vo.leaves_vo import LeavesModel, LeavesPageQueryModel
from utils.cache_util import CacheUtil
from utils.page_util import PageUtil
from utils.log_util import logger


class LeavesDao:
    """
    请假管理模块数据库操作层
    """

    @classmethod
    async def get_leaves_detail_by_id(cls, db: AsyncSession, leaves_id: int) -> OaLeaves | None:
        """
        根据请假 id 获取请假详细信息

        :param db: orm 对象
        :param leaves_id: 请假 id
        :return: 请假信息对象
        """
        leaves_info = (
            (await db.execute(select(OaLeaves).where(OaLeaves.id == leaves_id)))
            .scalars()
            .first()
        )

        return leaves_info

    @classmethod
    async def get_leaves_list(
            cls, db: AsyncSession, query_object: LeavesPageQueryModel, user_id: int, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取请假列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param user_id: 当前用户 ID
        :param is_page: 是否开启分页
        :return: 请假列表信息对象
        """
        query = select(OaLeaves).where(OaLeaves.delete_time == 0)

        # 根据 tab 标签页筛选
        if query_object.tab is not None:
            if query_object.tab == 0:
                # 全部：各页签条件的并集（我申请的 OR 待我审批 OR 我已审批），超级管理员查看全部
                if CacheUtil.should_filter_by_owner(user_id):
                    query = query.where(
                        or_(
                            OaLeaves.admin_id == user_id,
                            and_(OaLeaves.check_uids.like(f'%{user_id}%'), OaLeaves.check_status == 1),
                            and_(OaLeaves.check_history_uids.like(f'%{user_id}%'), OaLeaves.check_status == 2),
                        )
                    )
            elif query_object.tab == 1:
                # 我申请的：查询当前用户创建的记录（超级管理员查看全部）
                if CacheUtil.should_filter_by_owner(user_id):
                    query = query.where(OaLeaves.admin_id == user_id)
            elif query_object.tab == 2:
                # 待我审批：查询当前用户是审批人，且状态为审核中的记录
                query = query.where(
                    OaLeaves.check_uids.like(f'%{user_id}%'),
                    OaLeaves.check_status == 1
                )
            elif query_object.tab == 3:
                # 我已审批：查询当前用户在历史审批人中，且状态为已通过
                query = query.where(
                    OaLeaves.check_history_uids.like(f'%{user_id}%'),
                    OaLeaves.check_status == 2
                )
        else:
            # 默认查询我申请的
            query = query.where(OaLeaves.admin_id == user_id)

        if query_object.keywords:
            query = query.where(
                OaLeaves.reason.like(f'%{query_object.keywords}%')
            )

        if query_object.types:
            query = query.where(OaLeaves.types == query_object.types)

        if query_object.check_status is not None:
            query = query.where(OaLeaves.check_status == query_object.check_status)

        if query_object.admin_id is not None and query_object.admin_id > 0:
            query = query.where(OaLeaves.admin_id == query_object.admin_id)

        query = query.order_by(OaLeaves.create_time.desc()).distinct()

        leaves_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return leaves_list

    @classmethod
    async def add_leaves_dao(cls, db: AsyncSession, leaves: dict | LeavesModel) -> OaLeaves:
        """
        新增请假数据库操作

        :param db: orm 对象
        :param leaves: 请假对象或字典
        :return:
        """
        if isinstance(leaves, LeavesModel):
            leaves_dict = {
                k: v for k, v in leaves.model_dump().items()
                if k not in {'types_str', 'admin_name', 'dept_name'}
            }
        else:
            leaves_dict = leaves
        
        logger.info(f"DAO层接收到的数据 - admin_id: {leaves_dict.get('admin_id')}, did: {leaves_dict.get('did')}, types: {leaves_dict.get('types')}")
        
        db_leaves = OaLeaves(**leaves_dict)
        db.add(db_leaves)
        await db.flush()

        return db_leaves

    @classmethod
    async def edit_leaves_dao(cls, db: AsyncSession, leaves_id: int, leaves: dict) -> None:
        """
        编辑请假数据库操作

        :param db: orm 对象
        :param leaves_id: 请假 ID
        :param leaves: 需要更新的请假字典
        :return:
        """
        await db.execute(
            update(OaLeaves)
            .where(OaLeaves.id == leaves_id)
            .values(**leaves)
        )

    @classmethod
    async def delete_leaves_dao(cls, db: AsyncSession, leaves: LeavesModel) -> None:
        """
        删除请假数据库操作（逻辑删除）

        :param db: orm 对象
        :param leaves: 请假对象
        :return:
        """
        update_time = leaves.update_time if leaves.update_time is not None else int(datetime.now().timestamp())
        delete_time = update_time
        await db.execute(
            update(OaLeaves)
            .where(OaLeaves.id.in_([leaves.id]))
            .values(delete_time=delete_time, update_time=update_time)
        )

    @classmethod
    async def check_date_conflict(
            cls, db: AsyncSession, admin_id: int, start_date: int, end_date: int, exclude_id: int | None = None
    ) -> OaLeaves | None:
        """
        检查请假日期是否冲突（按整天粒度，仅审核中/审核通过占用日期）

        :param db: orm 对象
        :param admin_id: 申请人 ID
        :param start_date: 新请假开始日期（秒级时间戳）
        :param end_date: 新请假结束日期（秒级时间戳）
        :param exclude_id: 编辑时排除的请假 ID
        :return: 冲突的请假记录，无冲突返回 None
        """
        start_day = datetime.fromtimestamp(start_date).replace(hour=0, minute=0, second=0, microsecond=0)
        end_day = datetime.fromtimestamp(end_date).replace(hour=0, minute=0, second=0, microsecond=0)
        new_day_start = int(start_day.timestamp())
        new_day_end = int((end_day + timedelta(days=1)).timestamp())

        query = select(OaLeaves).where(
            OaLeaves.admin_id == admin_id,
            OaLeaves.delete_time == 0,
            OaLeaves.check_status.in_([1, 2]),
            OaLeaves.start_date < new_day_end,
            OaLeaves.end_date > new_day_start,
        )
        if exclude_id:
            query = query.where(OaLeaves.id != exclude_id)

        result = (await db.execute(query.limit(1))).scalars().first()
        return result

    @classmethod
    async def hard_delete_leaves(cls, db: AsyncSession, leaves_id: int) -> None:
        """
        物理删除请假记录（用于提交审批失败时的补偿回滚）

        :param db: orm 对象
        :param leaves_id: 请假 ID
        """
        await db.execute(delete(OaLeaves).where(OaLeaves.id == leaves_id))
        await db.commit()