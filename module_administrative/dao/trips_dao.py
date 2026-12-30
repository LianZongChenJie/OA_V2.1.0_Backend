from datetime import datetime, timedelta
from typing import Any

from sqlalchemy import and_, delete, or_, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_administrative.entity.do.trips_do import OaTrips
from module_administrative.entity.vo.trips_vo import TripsModel, TripsPageQueryModel
from utils.cache_util import CacheUtil
from utils.page_util import PageUtil
from utils.log_util import logger


class TripsDao:
    """
    出差管理模块数据库操作层
    """

    @classmethod
    async def get_trips_detail_by_id(cls, db: AsyncSession, trips_id: int) -> OaTrips | None:
        """
        根据出差 id 获取出差详细信息

        :param db: orm 对象
        :param trips_id: 出差 id
        :return: 出差信息对象
        """
        trips_info = (
            (await db.execute(select(OaTrips).where(OaTrips.id == trips_id)))
            .scalars()
            .first()
        )

        return trips_info

    @classmethod
    async def get_trips_list(
            cls, db: AsyncSession, query_object: TripsPageQueryModel, user_id: int, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取出差列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param user_id: 当前用户 ID
        :param is_page: 是否开启分页
        :return: 出差列表信息对象
        """
        query = select(OaTrips).where(OaTrips.delete_time == 0)

        # 根据 tab 标签页筛选
        if query_object.tab is not None:
            if query_object.tab == 0:
                # 全部：各页签条件的并集（我申请的 OR 待我审批 OR 我已审批），超级管理员查看全部
                if CacheUtil.should_filter_by_owner(user_id):
                    query = query.where(
                        or_(
                            OaTrips.admin_id == user_id,
                            and_(OaTrips.check_uids.like(f'%{user_id}%'), OaTrips.check_status == 1),
                            and_(OaTrips.check_history_uids.like(f'%{user_id}%'), OaTrips.check_status == 2),
                        )
                    )
            elif query_object.tab == 1:
                # 我申请的：查询当前用户创建的记录（超级管理员查看全部）
                if CacheUtil.should_filter_by_owner(user_id):
                    query = query.where(OaTrips.admin_id == user_id)
            elif query_object.tab == 2:
                # 待我审批：查询当前用户是审批人，且状态为审核中的记录
                query = query.where(
                    OaTrips.check_uids.like(f'%{user_id}%'),
                    OaTrips.check_status == 1
                )
            elif query_object.tab == 3:
                # 我已审批：查询当前用户在历史审批人中，且状态为已通过
                query = query.where(
                    OaTrips.check_history_uids.like(f'%{user_id}%'),
                    OaTrips.check_status == 2
                )
        else:
            # 默认查询我申请的
            query = query.where(OaTrips.admin_id == user_id)

        if query_object.keywords:
            query = query.where(
                OaTrips.reason.like(f'%{query_object.keywords}%')
            )

        if query_object.check_status is not None:
            query = query.where(OaTrips.check_status == query_object.check_status)

        if query_object.admin_id is not None and query_object.admin_id > 0:
            query = query.where(OaTrips.admin_id == query_object.admin_id)

        query = query.order_by(OaTrips.create_time.desc()).distinct()

        trips_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return trips_list

    @classmethod
    async def add_trips_dao(cls, db: AsyncSession, trips: dict | TripsModel) -> OaTrips:
        """
        新增出差数据库操作

        :param db: orm 对象
        :param trips: 出差对象或字典
        :return:
        """
        if isinstance(trips, TripsModel):
            trips_dict = {
                k: v for k, v in trips.model_dump().items()
                if k not in {'admin_name', 'dept_name'}
            }
        else:
            trips_dict = trips

        logger.info(f"DAO层接收到的出差数据 - admin_id: {trips_dict.get('admin_id')}, did: {trips_dict.get('did')}")

        db_trips = OaTrips(**trips_dict)
        db.add(db_trips)
        await db.flush()

        return db_trips

    @classmethod
    async def edit_trips_dao(cls, db: AsyncSession, trips_id: int, trips: dict) -> None:
        """
        编辑出差数据库操作

        :param db: orm 对象
        :param trips_id: 出差 ID
        :param trips: 需要更新的出差字典
        :return:
        """
        await db.execute(
            update(OaTrips)
            .where(OaTrips.id == trips_id)
            .values(**trips)
        )

    @classmethod
    async def delete_trips_dao(cls, db: AsyncSession, trips: TripsModel) -> None:
        """
        删除出差数据库操作（逻辑删除）

        :param db: orm 对象
        :param trips: 出差对象
        :return:
        """
        update_time = trips.update_time if trips.update_time is not None else int(datetime.now().timestamp())
        delete_time = update_time
        await db.execute(
            update(OaTrips)
            .where(OaTrips.id.in_([trips.id]))
            .values(delete_time=delete_time, update_time=update_time)
        )

    @classmethod
    async def check_date_conflict(
            cls, db: AsyncSession, admin_id: int, start_date: int, end_date: int, exclude_id: int | None = None
    ) -> OaTrips | None:
        """检查出差日期是否冲突（按整天粒度，仅审核中/审核通过占用）"""
        start_day = datetime.fromtimestamp(start_date).replace(hour=0, minute=0, second=0, microsecond=0)
        end_day = datetime.fromtimestamp(end_date).replace(hour=0, minute=0, second=0, microsecond=0)
        new_day_start = int(start_day.timestamp())
        new_day_end = int((end_day + timedelta(days=1)).timestamp())

        query = select(OaTrips).where(
            OaTrips.admin_id == admin_id,
            OaTrips.delete_time == 0,
            OaTrips.check_status.in_([1, 2]),
            OaTrips.start_date < new_day_end,
            OaTrips.end_date > new_day_start,
        )
        if exclude_id:
            query = query.where(OaTrips.id != exclude_id)

        return (await db.execute(query.limit(1))).scalars().first()

    @classmethod
    async def hard_delete_trips(cls, db: AsyncSession, trips_id: int) -> None:
        """物理删除出差记录（提交审批失败时的补偿回滚）"""
        await db.execute(delete(OaTrips).where(OaTrips.id == trips_id))
        await db.commit()