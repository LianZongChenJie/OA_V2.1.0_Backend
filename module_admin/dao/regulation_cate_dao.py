from datetime import datetime
from typing import Any

from sqlalchemy import and_, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_admin.entity.do.regulation_cate_do import SysRegulationCate
from module_admin.entity.vo.regulation_cate_vo import RegulationCateModel, RegulationCatePageQueryModel
from utils.page_util import PageUtil


class RegulationCateDao:
    """
    制度分类管理模块数据库操作层
    """

    @classmethod
    async def get_regulation_cate_detail_by_id(cls, db: AsyncSession, regulation_cate_id: int) -> SysRegulationCate | None:
        """
        根据分类 ID 获取制度分类详细信息

        :param db: orm 对象
        :param regulation_cate_id: 分类 ID
        :return: 制度分类信息对象
        """
        regulation_cate_info = (
            (await db.execute(select(SysRegulationCate).where(SysRegulationCate.id == regulation_cate_id)))
            .scalars()
            .first()
        )

        return regulation_cate_info

    @classmethod
    async def get_regulation_cate_detail_by_info(
            cls, db: AsyncSession, regulation_cate: RegulationCateModel
    ) -> SysRegulationCate | None:
        """
        根据制度分类参数获取信息

        :param db: orm 对象
        :param regulation_cate: 制度分类参数对象
        :return: 制度分类信息对象
        """
        query_conditions = [SysRegulationCate.status != -1]
        if regulation_cate.id is not None:
            query_conditions.append(SysRegulationCate.id == regulation_cate.id)
        if regulation_cate.title:
            query_conditions.append(SysRegulationCate.title == regulation_cate.title)
        if regulation_cate.pid is not None:
            query_conditions.append(SysRegulationCate.pid == regulation_cate.pid)

        regulation_cate_info = (
            (await db.execute(select(SysRegulationCate).where(and_(*query_conditions))))
            .scalars()
            .first()
        )

        return regulation_cate_info

    @classmethod
    async def get_regulation_cate_list(
            cls, db: AsyncSession, query_object: RegulationCatePageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取制度分类列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 制度分类列表信息对象
        """
        query = (
            select(SysRegulationCate)
            .where(
                SysRegulationCate.status != -1,
                SysRegulationCate.title.like(f'%{query_object.title}%') if query_object.title else True,
                SysRegulationCate.status == query_object.status if query_object.status is not None else True,
                SysRegulationCate.pid == query_object.pid if query_object.pid is not None else True,
            )
            .order_by(SysRegulationCate.sort.asc(), SysRegulationCate.create_time.asc())
            .distinct()
        )
        regulation_cate_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return regulation_cate_list

    @classmethod
    async def get_regulation_cate_children_list(cls, db: AsyncSession, pid: int) -> list[dict[str, Any]]:
        """
        根据父分类 ID 获取子分类列表（用于树形结构的子节点查询）

        :param db: orm 对象
        :param pid: 父分类 ID
        :return: 子分类列表信息对象
        """
        query = (
            select(SysRegulationCate)
            .where(
                SysRegulationCate.status != -1,
                SysRegulationCate.pid == pid
            )
            .order_by(SysRegulationCate.sort.asc(), SysRegulationCate.create_time.asc())
            .distinct()
        )
        result = (await db.execute(query)).scalars().all()

        return [item.__dict__ for item in result]

    @classmethod
    async def get_all_regulation_cate_list(cls, db: AsyncSession) -> list[dict[str, Any]]:
        """
        获取所有制度分类列表信息（用于生成树形结构）

        :param db: orm 对象
        :return: 制度分类列表信息对象
        """
        query = (
            select(SysRegulationCate)
            .where(SysRegulationCate.status != -1)
            .order_by(SysRegulationCate.sort.asc(), SysRegulationCate.create_time.asc())
            .distinct()
        )
        result = (await db.execute(query)).scalars().all()

        return [item.__dict__ for item in result]

    @classmethod
    async def add_regulation_cate_dao(cls, db: AsyncSession, regulation_cate: RegulationCateModel) -> SysRegulationCate:
        """
        新增制度分类数据库操作

        :param db: orm 对象
        :param regulation_cate: 制度分类对象
        :return:
        """
        db_regulation_cate = SysRegulationCate(**regulation_cate.model_dump())
        db.add(db_regulation_cate)
        await db.flush()

        return db_regulation_cate

    @classmethod
    async def edit_regulation_cate_dao(cls, db: AsyncSession, regulation_cate: dict) -> None:
        """
        编辑制度分类数据库操作

        :param db: orm 对象
        :param regulation_cate: 需要更新的制度分类字典
        :return:
        """
        await db.execute(update(SysRegulationCate), [regulation_cate])

    @classmethod
    async def delete_regulation_cate_dao(cls, db: AsyncSession, regulation_cate: RegulationCateModel) -> None:
        """
        删除制度分类数据库操作（逻辑删除）

        :param db: orm 对象
        :param regulation_cate: 制度分类对象
        :return:
        """
        update_time = regulation_cate.update_time if regulation_cate.update_time is not None else int(datetime.now().timestamp())
        await db.execute(
            update(SysRegulationCate)
            .where(SysRegulationCate.id == regulation_cate.id)
            .values(status=-1, update_time=update_time)
        )

    @classmethod
    async def disable_regulation_cate_dao(cls, db: AsyncSession, regulation_cate: RegulationCateModel) -> None:
        """
        禁用制度分类数据库操作

        :param db: orm 对象
        :param regulation_cate: 制度分类对象
        :return:
        """
        update_time = regulation_cate.update_time if regulation_cate.update_time is not None else int(datetime.now().timestamp())
        await db.execute(
            update(SysRegulationCate)
            .where(SysRegulationCate.id == regulation_cate.id)
            .values(status=0, update_time=update_time)
        )

    @classmethod
    async def enable_regulation_cate_dao(cls, db: AsyncSession, regulation_cate: RegulationCateModel) -> None:
        """
        启用制度分类数据库操作

        :param db: orm 对象
        :param regulation_cate: 制度分类对象
        :return:
        """
        update_time = regulation_cate.update_time if regulation_cate.update_time is not None else int(datetime.now().timestamp())
        await db.execute(
            update(SysRegulationCate)
            .where(SysRegulationCate.id == regulation_cate.id)
            .values(status=1, update_time=update_time)
        )

