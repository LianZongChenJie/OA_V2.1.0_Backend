from datetime import datetime
from typing import Any

from sqlalchemy import and_, delete, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_admin.entity.do.after_sale_plan_type_do import OaAfterSalePlanType
from module_admin.entity.vo.after_sale_plan_type_vo import AfterSalePlanTypeModel, AfterSalePlanTypePageQueryModel
from utils.page_util import PageUtil


class AfterSalePlanTypeDao:
    """
    售后方案管理类型模块数据库操作层
    """

    @classmethod
    async def get_plan_type_detail_by_id(cls, db: AsyncSession, plan_type_id: int) -> OaAfterSalePlanType | None:
        """
        根据方案类型 ID 获取详细信息

        :param db: orm 对象
        :param plan_type_id: 方案类型 ID
        :return: 方案类型信息对象
        """
        plan_type_info = (
            (await db.execute(select(OaAfterSalePlanType).where(OaAfterSalePlanType.id == plan_type_id)))
            .scalars()
            .first()
        )

        return plan_type_info

    @classmethod
    async def get_plan_type_detail_by_info(
            cls, db: AsyncSession, plan_type: AfterSalePlanTypeModel
    ) -> OaAfterSalePlanType | None:
        """
        根据查询参数获取方案类型信息

        :param db: orm 对象
        :param plan_type: 方案类型参数对象
        :return: 方案类型信息对象
        """
        query_conditions = []
        if plan_type.title:
            query_conditions.append(OaAfterSalePlanType.title == plan_type.title)

        if query_conditions:
            plan_type_info = (
                (await db.execute(select(OaAfterSalePlanType).where(and_(*query_conditions))))
                .scalars()
                .first()
            )
        else:
            plan_type_info = None

        return plan_type_info

    @classmethod
    async def get_plan_type_list(
            cls, db: AsyncSession, query_object: AfterSalePlanTypePageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取方案类型列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 方案类型列表信息对象
        """
        conditions = []

        # 添加名称模糊搜索
        if query_object.title:
            conditions.append(OaAfterSalePlanType.title.like(f'%{query_object.title}%'))

        # 添加状态过滤
        if query_object.status is not None:
            conditions.append(OaAfterSalePlanType.status == query_object.status)

        query = (
            select(OaAfterSalePlanType)
            .where(*conditions)
            .order_by(OaAfterSalePlanType.sort.asc(), OaAfterSalePlanType.create_time.asc())
            .distinct()
        )
        plan_type_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return plan_type_list

    @classmethod
    async def add_plan_type_dao(cls, db: AsyncSession, plan_type: AfterSalePlanTypeModel) -> OaAfterSalePlanType:
        """
        新增方案类型数据库操作

        :param db: orm 对象
        :param plan_type: 方案类型对象
        :return:
        """
        db_plan_type = OaAfterSalePlanType(**plan_type.model_dump())
        db.add(db_plan_type)
        await db.flush()

        return db_plan_type

    @classmethod
    async def edit_plan_type_dao(cls, db: AsyncSession, plan_type: dict) -> None:
        """
        编辑方案类型数据库操作

        :param db: orm 对象
        :param plan_type: 需要更新的方案类型字典
        :return:
        """
        await db.execute(update(OaAfterSalePlanType), [plan_type])

    @classmethod
    async def delete_plan_type_dao(cls, db: AsyncSession, plan_type: AfterSalePlanTypeModel) -> None:
        """
        删除方案类型数据库操作

        :param db: orm 对象
        :param plan_type: 方案类型对象
        :return:
        """
        await db.execute(
            delete(OaAfterSalePlanType).where(OaAfterSalePlanType.id == plan_type.id)
        )

    @classmethod
    async def disable_plan_type_dao(cls, db: AsyncSession, plan_type: AfterSalePlanTypeModel) -> None:
        """
        禁用方案类型数据库操作

        :param db: orm 对象
        :param plan_type: 方案类型对象
        :return:
        """
        update_time = plan_type.update_time if plan_type.update_time is not None else int(datetime.now().timestamp())
        await db.execute(
            update(OaAfterSalePlanType)
            .where(OaAfterSalePlanType.id == plan_type.id)
            .values(status=0, update_time=update_time)
        )

    @classmethod
    async def enable_plan_type_dao(cls, db: AsyncSession, plan_type: AfterSalePlanTypeModel) -> None:
        """
        启用方案类型数据库操作

        :param db: orm 对象
        :param plan_type: 方案类型对象
        :return:
        """
        update_time = plan_type.update_time if plan_type.update_time is not None else int(datetime.now().timestamp())
        await db.execute(
            update(OaAfterSalePlanType)
            .where(OaAfterSalePlanType.id == plan_type.id)
            .values(status=1, update_time=update_time)
        )
