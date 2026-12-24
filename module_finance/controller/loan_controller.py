import io
import urllib.parse
from datetime import datetime

from fastapi import File, Form, Path, Query, Request, Response, UploadFile,Body
from fastapi.responses import StreamingResponse
from typing import Annotated
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.sql import ColumnElement

from common.annotation.log_annotation import Log
from common.aspect.data_scope import DataScopeDependency
from common.aspect.db_seesion import DBSessionDependency
from common.aspect.interface_auth import UserInterfaceAuthDependency
from common.aspect.pre_auth import PreAuthDependency, CurrentUserDependency
from common.enums import BusinessType
from common.router import APIRouterPro
from module_finance.entity.do.loan_do import OaLoan
from module_finance.entity.vo.loan_vo import OaLoanPageQueryModel, OaLoanBaseModel, OaLoanQueryModel
from module_finance.service.loan_service import OaLoanService
from module_admin.entity.vo.user_vo import (
    CurrentUserModel
)
from utils.response_util import ResponseUtil

finance_loan_controller = APIRouterPro(
    prefix='/finance/loan', order_num=3, tags=['财务管理-借支管理'], dependencies=[PreAuthDependency()]
)

@finance_loan_controller.get(
    "/list",
    summary='获取借支管理列表',
    description='用于获取借支管理列表',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:loan:list')],
)
async def get_page_list(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaLoanPageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaLoan)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id
    result = await OaLoanService.get_page_list_service(query_db,query_object,data_scope_sql,user_id,True)
    return ResponseUtil.success(model_content=result)

@finance_loan_controller.get(
    "/summary",
    summary='获取借支管理汇总',
    description='根据查询条件获取借支记录数、借支总额、已冲抵金额',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:loan:list')],
)
async def get_loan_summary(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaLoanQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaLoan)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id
    result = await OaLoanService.get_summary_service(query_db, query_object, data_scope_sql, user_id)
    return ResponseUtil.success(data=result)

@finance_loan_controller.get(
    "/export",
    summary='导出借支管理列表',
    description='根据查询条件导出借支管理列表',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:loan:list')],
)
@Log(title='借支管理-导出', business_type=BusinessType.EXPORT)
async def export_loan(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaLoanQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaLoan)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id
    result = await OaLoanService.export_list_service(query_db, query_object, data_scope_sql, user_id)
    filename = f'借支管理_{datetime.now().strftime("%Y%m%d%H%M%S")}.xlsx'
    encoded_filename = urllib.parse.quote(filename)
    return StreamingResponse(
        io.BytesIO(result),
        media_type='application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        headers={'Content-Disposition': f"attachment; filename*=UTF-8''{encoded_filename}"},
    )

@finance_loan_controller.get(
    "/user/list",
    summary='获取用户借支管理列表',
    description='用于用户获取借支管理列表',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:loan:list')],
)
async def get_page_list(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],  # 数据库会话
    query_object: Annotated[OaLoanPageQueryModel, Query()],  # 查询参数对象
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaLoan)],  # 数据权限SQL
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],  # 当前用户信息
) -> Response:
    user_id = current_user.user.user_id  # 获取当前用户ID
    query_object.admin_id = user_id  # 设置查询对象的管理员ID
    result = await OaLoanService.get_page_list_service(query_db,query_object,data_scope_sql,user_id,True)  # 调用服务获取分页列表
    return ResponseUtil.success(model_content=result)  # 返回成功响应

@finance_loan_controller.post(
    "/add",
    summary='新增借支管理',
    description='用于新增借支管理',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:loan:add')],
)
@Log(title='借支管理-新增',business_type=BusinessType.INSERT)
async def add_loan(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaLoanBaseModel, Body()],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    query_object.admin_id = current_user.user.user_id
    query_object.did = current_user.user.dept_id
    result = await OaLoanService.add_service(query_db, query_object)
    return ResponseUtil.success(msg=result.message, data=result.result)

@finance_loan_controller.put(
    "/update",
    summary='更新借支管理',
    description='用于更新借支管理',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:loan:update')],
)
@Log(title='借支管理-编辑',business_type=BusinessType.UPDATE)
async def update_loan(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    model: Annotated[OaLoanBaseModel, Body()],
)->Response:
    result = await OaLoanService().update_service(query_db, model)
    return ResponseUtil.success(msg=result.message)

@finance_loan_controller.get(
    "/detail/{id}",
    summary='获取借支管理详情',
    description='用于获取借支管理详情',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:loan:query')],
)
async def get_loan(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    id: int,
) -> Response:
    result = await OaLoanService.get_info_service(query_db, id)
    return ResponseUtil.success(data=result)

@finance_loan_controller.delete(
    "/delete/{id}",
    summary='删除借支管理',
    description='用于删除借支管理',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:loan:delete')],
)
@Log(title='借支管理-删除',business_type=BusinessType.DELETE)
async def delete_loan(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    id: int,
) -> Response:
    result =  await OaLoanService.del_by_id(query_db, id)
    return ResponseUtil.success(msg=result.message)

@finance_loan_controller.put(
    "/pay",
    summary='打款',
    description='用于打款',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:loan:pay')],
)
@Log(title='借支管理-打款',business_type=BusinessType.UPDATE)
async def pay_loan(
        request: Request,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        data: Annotated[OaLoanBaseModel, Body()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    userId = current_user.user.user_id
    result =  await OaLoanService.pay_loan(query_db, data, userId)
    return ResponseUtil.success(msg=result.message)

@finance_loan_controller.put(
    "/back",
    summary='还款',
    description='用于还款',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:loan:back')],
)
@Log(title='借支管理-还款',business_type=BusinessType.UPDATE)
async def back_loan(
        request: Request,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        data: Annotated[OaLoanBaseModel, Body()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    userId = current_user.user.user_id
    result =  await OaLoanService.back_loan(query_db, data, userId)
    return ResponseUtil.success(msg=result.message)