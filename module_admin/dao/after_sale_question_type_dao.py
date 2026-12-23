from datetime import datetime
from typing import Any

from sqlalchemy import and_, delete, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_admin.entity.do.after_sale_question_type_do import OaAfterSaleQuestionType
from module_admin.entity.vo.after_sale_question_type_vo import (
    AfterSaleQuestionTypeModel,
    AfterSaleQuestionTypePageQueryModel,
)
from utils.page_util import PageUtil


class AfterSaleQuestionTypeDao:
    """
    售后问题类型管理模块数据库操作层
    """

    @classmethod
    async def get_question_type_detail_by_id(cls, db: AsyncSession, question_type_id: int) -> OaAfterSaleQuestionType | None:
        """
        根据问题类型 ID 获取详细信息

        :param db: orm 对象
        :param question_type_id: 问题类型 ID
        :return: 问题类型信息对象
        """
        question_type_info = (
            (await db.execute(select(OaAfterSaleQuestionType).where(OaAfterSaleQuestionType.id == question_type_id)))
            .scalars()
            .first()
        )

        return question_type_info

    @classmethod
    async def get_question_type_detail_by_info(
            cls, db: AsyncSession, question_type: AfterSaleQuestionTypeModel
    ) -> OaAfterSaleQuestionType | None:
        """
        根据查询参数获取问题类型信息

        :param db: orm 对象
        :param question_type: 问题类型参数对象
        :return: 问题类型信息对象
        """
        query_conditions = []
        if question_type.title:
            query_conditions.append(OaAfterSaleQuestionType.title == question_type.title)

        if query_conditions:
            question_type_info = (
                (await db.execute(select(OaAfterSaleQuestionType).where(and_(*query_conditions))))
                .scalars()
                .first()
            )
        else:
            question_type_info = None

        return question_type_info

    @classmethod
    async def get_question_type_list(
            cls, db: AsyncSession, query_object: AfterSaleQuestionTypePageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取问题类型列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 问题类型列表信息对象
        """
        conditions = []

        # 添加名称模糊搜索
        if query_object.title:
            conditions.append(OaAfterSaleQuestionType.title.like(f'%{query_object.title}%'))

        # 添加状态过滤
        if query_object.status is not None:
            conditions.append(OaAfterSaleQuestionType.status == query_object.status)

        query = (
            select(OaAfterSaleQuestionType)
            .where(*conditions)
            .order_by(OaAfterSaleQuestionType.sort.asc(), OaAfterSaleQuestionType.create_time.asc())
            .distinct()
        )
        question_type_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return question_type_list

    @classmethod
    async def add_question_type_dao(
            cls, db: AsyncSession, question_type: AfterSaleQuestionTypeModel
    ) -> OaAfterSaleQuestionType:
        """
        新增问题类型数据库操作

        :param db: orm 对象
        :param question_type: 问题类型对象
        :return:
        """
        db_question_type = OaAfterSaleQuestionType(**question_type.model_dump())
        db.add(db_question_type)
        await db.flush()

        return db_question_type

    @classmethod
    async def edit_question_type_dao(cls, db: AsyncSession, question_type: dict) -> None:
        """
        编辑问题类型数据库操作

        :param db: orm 对象
        :param question_type: 需要更新的问题类型字典
        :return:
        """
        await db.execute(update(OaAfterSaleQuestionType), [question_type])

    @classmethod
    async def delete_question_type_dao(cls, db: AsyncSession, question_type: AfterSaleQuestionTypeModel) -> None:
        """
        删除问题类型数据库操作

        :param db: orm 对象
        :param question_type: 问题类型对象
        :return:
        """
        await db.execute(
            delete(OaAfterSaleQuestionType).where(OaAfterSaleQuestionType.id == question_type.id)
        )

    @classmethod
    async def disable_question_type_dao(cls, db: AsyncSession, question_type: AfterSaleQuestionTypeModel) -> None:
        """
        禁用问题类型数据库操作

        :param db: orm 对象
        :param question_type: 问题类型对象
        :return:
        """
        update_time = (
            question_type.update_time if question_type.update_time is not None else int(datetime.now().timestamp())
        )
        await db.execute(
            update(OaAfterSaleQuestionType)
            .where(OaAfterSaleQuestionType.id == question_type.id)
            .values(status=0, update_time=update_time)
        )

    @classmethod
    async def enable_question_type_dao(cls, db: AsyncSession, question_type: AfterSaleQuestionTypeModel) -> None:
        """
        启用问题类型数据库操作

        :param db: orm 对象
        :param question_type: 问题类型对象
        :return:
        """
        update_time = (
            question_type.update_time if question_type.update_time is not None else int(datetime.now().timestamp())
        )
        await db.execute(
            update(OaAfterSaleQuestionType)
            .where(OaAfterSaleQuestionType.id == question_type.id)
            .values(status=1, update_time=update_time)
        )
