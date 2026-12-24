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
from module_admin.entity.vo.after_sale_plan_type_vo import (
    AddAfterSalePlanTypeModel,
    AfterSalePlanTypeModel,
    AfterSalePlanTypePageQueryModel,
    DeleteAfterSalePlanTypeModel,
    EditAfterSalePlanTypeModel,
)
from module_admin.entity.vo.user_vo import CurrentUserModel
from module_admin.service.after_sale_plan_type_service import AfterSalePlanTypeService
from utils.log_util import logger
from utils.response_util import ResponseUtil

after_sale_plan_type_controller = APIRouterPro(
    prefix='/afterSale/planType',
    order_num=31,
    tags=['售后模块 - 方案管理类型'],
    dependencies=[PreAuthDependency()],
)


@after_sale_plan_type_controller.get(
    '/list',
    summary='获取售后方案管理类型分页列表接口',
    description='用于获取售后方案管理类型分页列表',
    response_model=PageResponseModel[AfterSalePlanTypeModel],
    # dependencies=[UserInterfaceAuthDependency('afterSale:planType:list')],
)
async def get_after_sale_plan_type_list(
        request: Request,
        plan_type_page_query: Annotated[AfterSalePlanTypePageQueryModel, Query()],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    # 获取分页数据
    plan_type_page_query_result = await AfterSalePlanTypeService.get_plan_type_list_services(
        query_db, plan_type_page_query, is_page=True
    )
    logger.info('获取成功')

    return ResponseUtil.success(model_content=plan_type_page_query_result)


@after_sale_plan_type_controller.post(
    '',
    summary='新增售后方案管理类型接口',
    description='用于新增售后方案管理类型',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('afterSale:planType:add')],
)
@ValidateFields(validate_model='add_plan_type')
@Log(title='售后方案管理类型', business_type=BusinessType.INSERT)
async def add_after_sale_plan_type(
        request: Request,
        add_plan_type: AddAfterSalePlanTypeModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    # 从 current_user.user.user_id 获取用户 ID
    user_id = current_user.user.user_id if current_user.user and current_user.user.user_id else 0
    add_plan_type_result = await AfterSalePlanTypeService.add_plan_type_services(
        request, query_db, add_plan_type, user_id
    )
    logger.info(add_plan_type_result.message)

    return ResponseUtil.success(msg=add_plan_type_result.message)


@after_sale_plan_type_controller.put(
    '',
    summary='编辑售后方案管理类型接口',
    description='用于编辑售后方案管理类型',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('afterSale:planType:edit')],
)
@ValidateFields(validate_model='edit_plan_type')
@Log(title='售后方案管理类型', business_type=BusinessType.UPDATE)
async def edit_after_sale_plan_type(
        request: Request,
        edit_plan_type: EditAfterSalePlanTypeModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    edit_plan_type_result = await AfterSalePlanTypeService.edit_plan_type_services(
        request, query_db, edit_plan_type
    )
    logger.info(edit_plan_type_result.message)

    return ResponseUtil.success(msg=edit_plan_type_result.message)


@after_sale_plan_type_controller.delete(
    '/{id}',
    summary='删除售后方案管理类型接口',
    description='用于删除售后方案管理类型',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('afterSale:planType:remove')],
)
@Log(title='售后方案管理类型', business_type=BusinessType.DELETE)
async def delete_after_sale_plan_type(
        request: Request,
        id: Annotated[int, Path(description='需要删除的方案类型 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    delete_plan_type = DeleteAfterSalePlanTypeModel(id=id)
    delete_plan_type_result = await AfterSalePlanTypeService.delete_plan_type_services(
        request, query_db, delete_plan_type
    )
    logger.info(delete_plan_type_result.message)

    return ResponseUtil.success(msg=delete_plan_type_result.message)


@after_sale_plan_type_controller.put(
    '/set',
    summary='设置售后方案管理类型状态接口',
    description='用于设置售后方案管理类型状态（禁用/启用）',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('afterSale:planType:edit')],
)
@Log(title='售后方案管理类型', business_type=BusinessType.UPDATE)
async def set_after_sale_plan_type_status(
        request: Request,
        set_plan_type: EditAfterSalePlanTypeModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    set_plan_type_result = await AfterSalePlanTypeService.set_plan_type_status_services(
        request, query_db, set_plan_type
    )
    logger.info(set_plan_type_result.message)

    return ResponseUtil.success(msg=set_plan_type_result.message)


@after_sale_plan_type_controller.get(
    '/{id}',
    summary='获取售后方案管理类型详情接口',
    description='用于获取指定售后方案管理类型的详细信息',
    response_model=DataResponseModel[AfterSalePlanTypeModel],
    dependencies=[UserInterfaceAuthDependency('afterSale:planType:query')],
)
async def query_detail_after_sale_plan_type(
        request: Request,
        id: Annotated[int, Path(description='方案类型 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    detail_plan_type_result = await AfterSalePlanTypeService.plan_type_detail_services(query_db, id)
    logger.info(f'获取 id 为{id}的信息成功')

    return ResponseUtil.success(data=detail_plan_type_result)
