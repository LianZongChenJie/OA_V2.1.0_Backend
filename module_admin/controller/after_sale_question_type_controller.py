from typing import Annotated

from fastapi import Path, Query, Request, Response
from pydantic_validation_decorator import ValidateFields
from sqlalchemy.ext.asyncio import AsyncSession

from common.annotation.log_annotation import Log
from common.aspect.db_seesion import DBSessionDependency
from common.aspect.interface_auth import UserInterfaceAuthDependency
from common.aspect.pre_auth import CurrentUserDependency, PreAuthDependency
from common.enums import BusinessType
from common.router import APIRouterPro
from common.vo import DataResponseModel, PageResponseModel, ResponseBaseModel
from module_admin.entity.vo.after_sale_question_type_vo import (
    AddAfterSaleQuestionTypeModel,
    AfterSaleQuestionTypeModel,
    AfterSaleQuestionTypePageQueryModel,
    DeleteAfterSaleQuestionTypeModel,
    EditAfterSaleQuestionTypeModel,
)
from module_admin.entity.vo.user_vo import CurrentUserModel
from module_admin.service.after_sale_question_type_service import AfterSaleQuestionTypeService
from utils.log_util import logger
from utils.response_util import ResponseUtil

after_sale_question_type_controller = APIRouterPro(
    prefix='/afterSale/questionType',
    order_num=30,
    tags=['售后模块 - 问题类型管理'],
    dependencies=[PreAuthDependency()],
)


@after_sale_question_type_controller.get(
    '/list',
    summary='获取售后问题类型分页列表接口',
    description='用于获取售后问题类型分页列表',
    response_model=PageResponseModel[AfterSaleQuestionTypeModel],
    # dependencies=[UserInterfaceAuthDependency('afterSale:questionType:list')],
)
async def get_after_sale_question_type_list(
        request: Request,
        question_type_page_query: Annotated[AfterSaleQuestionTypePageQueryModel, Query()],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    # 获取分页数据
    question_type_page_query_result = await AfterSaleQuestionTypeService.get_question_type_list_services(
        query_db, question_type_page_query, is_page=True
    )
    logger.info('获取成功')

    return ResponseUtil.success(model_content=question_type_page_query_result)


@after_sale_question_type_controller.post(
    '',
    summary='新增售后问题类型接口',
    description='用于新增售后问题类型',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('afterSale:questionType:add')],
)
@ValidateFields(validate_model='add_question_type')
@Log(title='售后问题类型管理', business_type=BusinessType.INSERT)
async def add_after_sale_question_type(
        request: Request,
        add_question_type: AddAfterSaleQuestionTypeModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    # 从 current_user.user.user_id 获取用户 ID
    user_id = current_user.user.user_id if current_user.user and current_user.user.user_id else 0
    add_question_type_result = await AfterSaleQuestionTypeService.add_question_type_services(
        request, query_db, add_question_type, user_id
    )
    logger.info(add_question_type_result.message)

    return ResponseUtil.success(msg=add_question_type_result.message)


@after_sale_question_type_controller.put(
    '',
    summary='编辑售后问题类型接口',
    description='用于编辑售后问题类型',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('afterSale:questionType:edit')],
)
@ValidateFields(validate_model='edit_question_type')
@Log(title='售后问题类型管理', business_type=BusinessType.UPDATE)
async def edit_after_sale_question_type(
        request: Request,
        edit_question_type: EditAfterSaleQuestionTypeModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    edit_question_type_result = await AfterSaleQuestionTypeService.edit_question_type_services(
        request, query_db, edit_question_type
    )
    logger.info(edit_question_type_result.message)

    return ResponseUtil.success(msg=edit_question_type_result.message)


@after_sale_question_type_controller.delete(
    '/{id}',
    summary='删除售后问题类型接口',
    description='用于删除售后问题类型',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('afterSale:questionType:remove')],
)
@Log(title='售后问题类型管理', business_type=BusinessType.DELETE)
async def delete_after_sale_question_type(
        request: Request,
        id: Annotated[int, Path(description='需要删除的问题类型 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    delete_question_type = DeleteAfterSaleQuestionTypeModel(id=id)
    delete_question_type_result = await AfterSaleQuestionTypeService.delete_question_type_services(
        request, query_db, delete_question_type
    )
    logger.info(delete_question_type_result.message)

    return ResponseUtil.success(msg=delete_question_type_result.message)


@after_sale_question_type_controller.put(
    '/set',
    summary='设置售后问题类型状态接口',
    description='用于设置售后问题类型状态（禁用/启用）',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('afterSale:questionType:edit')],
)
@Log(title='售后问题类型管理', business_type=BusinessType.UPDATE)
async def set_after_sale_question_type_status(
        request: Request,
        set_question_type: EditAfterSaleQuestionTypeModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    set_question_type_result = await AfterSaleQuestionTypeService.set_question_type_status_services(
        request, query_db, set_question_type
    )
    logger.info(set_question_type_result.message)

    return ResponseUtil.success(msg=set_question_type_result.message)


@after_sale_question_type_controller.get(
    '/{id}',
    summary='获取售后问题类型详情接口',
    description='用于获取指定售后问题类型的详细信息',
    response_model=DataResponseModel[AfterSaleQuestionTypeModel],
    dependencies=[UserInterfaceAuthDependency('afterSale:questionType:query')],
)
async def query_detail_after_sale_question_type(
        request: Request,
        id: Annotated[int, Path(description='问题类型 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    detail_question_type_result = await AfterSaleQuestionTypeService.question_type_detail_services(query_db, id)
    logger.info(f'获取 id 为{id}的信息成功')

    return ResponseUtil.success(data=detail_question_type_result)
