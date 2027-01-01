from typing import Annotated

from fastapi import Path, Query, Request, Response
from pydantic_validation_decorator import ValidateFields
from sqlalchemy import ColumnElement
from sqlalchemy.ext.asyncio import AsyncSession

from common.annotation.log_annotation import Log
from common.aspect.data_scope import DataScopeDependency
from common.aspect.db_seesion import DBSessionDependency
from common.aspect.interface_auth import UserInterfaceAuthDependency
from common.aspect.pre_auth import CurrentUserDependency, PreAuthDependency
from common.enums import BusinessType
from common.router import APIRouterPro
from common.vo import DataResponseModel, PageResponseModel, ResponseBaseModel
from module_admin.entity.do.user_do import SysUser
from module_admin.entity.vo.user_vo import CurrentUserModel
from module_personnel.entity.vo.performance_staff_vo import (
    AddPerformanceStaffModel,
    DeletePerformanceStaffModel,
    EditPerformanceStaffModel,
    PerformanceStaffModel,
    PerformanceStaffPageQueryModel,
    PerformanceStaffTemplateOptionModel,
    PerformanceStaffUserOptionModel,
)
from module_personnel.service.performance_staff_service import PerformanceStaffService
from utils.log_util import logger
from utils.response_util import ResponseUtil

performance_staff_controller = APIRouterPro(
    prefix='/personnel/performanceStaff',
    order_num=6,
    tags=['人事管理 - 绩效人员'],
    dependencies=[PreAuthDependency()],
)


@performance_staff_controller.get(
    '/list',
    summary='获取绩效人员分页列表接口',
    description='用于获取绩效人员分页列表（含员工、部门、岗位及关联绩效模板信息）',
    response_model=PageResponseModel[PerformanceStaffModel],
    # dependencies=[UserInterfaceAuthDependency('personnel:performanceStaff:list')],
)
async def get_performance_staff_list(
        request: Request,
        staff_page_query: Annotated[PerformanceStaffPageQueryModel, Query()],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        data_scope_sql: Annotated[ColumnElement, DataScopeDependency(SysUser)],
) -> Response:
    # 获取分页数据
    staff_page_query_result = await PerformanceStaffService.get_staff_list_services(
        query_db, staff_page_query, data_scope_sql, is_page=True
    )
    logger.info('获取成功')

    return ResponseUtil.success(model_content=staff_page_query_result)


@performance_staff_controller.get(
    '/templateOptions',
    summary='获取可选绩效模板选项接口',
    description='用于获取绩效员工配置时可关联的绩效模板（仅启用状态）',
    response_model=DataResponseModel[list[PerformanceStaffTemplateOptionModel]],
    # dependencies=[UserInterfaceAuthDependency('personnel:performanceStaff:list')],
)
async def get_performance_staff_template_options(
        request: Request,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    template_options_result = await PerformanceStaffService.template_options_services(query_db)
    logger.info('获取成功')

    return ResponseUtil.success(data=[option.model_dump(by_alias=True) for option in template_options_result])


@performance_staff_controller.get(
    '/userOptions',
    summary='获取可选人员选项接口',
    description='用于获取绩效员工及各环节负责人下拉数据，可通过 excludeConfigured 排除已配置绩效的员工',
    response_model=DataResponseModel[list[PerformanceStaffUserOptionModel]],
    # dependencies=[UserInterfaceAuthDependency('personnel:performanceStaff:list')],
)
async def get_performance_staff_user_options(
        request: Request,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        keywords: Annotated[str | None, Query(description='关键字（姓名/账号/员工编号）')] = None,
        exclude_configured: Annotated[bool, Query(alias='excludeConfigured', description='是否排除已配置绩效的员工')] = False,
) -> Response:
    user_options_result = await PerformanceStaffService.user_options_services(
        query_db, keywords, exclude_configured
    )
    logger.info('获取成功')

    return ResponseUtil.success(data=[option.model_dump(by_alias=True) for option in user_options_result])


@performance_staff_controller.get(
    '/{id}',
    summary='获取绩效人员详情接口',
    description='用于获取指定绩效人员配置的详细信息（含关联绩效模板及 KPI、行为态度、加减分项子表）',
    response_model=DataResponseModel[PerformanceStaffModel],
    dependencies=[UserInterfaceAuthDependency('personnel:performanceStaff:query')],
)
async def query_detail_performance_staff(
        request: Request,
        staff_id: Annotated[int, Path(alias='id', description='绩效人员 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    detail_staff_result = await PerformanceStaffService.staff_detail_services(query_db, staff_id)
    logger.info(f'获取 id 为{staff_id}的信息成功')

    return ResponseUtil.success(data=detail_staff_result)


@performance_staff_controller.post(
    '',
    summary='新增绩效人员接口',
    description='用于为员工配置绩效模板及各环节负责人',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('personnel:performanceStaff:add')],
)
@ValidateFields(validate_model='add_staff')
@Log(title='绩效人员', business_type=BusinessType.INSERT)
async def add_performance_staff(
        request: Request,
        add_staff: AddPerformanceStaffModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id if current_user.user and current_user.user.user_id else 0
    add_staff_result = await PerformanceStaffService.add_staff_services(request, query_db, add_staff, user_id)
    logger.info(add_staff_result.message)

    return ResponseUtil.success(msg=add_staff_result.message)


@performance_staff_controller.put(
    '',
    summary='编辑绩效人员接口',
    description='用于修改员工的绩效模板及各环节负责人配置',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('personnel:performanceStaff:edit')],
)
@ValidateFields(validate_model='edit_staff')
@Log(title='绩效人员', business_type=BusinessType.UPDATE)
async def edit_performance_staff(
        request: Request,
        edit_staff: EditPerformanceStaffModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    edit_staff_result = await PerformanceStaffService.edit_staff_services(request, query_db, edit_staff)
    logger.info(edit_staff_result.message)

    return ResponseUtil.success(msg=edit_staff_result.message)


@performance_staff_controller.delete(
    '/{ids}',
    summary='删除绩效人员接口',
    description='用于删除绩效人员配置，多个 ID 以逗号分隔',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('personnel:performanceStaff:remove')],
)
@Log(title='绩效人员', business_type=BusinessType.DELETE)
async def delete_performance_staff(
        request: Request,
        ids: Annotated[str, Path(description='需要删除的绩效人员 ID（多个以逗号分隔）')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    delete_staff = DeletePerformanceStaffModel(ids=ids)
    delete_staff_result = await PerformanceStaffService.delete_staff_services(request, query_db, delete_staff)
    logger.info(delete_staff_result.message)

    return ResponseUtil.success(msg=delete_staff_result.message)
