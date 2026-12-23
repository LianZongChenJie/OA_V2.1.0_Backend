from datetime import datetime
from typing import Any

from sqlalchemy import and_, delete, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_personnel.entity.do.performance_template_do import (
    OaPerformanceTemplate,
    OaPerformanceTemplateAdjust,
    OaPerformanceTemplateBehavior,
    OaPerformanceTemplateKpi,
)
from module_personnel.entity.vo.performance_template_vo import (
    PerformanceTemplateModel,
    PerformanceTemplatePageQueryModel,
)
from utils.common_util import CamelCaseUtil
from utils.page_util import PageUtil


class PerformanceTemplateDao:
    """
    绩效模板模块数据库操作层
    """

    @classmethod
    async def get_template_detail_by_id(cls, db: AsyncSession, template_id: int) -> dict[str, Any] | None:
        """
        根据绩效模板 ID 获取详细信息（包含 KPI、行为态度、加减分项子表）

        :param db: orm 对象
        :param template_id: 绩效模板 ID
        :return: 绩效模板信息对象
        """
        template_info = (
            (await db.execute(select(OaPerformanceTemplate).where(OaPerformanceTemplate.id == template_id)))
            .scalars()
            .first()
        )

        if not template_info:
            return None

        return {
            'template': template_info,
            'kpi_list': await cls.get_child_list(db, OaPerformanceTemplateKpi, template_id),
            'behavior_list': await cls.get_child_list(db, OaPerformanceTemplateBehavior, template_id),
            'adjust_list': await cls.get_child_list(db, OaPerformanceTemplateAdjust, template_id),
        }

    @classmethod
    async def get_template_detail_by_info(
            cls, db: AsyncSession, template: PerformanceTemplateModel
    ) -> OaPerformanceTemplate | None:
        """
        根据查询参数获取绩效模板信息

        :param db: orm 对象
        :param template: 绩效模板参数对象
        :return: 绩效模板信息对象
        """
        query_conditions = []
        if template.title:
            query_conditions.append(OaPerformanceTemplate.title == template.title)

        if query_conditions:
            template_info = (
                (await db.execute(select(OaPerformanceTemplate).where(and_(*query_conditions))))
                .scalars()
                .first()
            )
        else:
            template_info = None

        return template_info

    @classmethod
    async def get_template_list(
            cls, db: AsyncSession, query_object: PerformanceTemplatePageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取绩效模板列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 绩效模板列表信息对象
        """
        conditions = []

        # 添加名称模糊搜索
        if query_object.title:
            conditions.append(OaPerformanceTemplate.title.like(f'%{query_object.title}%'))

        # 添加状态过滤
        if query_object.status is not None:
            conditions.append(OaPerformanceTemplate.status == query_object.status)

        query = (
            select(OaPerformanceTemplate)
            .where(*conditions)
            .order_by(OaPerformanceTemplate.id.desc())
            .distinct()
        )
        template_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return template_list

    @classmethod
    async def add_template_dao(cls, db: AsyncSession, template: PerformanceTemplateModel) -> OaPerformanceTemplate:
        """
        新增绩效模板数据库操作

        :param db: orm 对象
        :param template: 绩效模板对象
        :return: 新增的绩效模板对象
        """
        template_dict = template.model_dump(
            exclude={'kpi_list', 'behavior_list', 'adjust_list'}, exclude_none=True
        )
        db_template = OaPerformanceTemplate(**template_dict)
        db.add(db_template)
        await db.flush()

        return db_template

    @classmethod
    async def edit_template_dao(cls, db: AsyncSession, template: dict) -> None:
        """
        编辑绩效模板数据库操作

        :param db: orm 对象
        :param template: 需要更新的绩效模板字典
        :return:
        """
        template_id = template.pop('id', None)
        await db.execute(
            update(OaPerformanceTemplate).where(OaPerformanceTemplate.id == template_id).values(**template)
        )

    @classmethod
    async def delete_template_dao(cls, db: AsyncSession, template_id: int) -> None:
        """
        删除绩效模板数据库操作（同时删除三张子表数据）

        :param db: orm 对象
        :param template_id: 绩效模板 ID
        :return:
        """
        await cls.delete_child_by_tid_dao(db, OaPerformanceTemplateKpi, template_id)
        await cls.delete_child_by_tid_dao(db, OaPerformanceTemplateBehavior, template_id)
        await cls.delete_child_by_tid_dao(db, OaPerformanceTemplateAdjust, template_id)
        await db.execute(delete(OaPerformanceTemplate).where(OaPerformanceTemplate.id == template_id))

    @classmethod
    async def disable_template_dao(cls, db: AsyncSession, template: PerformanceTemplateModel) -> None:
        """
        禁用绩效模板数据库操作

        :param db: orm 对象
        :param template: 绩效模板对象
        :return:
        """
        update_time = template.update_time if template.update_time is not None else int(datetime.now().timestamp())
        await db.execute(
            update(OaPerformanceTemplate)
            .where(OaPerformanceTemplate.id == template.id)
            .values(status=0, update_time=update_time)
        )

    @classmethod
    async def enable_template_dao(cls, db: AsyncSession, template: PerformanceTemplateModel) -> None:
        """
        启用绩效模板数据库操作

        :param db: orm 对象
        :param template: 绩效模板对象
        :return:
        """
        update_time = template.update_time if template.update_time is not None else int(datetime.now().timestamp())
        await db.execute(
            update(OaPerformanceTemplate)
            .where(OaPerformanceTemplate.id == template.id)
            .values(status=1, update_time=update_time)
        )

    @classmethod
    async def get_child_list(cls, db: AsyncSession, child_model: Any, template_id: int) -> list[dict[str, Any]]:
        """
        根据绩效模板 ID 获取子表列表

        :param db: orm 对象
        :param child_model: 子表实体类
        :param template_id: 绩效模板 ID
        :return: 子表列表信息
        """
        child_list = (
            (await db.execute(
                select(child_model)
                .where(child_model.tid == template_id)
                .order_by(child_model.sort.asc(), child_model.id.asc())
            ))
            .scalars()
            .all()
        )

        return CamelCaseUtil.transform_result(child_list)

    @classmethod
    async def add_child_dao(
            cls, db: AsyncSession, child_model: Any, template_id: int, child_data: dict
    ) -> None:
        """
        新增子表数据库操作

        :param db: orm 对象
        :param child_model: 子表实体类
        :param template_id: 绩效模板 ID
        :param child_data: 子表数据字典
        :return:
        """
        db.add(child_model(tid=template_id, **child_data))
        await db.flush()

    @classmethod
    async def edit_child_dao(cls, db: AsyncSession, child_model: Any, child_data: dict) -> None:
        """
        编辑子表数据库操作

        :param db: orm 对象
        :param child_model: 子表实体类
        :param child_data: 子表数据字典（含 id）
        :return:
        """
        child_id = child_data.pop('id')
        await db.execute(update(child_model).where(child_model.id == child_id).values(**child_data))

    @classmethod
    async def delete_child_dao(cls, db: AsyncSession, child_model: Any, child_ids: list[int]) -> None:
        """
        根据子表 ID 列表删除子表数据库操作

        :param db: orm 对象
        :param child_model: 子表实体类
        :param child_ids: 需要删除的子表 ID 列表
        :return:
        """
        if not child_ids:
            return

        await db.execute(delete(child_model).where(child_model.id.in_(child_ids)))

    @classmethod
    async def delete_child_by_tid_dao(cls, db: AsyncSession, child_model: Any, template_id: int) -> None:
        """
        根据绩效模板 ID 删除其所有子表数据库操作

        :param db: orm 对象
        :param child_model: 子表实体类
        :param template_id: 绩效模板 ID
        :return:
        """
        await db.execute(delete(child_model).where(child_model.tid == template_id))
