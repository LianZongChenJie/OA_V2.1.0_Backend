from datetime import datetime
from typing import Any

from fastapi import Request
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from common.constant import CommonConstant
from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_admin.dao.after_sale_plan_type_dao import AfterSalePlanTypeDao
from module_admin.entity.vo.after_sale_plan_type_vo import (
    AddAfterSalePlanTypeModel,
    AfterSalePlanTypeModel,
    AfterSalePlanTypePageQueryModel,
    DeleteAfterSalePlanTypeModel,
    EditAfterSalePlanTypeModel,
)
from utils.common_util import CamelCaseUtil


class AfterSalePlanTypeService:
    """
    售后方案管理类型服务层
    """

    @classmethod
    async def get_plan_type_list_services(
            cls, query_db: AsyncSession, query_object: AfterSalePlanTypePageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        获取方案类型列表信息 service

        :param query_db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 方案类型列表信息对象
        """
        plan_type_list_result = await AfterSalePlanTypeDao.get_plan_type_list(query_db, query_object, is_page)

        return plan_type_list_result

    @classmethod
    async def check_plan_type_title_unique_services(
            cls, query_db: AsyncSession, page_object: AfterSalePlanTypeModel
    ) -> bool:
        """
        校验方案类型名称是否唯一 service

        :param query_db: orm 对象
        :param page_object: 方案类型对象
        :return: 校验结果
        """
        plan_type_id = -1 if page_object.id is None else page_object.id
        plan_type = await AfterSalePlanTypeDao.get_plan_type_detail_by_info(query_db, page_object)
        if plan_type and plan_type.id != plan_type_id:
            return CommonConstant.NOT_UNIQUE
        return CommonConstant.UNIQUE

    @classmethod
    async def add_plan_type_services(
            cls, request: Request, query_db: AsyncSession, page_object: AddAfterSalePlanTypeModel,
            current_user_id: int = 0
    ) -> CrudResponseModel:
        """
        新增售后方案管理类型 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 新增方案类型对象
        :param current_user_id: 当前登录用户 ID
        :return: 新增方案类型校验结果
        """
        if not await cls.check_plan_type_title_unique_services(query_db, page_object):
            raise ServiceException(message=f'新增方案类型{page_object.title}失败，类型名称已存在')

        try:
            current_time = int(datetime.now().timestamp())
            add_plan_type = AfterSalePlanTypeModel(
                title=page_object.title,
                sort=page_object.sort if page_object.sort is not None else 0,
                desc=page_object.desc,
                status=page_object.status if page_object.status is not None else 1,
                admin_id=current_user_id,
                create_time=current_time,
                update_time=current_time,
            )
            await AfterSalePlanTypeDao.add_plan_type_dao(query_db, add_plan_type)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功')
        except IntegrityError as e:
            await query_db.rollback()
            raise ServiceException(message=f'新增方案类型{page_object.title}失败，类型名称已存在') from e
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def edit_plan_type_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditAfterSalePlanTypeModel
    ) -> CrudResponseModel:
        """
        编辑售后方案管理类型 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 编辑方案类型对象
        :return: 编辑方案类型校验结果
        """
        edit_plan_type = page_object.model_dump(exclude_unset=True)
        plan_type_info = await cls.plan_type_detail_services(query_db, page_object.id)

        if plan_type_info.id:
            if not await cls.check_plan_type_title_unique_services(query_db, page_object):
                raise ServiceException(message=f'修改方案类型{page_object.title}失败，类型名称已存在')

            try:
                edit_plan_type['update_time'] = int(datetime.now().timestamp())
                await AfterSalePlanTypeDao.edit_plan_type_dao(query_db, edit_plan_type)
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='更新成功')
            except IntegrityError as e:
                await query_db.rollback()
                raise ServiceException(message=f'修改方案类型{page_object.title}失败，类型名称已存在') from e
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='方案类型不存在')

    @classmethod
    async def delete_plan_type_services(
            cls, request: Request, query_db: AsyncSession, page_object: DeleteAfterSalePlanTypeModel
    ) -> CrudResponseModel:
        """
        删除售后方案管理类型 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 删除方案类型对象
        :return: 删除方案类型校验结果
        """
        if page_object.id:
            try:
                plan_type = await cls.plan_type_detail_services(query_db, page_object.id)
                if not plan_type.id:
                    raise ServiceException(message='方案类型不存在')

                await AfterSalePlanTypeDao.delete_plan_type_dao(
                    query_db,
                    AfterSalePlanTypeModel(id=page_object.id),
                )
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='删除成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='传入方案类型 id 为空')

    @classmethod
    async def set_plan_type_status_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditAfterSalePlanTypeModel
    ) -> CrudResponseModel:
        """
        设置售后方案管理类型状态 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 设置方案类型状态对象
        :return: 设置方案类型状态校验结果
        """
        plan_type_info = await cls.plan_type_detail_services(query_db, page_object.id)

        if plan_type_info.id:
            try:
                update_time = int(datetime.now().timestamp())

                if page_object.status == 0:
                    await AfterSalePlanTypeDao.disable_plan_type_dao(
                        query_db,
                        AfterSalePlanTypeModel(id=page_object.id, update_time=update_time),
                    )
                elif page_object.status == 1:
                    await AfterSalePlanTypeDao.enable_plan_type_dao(
                        query_db,
                        AfterSalePlanTypeModel(id=page_object.id, update_time=update_time),
                    )

                await query_db.commit()
                return CrudResponseModel(is_success=True, message='操作成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='方案类型不存在')

    @classmethod
    async def plan_type_detail_services(cls, query_db: AsyncSession, plan_type_id: int) -> AfterSalePlanTypeModel:
        """
        获取售后方案管理类型详细信息 service

        :param query_db: orm 对象
        :param plan_type_id: 方案类型 ID
        :return: 方案类型 ID 对应的信息
        """
        plan_type = await AfterSalePlanTypeDao.get_plan_type_detail_by_id(query_db, plan_type_id)
        result = (
            AfterSalePlanTypeModel(**CamelCaseUtil.transform_result(plan_type))
            if plan_type
            else AfterSalePlanTypeModel()
        )

        return result
