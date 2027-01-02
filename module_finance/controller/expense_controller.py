import io
import os
import urllib.parse
import uuid
from datetime import datetime

from fastapi import File, Form, Path, Query, Request, Response, UploadFile,Body
from fastapi.responses import StreamingResponse, FileResponse
from typing import Annotated, List, Union
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.sql import ColumnElement

from common.annotation.log_annotation import Log
from common.aspect.data_scope import DataScopeDependency
from common.aspect.db_seesion import DBSessionDependency
from common.aspect.interface_auth import UserInterfaceAuthDependency
from common.aspect.pre_auth import PreAuthDependency, CurrentUserDependency
from common.enums import BusinessType
from common.router import APIRouterPro
from module_finance.dao.expense_dao import ExpenseDao
from module_finance.entity.do.expense_do import OaExpense
from module_finance.entity.vo.expense_vo import OaExpenseBaseModel, OaExpensePageQueryModel, OaExpenseDetailModel, \
    OaExpenseAttachmentAddModel, OaExpenseAttachmentDeleteModel
from module_finance.service.expense_service import OaExpenseService
from module_admin.entity.vo.user_vo import (
    CurrentUserModel
)
from utils.file_util import get_file_ext, get_uploads_dir, save_upload_file
from utils.response_util import ResponseUtil

# 报销附件存储配置
EXPENSE_ATTACHMENT_SUB_DIR = "expense_attachments"
EXPENSE_ATTACHMENT_ALLOWED_EXTENSIONS = {"jpg", "jpeg", "png", "pdf", "docx", "doc", "xlsx", "xls", "zip", "rar"}

def expense_attachment_upload_dir() -> str:
    """报销附件存储根目录（<UPLOAD_BASE_DIR>/uploads/expense_attachments）"""
    return os.path.join(get_uploads_dir(), EXPENSE_ATTACHMENT_SUB_DIR)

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


# ------------------------------------  报销附件  ------------------------------------
@finance_expense_controller.post(
    "/attachment",
    summary='新增报销附件',
    description='用于批量新增报销附件（先调用附件上传接口获取文件信息，再调用本接口关联到报销记录）',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:expense:add')],
)
@Log(title="报销管理-新增附件", business_type=BusinessType.INSERT)
async def add_attachment(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    models: Annotated[Union[OaExpenseAttachmentAddModel, List[OaExpenseAttachmentAddModel]],
                      Body(..., description='附件信息，支持单个对象或数组')],
) -> Response:
    attachment_list = models if isinstance(models, list) else [models]
    result = await OaExpenseService.add_attachment_services(query_db, attachment_list)
    return ResponseUtil.success(msg=result.message, data=result.result)

@finance_expense_controller.delete(
    "/attachment/{ids}",
    summary='删除报销附件',
    description='用于删除报销附件',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:expense:delete')],
)
@Log(title="报销管理-删除附件", business_type=BusinessType.DELETE)
async def delete_attachment(
    request: Request,
    ids: Annotated[str, Path(description='需要删除的附件ID，多个用逗号分隔')],
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    result = await OaExpenseService.delete_attachment_services(query_db, OaExpenseAttachmentDeleteModel(ids=ids))
    return ResponseUtil.success(msg=result.message)

@finance_expense_controller.post(
    "/attachment/upload",
    summary='上传报销附件',
    description='用于上传报销附件（仅上传文件，不关联数据库）',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:expense:add')],
)
@Log(title="报销管理-上传附件", business_type=BusinessType.INSERT)
async def upload_attachment(
    request: Request,
    file: Annotated[UploadFile, File(..., description='附件文件')],
) -> Response:
    """上传报销附件（仅落盘，不关联数据库）"""
    file_ext = get_file_ext(file.filename or '')
    if file_ext not in EXPENSE_ATTACHMENT_ALLOWED_EXTENSIONS:
        return ResponseUtil.error(
            msg=f'文件格式不支持，仅支持：{", ".join(sorted(EXPENSE_ATTACHMENT_ALLOWED_EXTENSIONS))}，当前文件：{file.filename}'
        )

    date_dir = datetime.now().strftime("%Y%m%d")
    save_dir = os.path.join(expense_attachment_upload_dir(), "temp", date_dir)
    os.makedirs(save_dir, exist_ok=True)
    unique_filename = f"{uuid.uuid4()}.{file_ext}"
    absolute_path = os.path.join(save_dir, unique_filename)
    relative_path = os.path.join("temp", date_dir, unique_filename)

    try:
        file_size = await save_upload_file(file, absolute_path)
    except Exception as e:
        if os.path.exists(absolute_path):
            os.remove(absolute_path)
        return ResponseUtil.error(msg=f'附件上传失败：{str(e)}')

    response_data = {
        "fileName": file.filename,
        "filePath": relative_path,
        "fileSize": file_size,
        "fileExt": file_ext,
        "fileMime": file.content_type or 'application/octet-stream'
    }
    return ResponseUtil.success(msg="上传成功", data=response_data)

@finance_expense_controller.post(
    "/attachment/upload/batch",
    summary='批量上传报销附件',
    description='用于批量上传报销附件（仅上传文件，不关联数据库）',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:expense:add')],
)
@Log(title="报销管理-批量上传附件", business_type=BusinessType.INSERT)
async def batch_upload_attachment(
    request: Request,
    files: List[UploadFile] = File(..., description='附件文件列表'),
) -> Response:
    """批量上传报销附件（仅落盘，不关联数据库）"""
    if not files:
        return ResponseUtil.error(msg='请选择需要上传的附件')

    invalid_names = [
        item.filename for item in files
        if get_file_ext(item.filename or '') not in EXPENSE_ATTACHMENT_ALLOWED_EXTENSIONS
    ]
    if invalid_names:
        return ResponseUtil.error(
            msg=f'以下文件格式不支持（仅支持：{", ".join(sorted(EXPENSE_ATTACHMENT_ALLOWED_EXTENSIONS))}）：{"、".join(invalid_names)}'
        )

    date_dir = datetime.now().strftime("%Y%m%d")
    save_dir = os.path.join(expense_attachment_upload_dir(), "temp", date_dir)
    os.makedirs(save_dir, exist_ok=True)

    uploaded_files = []
    saved_paths = []
    try:
        for item in files:
            file_ext = get_file_ext(item.filename or '')
            unique_filename = f"{uuid.uuid4()}.{file_ext}"
            absolute_path = os.path.join(save_dir, unique_filename)
            file_size = await save_upload_file(item, absolute_path)
            saved_paths.append(absolute_path)
            uploaded_files.append({
                "fileName": item.filename,
                "filePath": os.path.join("temp", date_dir, unique_filename),
                "fileSize": file_size,
                "fileExt": file_ext,
                "fileMime": item.content_type or 'application/octet-stream'
            })
    except Exception as e:
        # 任一文件保存失败时清理本次已保存的文件
        for path in saved_paths:
            if os.path.exists(path):
                os.remove(path)
        return ResponseUtil.error(msg=f'附件上传失败：{str(e)}')

    return ResponseUtil.success(msg="上传成功", data=uploaded_files)

@finance_expense_controller.get(
    "/attachment/download/{attachment_id}",
    summary='下载报销附件',
    description='用于下载报销附件',
    response_model=None,
    # dependencies=[UserInterfaceAuthDependency('finance:expense:query')],
)
async def download_attachment(
    request: Request,
    attachment_id: Annotated[int, Path(description='附件ID')],
    query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    attachment = await ExpenseDao.get_attachment_by_id(query_db, attachment_id)
    if not attachment:
        return ResponseUtil.error(msg='附件不存在或已删除')
    # 依次在 uploads 根目录、uploads/expense_attachments 业务目录下查找文件
    candidate_paths = [
        os.path.join(get_uploads_dir(), attachment.file_path),
        os.path.join(expense_attachment_upload_dir(), attachment.file_path),
    ]
    absolute_path = next((path for path in candidate_paths if os.path.exists(path)), None)
    if not absolute_path:
        return ResponseUtil.error(msg='附件文件已被删除')
    encoded_filename = urllib.parse.quote(attachment.file_name)
    response = FileResponse(
        path=absolute_path,
        media_type=attachment.file_mime or 'application/octet-stream',
        filename=attachment.file_name
    )
    response.headers["Content-Disposition"] = f"attachment; filename*=UTF-8''{encoded_filename}"
    return response
