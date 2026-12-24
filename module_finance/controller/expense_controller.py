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
from module_finance.entity.do.expense_do import OaExpense
from module_finance.entity.vo.expense_vo import OaExpenseBaseModel, OaExpensePageQueryModel, OaExpenseDetailModel
from module_finance.service.expense_service import OaExpenseService
from module_admin.entity.vo.user_vo import (
    CurrentUserModel
)
from utils.response_util import ResponseUtil

finance_expense_controller = APIRouterPro(
    prefix='/finance/expense', order_num=3, tags=['财务管理-报销管理'], dependencies=[PreAuthDependency()]
)

@finance_expense_controller.get(
    "/list",
    summary='获取报销管理列表',
    description='用于获取报销管理列表',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:expense:list')],
)
async def get_page_list(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaExpensePageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaExpense)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id
    result = await OaExpenseService.get_page_list_service(query_db,query_object,data_scope_sql,user_id,True)
    return ResponseUtil.success(model_content=result)

@finance_expense_controller.get(
    "/summary",
    summary='获取报销管理汇总',
    description='根据查询条件获取报销记录数、报销总额、已冲抵金额、需打款金额',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:expense:list')],
)
async def get_expense_summary(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaExpensePageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaExpense)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id
    result = await OaExpenseService.get_summary_service(query_db, query_object, data_scope_sql, user_id)
    return ResponseUtil.success(data=result)

@finance_expense_controller.get(
    "/export",
    summary='导出报销管理列表',
    description='根据查询条件导出报销管理列表',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:expense:list')],
)
@Log(title='报销管理-导出', business_type=BusinessType.EXPORT)
async def export_expense(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaExpensePageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaExpense)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id
    result = await OaExpenseService.export_list_service(query_db, query_object, data_scope_sql, user_id)
    filename = f'报销管理_{datetime.now().strftime("%Y%m%d%H%M%S")}.xlsx'
    encoded_filename = urllib.parse.quote(filename)
    return StreamingResponse(
        io.BytesIO(result),
        media_type='application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        headers={'Content-Disposition': f"attachment; filename*=UTF-8''{encoded_filename}"},
    )

@finance_expense_controller.get(
    "/user/list",
    summary='获取用户报销管理列表',
    description='用于用户获取报销管理列表',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:expense:list')],
)
async def get_page_list(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaExpensePageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaExpense)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id
    query_object.admin_id = user_id
    result = await OaExpenseService.get_page_list_service(query_db,query_object,data_scope_sql,user_id,True)
    return ResponseUtil.success(model_content=result)

@finance_expense_controller.post(
    "/add",
    summary='新增报销管理',
    description='用于新增报销管理',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:expense:add')],
)
@Log(title="新增报销管理", business_type=BusinessType.INSERT)
async def add(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaExpenseDetailModel, Body()],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    query_object.admin_id = current_user.user.user_id
    query_object.did = current_user.user.dept.dept_id
    result = await OaExpenseService.add_service(query_db, query_object)
    return ResponseUtil.success(msg=result.message, data=result.result)

@finance_expense_controller.put(
    "/update",
    summary='更新报销管理',
    description='用于更新报销管理',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:expense:update')],
)
@Log(title="更新报销管理", business_type=BusinessType.UPDATE)
async def update_expense(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    model: Annotated[OaExpenseDetailModel, Body()],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
)->Response:
    model.admin_id = current_user.user.user_id
    model.did = current_user.user.dept.dept_id
    result = await OaExpenseService.update_service(query_db, model)
    return ResponseUtil.success(msg=result.message)

@finance_expense_controller.get(
    "/detail/{id}",
    summary='获取报销管理详情',
    description='用于获取报销管理详情',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:expense:query')],
)
async def get_expense(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    id: int,
) -> Response:
    result = await OaExpenseService.get_info_service(query_db, id)
    return ResponseUtil.success(data=result)

@finance_expense_controller.delete(
    "/delete/{id}",
    summary='删除报销管理',
    description='用于删除报销管理',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:expense:delete')],
)
@Log(title="删除报销管理", business_type=BusinessType.DELETE)
async def delete_expense(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    id: int,
) -> Response:
    result =  await OaExpenseService.del_by_id(query_db, id)
    return ResponseUtil.success(msg=result.message)

@finance_expense_controller.put(
    "/pay",
    summary='打款',
    description='用于打款',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('finance:expense:pay')],
)
@Log(title="打款", business_type=BusinessType.UPDATE)
async def pay_expense(
        request: Request,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        data: Annotated[OaExpenseBaseModel, Body()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    userId = current_user.user.user_id
    result =  await OaExpenseService.pay_expense(query_db, data, userId)
    return ResponseUtil.success(msg=result.message)
