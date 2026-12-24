import io
import urllib.parse
from datetime import datetime

from fastapi import Query, Request, Response
from typing import Annotated
from fastapi.responses import StreamingResponse
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.sql import ColumnElement

from common.annotation.log_annotation import Log
from common.aspect.data_scope import DataScopeDependency
from common.aspect.db_seesion import DBSessionDependency
from common.aspect.interface_auth import UserInterfaceAuthDependency
from common.aspect.pre_auth import PreAuthDependency, CurrentUserDependency
from common.enums import BusinessType
from common.router import APIRouterPro
from module_finance.entity.do.invoice_do import OaInvoiceIncome
from module_finance.entity.vo.invoice_vo import OaInvoiceIncomePageQueryModel
from module_finance.service.invoice_service import InvoiceService
from module_admin.entity.vo.user_vo import CurrentUserModel
from utils.response_util import ResponseUtil

finance_income_controller = APIRouterPro(
    prefix='/finance/income', order_num=3, tags=['财务管理-发票回款'], dependencies=[PreAuthDependency()]
)


@finance_income_controller.get(
    "/list",
    summary='获取发票回款列表',
    description='根据发票抬头模糊查询获取发票回款列表',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:invoice:income:list')],
)
async def get_income_list(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaInvoiceIncomePageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaInvoiceIncome)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    result = await InvoiceService.get_income_list_service(query_db, query_object, data_scope_sql)
    return ResponseUtil.success(model_content=result)


@finance_income_controller.get(
    "/detail/{id}",
    summary='获取发票回款详情',
    description='用于获取发票回款详情',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:invoice:income:list')],
)
async def get_income_detail(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    id: int,
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaInvoiceIncome)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    result = await InvoiceService.get_income_info_service(query_db, id, data_scope_sql)
    return ResponseUtil.success(data=result)


@finance_income_controller.get(
    "/summary",
    summary='获取发票回款汇总',
    description='根据查询条件获取回款记录数、回款总额',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:invoice:income:list')],
)
async def get_income_summary(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaInvoiceIncomePageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaInvoiceIncome)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    result = await InvoiceService.get_income_summary_service(query_db, query_object, data_scope_sql)
    return ResponseUtil.success(data=result)


@finance_income_controller.get(
    "/export",
    summary='导出发票回款列表',
    description='根据查询条件导出发票回款列表',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:invoice:income:list')],
)
@Log(title='发票回款-导出', business_type=BusinessType.EXPORT)
async def export_income(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaInvoiceIncomePageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaInvoiceIncome)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    result = await InvoiceService.export_income_list_service(query_db, query_object, data_scope_sql)
    filename = f'发票回款_{datetime.now().strftime("%Y%m%d%H%M%S")}.xlsx'
    encoded_filename = urllib.parse.quote(filename)
    return StreamingResponse(
        io.BytesIO(result),
        media_type='application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        headers={'Content-Disposition': f"attachment; filename*=UTF-8''{encoded_filename}"},
    )
