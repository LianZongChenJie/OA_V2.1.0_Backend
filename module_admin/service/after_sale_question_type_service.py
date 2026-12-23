from datetime import datetime
from typing import Any

from fastapi import Request
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from common.constant import CommonConstant
from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_admin.dao.after_sale_question_type_dao import AfterSaleQuestionTypeDao
from module_admin.entity.vo.after_sale_question_type_vo import (
    AddAfterSaleQuestionTypeModel,
    AfterSaleQuestionTypeModel,
    AfterSaleQuestionTypePageQueryModel,
    DeleteAfterSaleQuestionTypeModel,
    EditAfterSaleQuestionTypeModel,
)
from utils.common_util import CamelCaseUtil


class AfterSaleQuestionTypeService:
    """
    售后问题类型管理服务层
    """

    @classmethod
    async def get_question_type_list_services(
            cls, query_db: AsyncSession, query_object: AfterSaleQuestionTypePageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        获取问题类型列表信息 service

        :param query_db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 问题类型列表信息对象
        """
        question_type_list_result = await AfterSaleQuestionTypeDao.get_question_type_list(query_db, query_object, is_page)

        return question_type_list_result

    @classmethod
    async def check_question_type_title_unique_services(
            cls, query_db: AsyncSession, page_object: AfterSaleQuestionTypeModel
    ) -> bool:
        """
        校验问题类型名称是否唯一 service

        :param query_db: orm 对象
        :param page_object: 问题类型对象
        :return: 校验结果
        """
        question_type_id = -1 if page_object.id is None else page_object.id
        question_type = await AfterSaleQuestionTypeDao.get_question_type_detail_by_info(query_db, page_object)
        if question_type and question_type.id != question_type_id:
            return CommonConstant.NOT_UNIQUE
        return CommonConstant.UNIQUE

    @classmethod
    async def add_question_type_services(
            cls,
            request: Request,
            query_db: AsyncSession,
            page_object: AddAfterSaleQuestionTypeModel,
            current_user_id: int = 0,
    ) -> CrudResponseModel:
        """
        新增售后问题类型 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 新增问题类型对象
        :param current_user_id: 当前登录用户 ID
        :return: 新增问题类型校验结果
        """
        if not await cls.check_question_type_title_unique_services(query_db, page_object):
            raise ServiceException(message=f'新增问题类型{page_object.title}失败，类型名称已存在')

        try:
            current_time = int(datetime.now().timestamp())
            add_question_type = AfterSaleQuestionTypeModel(
                title=page_object.title,
                sort=page_object.sort if page_object.sort is not None else 0,
                desc=page_object.desc,
                status=page_object.status if page_object.status is not None else 1,
                admin_id=current_user_id,
                create_time=current_time,
                update_time=current_time,
            )
            await AfterSaleQuestionTypeDao.add_question_type_dao(query_db, add_question_type)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功')
        except IntegrityError as e:
            await query_db.rollback()
            raise ServiceException(message=f'新增问题类型{page_object.title}失败，类型名称已存在') from e
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def edit_question_type_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditAfterSaleQuestionTypeModel
    ) -> CrudResponseModel:
        """
        编辑售后问题类型 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 编辑问题类型对象
        :return: 编辑问题类型校验结果
        """
        edit_question_type = page_object.model_dump(exclude_unset=True)
        question_type_info = await cls.question_type_detail_services(query_db, page_object.id)

        if question_type_info.id:
            if not await cls.check_question_type_title_unique_services(query_db, page_object):
                raise ServiceException(message=f'修改问题类型{page_object.title}失败，类型名称已存在')

            try:
                edit_question_type['update_time'] = int(datetime.now().timestamp())
                await AfterSaleQuestionTypeDao.edit_question_type_dao(query_db, edit_question_type)
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='更新成功')
            except IntegrityError as e:
                await query_db.rollback()
                raise ServiceException(message=f'修改问题类型{page_object.title}失败，类型名称已存在') from e
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='问题类型不存在')

    @classmethod
    async def delete_question_type_services(
            cls, request: Request, query_db: AsyncSession, page_object: DeleteAfterSaleQuestionTypeModel
    ) -> CrudResponseModel:
        """
        删除售后问题类型 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 删除问题类型对象
        :return: 删除问题类型校验结果
        """
        if page_object.id:
            try:
                question_type = await cls.question_type_detail_services(query_db, page_object.id)
                if not question_type.id:
                    raise ServiceException(message='问题类型不存在')

                await AfterSaleQuestionTypeDao.delete_question_type_dao(
                    query_db,
                    AfterSaleQuestionTypeModel(id=page_object.id),
                )
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='删除成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='传入问题类型 id 为空')

    @classmethod
    async def set_question_type_status_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditAfterSaleQuestionTypeModel
    ) -> CrudResponseModel:
        """
        设置售后问题类型状态 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 设置问题类型状态对象
        :return: 设置问题类型状态校验结果
        """
        question_type_info = await cls.question_type_detail_services(query_db, page_object.id)

        if question_type_info.id:
            try:
                update_time = int(datetime.now().timestamp())

                if page_object.status == 0:
                    await AfterSaleQuestionTypeDao.disable_question_type_dao(
                        query_db,
                        AfterSaleQuestionTypeModel(id=page_object.id, update_time=update_time),
                    )
                elif page_object.status == 1:
                    await AfterSaleQuestionTypeDao.enable_question_type_dao(
                        query_db,
                        AfterSaleQuestionTypeModel(id=page_object.id, update_time=update_time),
                    )

                await query_db.commit()
                return CrudResponseModel(is_success=True, message='操作成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='问题类型不存在')

    @classmethod
    async def question_type_detail_services(
            cls, query_db: AsyncSession, question_type_id: int
    ) -> AfterSaleQuestionTypeModel:
        """
        获取售后问题类型详细信息 service

        :param query_db: orm 对象
        :param question_type_id: 问题类型 ID
        :return: 问题类型 ID 对应的信息
        """
        question_type = await AfterSaleQuestionTypeDao.get_question_type_detail_by_id(query_db, question_type_id)
        result = (
            AfterSaleQuestionTypeModel(**CamelCaseUtil.transform_result(question_type))
            if question_type
            else AfterSaleQuestionTypeModel()
        )

        return result
