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
from module_admin.entity.vo.user_vo import CurrentUserModel
from module_personnel.entity.vo.performance_template_vo import (
    AddPerformanceTemplateModel,
    DeletePerformanceTemplateModel,
    EditPerformanceTemplateModel,
    PerformanceTemplateModel,
    PerformanceTemplatePageQueryModel,
)
from module_personnel.service.performance_template_service import PerformanceTemplateService
from utils.log_util import logger
from utils.response_util import ResponseUtil

performance_template_controller = APIRouterPro(
    prefix='/personnel/performanceTemplate',
    order_num=5,
    tags=['人事管理 - 绩效模板'],
    dependencies=[PreAuthDependency()],
)


@performance_template_controller.get(
    '/list',
    summary='获取绩效模板分页列表接口',
    description='用于获取绩效模板分页列表',
    response_model=PageResponseModel[PerformanceTemplateModel],
    # dependencies=[UserInterfaceAuthDependency('personnel:performanceTemplate:list')],
)
async def get_performance_template_list(
        request: Request,
        template_page_query: Annotated[PerformanceTemplatePageQueryModel, Query()],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    # 获取分页数据
    template_page_query_result = await PerformanceTemplateService.get_template_list_services(
        query_db, template_page_query, is_page=True
    )
    logger.info('获取成功')

    return ResponseUtil.success(model_content=template_page_query_result)


@performance_template_controller.get(
    '/{id}',
    summary='获取绩效模板详情接口',
    description='用于获取指定绩效模板的详细信息（包含 KPI、行为态度、加减分项子表）',
    response_model=DataResponseModel[PerformanceTemplateModel],
    dependencies=[UserInterfaceAuthDependency('personnel:performanceTemplate:query')],
)
async def query_detail_performance_template(
        request: Request,
        id: Annotated[int, Path(description='绩效模板 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    detail_template_result = await PerformanceTemplateService.template_detail_services(query_db, id)
    logger.info(f'获取 id 为{id}的信息成功')

    return ResponseUtil.success(data=detail_template_result)


@performance_template_controller.post(
    '',
    summary='新增绩效模板接口',
    description='用于新增绩效模板（同时保存 KPI、行为态度、加减分项子表）',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('personnel:performanceTemplate:add')],
)
@ValidateFields(validate_model='add_template')
@Log(title='绩效模板', business_type=BusinessType.INSERT)
async def add_performance_template(
        request: Request,
        add_template: AddPerformanceTemplateModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    # 从 current_user.user.user_id 获取用户 ID
    user_id = current_user.user.user_id if current_user.user and current_user.user.user_id else 0
    add_template_result = await PerformanceTemplateService.add_template_services(
        request, query_db, add_template, user_id
    )
    logger.info(add_template_result.message)

    return ResponseUtil.success(msg=add_template_result.message)


@performance_template_controller.put(
    '',
    summary='编辑绩效模板接口',
    description='用于编辑绩效模板（同时同步 KPI、行为态度、加减分项子表）',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('personnel:performanceTemplate:edit')],
)
@ValidateFields(validate_model='edit_template')
@Log(title='绩效模板', business_type=BusinessType.UPDATE)
async def edit_performance_template(
        request: Request,
        edit_template: EditPerformanceTemplateModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    edit_template_result = await PerformanceTemplateService.edit_template_services(
        request, query_db, edit_template
    )
    logger.info(edit_template_result.message)

    return ResponseUtil.success(msg=edit_template_result.message)


@performance_template_controller.delete(
    '/{id}',
    summary='删除绩效模板接口',
    description='用于删除绩效模板（同时删除子表数据）',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('personnel:performanceTemplate:remove')],
)
@Log(title='绩效模板', business_type=BusinessType.DELETE)
async def delete_performance_template(
        request: Request,
        id: Annotated[int, Path(description='需要删除的绩效模板 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    delete_template = DeletePerformanceTemplateModel(id=id)
    delete_template_result = await PerformanceTemplateService.delete_template_services(
        request, query_db, delete_template
    )
    logger.info(delete_template_result.message)

    return ResponseUtil.success(msg=delete_template_result.message)


@performance_template_controller.put(
    '/set',
    summary='设置绩效模板状态接口',
    description='用于设置绩效模板状态（禁用/启用）',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('personnel:performanceTemplate:edit')],
)
@Log(title='绩效模板', business_type=BusinessType.UPDATE)
async def set_performance_template_status(
        request: Request,
        set_template: EditPerformanceTemplateModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    set_template_result = await PerformanceTemplateService.set_template_status_services(
        request, query_db, set_template
    )
    logger.info(set_template_result.message)

    return ResponseUtil.success(msg=set_template_result.message)
