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
from module_finance.entity.do.ticket_do import OaTicket
from module_finance.entity.vo.ticket_vo import OaTicketPaymentPageQueryModel
from module_finance.service.ticket_service import TicketService
from module_admin.entity.vo.user_vo import CurrentUserModel
from utils.response_util import ResponseUtil

finance_payment_controller = APIRouterPro(
    prefix='/finance/payment', order_num=3, tags=['财务管理-收票付款'], dependencies=[PreAuthDependency()]
)


@finance_payment_controller.get(
    "/list",
    summary='获取收票付款列表',
    description='根据发票抬头模糊查询获取收票付款列表',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:ticket:payment:list')],
)
async def get_payment_list(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaTicketPaymentPageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaTicket)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    result = await TicketService.get_payment_list_service(query_db, query_object, data_scope_sql)
    return ResponseUtil.success(model_content=result)


@finance_payment_controller.get(
    "/detail/{id}",
    summary='获取收票付款详情',
    description='用于获取收票付款详情',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:ticket:payment:list')],
)
async def get_payment_detail(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    id: int,
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaTicket)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    result = await TicketService.get_payment_info_service(query_db, id, data_scope_sql)
    return ResponseUtil.success(data=result)


@finance_payment_controller.get(
    "/summary",
    summary='获取收票付款汇总',
    description='根据查询条件获取付款记录数、付款总额',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:ticket:payment:list')],
)
async def get_payment_summary(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaTicketPaymentPageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaTicket)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    result = await TicketService.get_payment_summary_service(query_db, query_object, data_scope_sql)
    return ResponseUtil.success(data=result)


@finance_payment_controller.get(
    "/export",
    summary='导出收票付款列表',
    description='根据查询条件导出收票付款列表',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:ticket:payment:list')],
)
@Log(title='收票付款-导出', business_type=BusinessType.EXPORT)
async def export_payment(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[OaTicketPaymentPageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaTicket)],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    result = await TicketService.export_payment_list_service(query_db, query_object, data_scope_sql)
    filename = f'收票付款_{datetime.now().strftime("%Y%m%d%H%M%S")}.xlsx'
    encoded_filename = urllib.parse.quote(filename)
    return StreamingResponse(
        io.BytesIO(result),
        media_type='application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        headers={'Content-Disposition': f"attachment; filename*=UTF-8''{encoded_filename}"},
    )
