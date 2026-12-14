from typing import Annotated

from fastapi import Body, Path, Query, Request, Response
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.sql import ColumnElement

from common.annotation.log_annotation import Log
from common.aspect.data_scope import DataScopeDependency
from common.aspect.db_seesion import DBSessionDependency
from common.aspect.interface_auth import UserInterfaceAuthDependency
from common.aspect.pre_auth import CurrentUserDependency, PreAuthDependency
from common.enums import BusinessType
from common.router import APIRouterPro
from module_admin.entity.do.entry_apply_do import OaEntryApply
from module_admin.entity.vo.entry_apply_vo import EntryApplyBaseModel, EntryApplyPageQueryModel
from module_admin.entity.vo.user_vo import CurrentUserModel
from module_admin.service.entry_apply_service import EntryApplyService
from utils.response_util import ResponseUtil

entry_apply_controller = APIRouterPro(
    prefix='/personnel/entry',
    order_num=3,
    tags=['人事管理-入职申请'],
    dependencies=[PreAuthDependency()],
)


@entry_apply_controller.get(
    '/list',
    summary='获取入职申请列表',
    description='用于获取入职申请列表，支持全部、我申请的、待我审批、我已审批、抄送我的页签',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('personnel:talent:list')],
)
async def get_entry_apply_list(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[EntryApplyPageQueryModel, Query()],
    data_scope_sql: Annotated[ColumnElement, DataScopeDependency(OaEntryApply, user_alias='admin_id', dept_alias='did')],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id
    result = await EntryApplyService.get_page_list_service(query_db, query_object, data_scope_sql, user_id, True)
    return ResponseUtil.success(model_content=result)


@entry_apply_controller.post(
    '/add',
    summary='新增入职申请',
    description='用于新增入职申请',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('personnel:talent:add')],
)
@Log(title='入职申请-新增', business_type=BusinessType.INSERT)
async def add_entry_apply(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    query_object: Annotated[EntryApplyBaseModel, Body()],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    query_object.admin_id = current_user.user.user_id
    query_object.did = current_user.user.dept_id
    result = await EntryApplyService.add_service(query_db, query_object, current_user.user.user_id)
    return ResponseUtil.success(msg=result.message, data=result.result)


@entry_apply_controller.put(
    '/update',
    summary='更新入职申请',
    description='用于更新入职申请',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('personnel:talent:update')],
)
@Log(title='入职申请-编辑', business_type=BusinessType.UPDATE)
async def update_entry_apply(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    model: Annotated[EntryApplyBaseModel, Body()],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    result = await EntryApplyService.update_service(query_db, model, current_user.user.user_id)
    return ResponseUtil.success(msg=result.message)


@entry_apply_controller.get(
    '/detail/{id}',
    summary='获取入职申请详情',
    description='用于获取入职申请详情及审批记录',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('personnel:talent:query')],
)
async def get_entry_apply(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    id: Annotated[int, Path(description='入职申请ID')],
) -> Response:
    result = await EntryApplyService.get_info_service(query_db, id)
    return ResponseUtil.success(data=result)


@entry_apply_controller.delete(
    '/delete/{id}',
    summary='删除入职申请',
    description='用于删除入职申请',
    response_model=None,
    dependencies=[UserInterfaceAuthDependency('personnel:talent:delete')],
)
@Log(title='入职申请-删除', business_type=BusinessType.DELETE)
async def delete_entry_apply(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    id: Annotated[int, Path(description='入职申请ID')],
    current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    result = await EntryApplyService.del_by_id(query_db, id, current_user.user.user_id)
    return ResponseUtil.success(msg=result.message)
