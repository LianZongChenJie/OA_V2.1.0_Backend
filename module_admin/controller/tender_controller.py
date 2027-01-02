from datetime import datetime
from typing import Annotated, Any
from fastapi import Request, Response, Query, Path, UploadFile, File
from fastapi.responses import StreamingResponse
from sqlalchemy import select  # 新增：导入select函数
from sqlalchemy.ext.asyncio import AsyncSession
from fastapi.encoders import jsonable_encoder
import urllib.parse

from module_admin.entity.do.tender_do import OaProjectTenderAttachment

import os
from fastapi.responses import FileResponse
from utils.file_util import get_tender_upload_dir, get_uploads_dir

# 模拟缺失的模型定义（项目中已有可删除）
from pydantic import BaseModel
class UserModel(BaseModel):
    """模拟用户模型"""
    user_name: str

class CurrentUserModel(BaseModel):
    """模拟当前用户模型"""
    user: UserModel

# 原有导入
from common.annotation.log_annotation import Log
from common.aspect.data_scope import DataScopeDependency
from common.aspect.db_seesion import DBSessionDependency
from common.aspect.interface_auth import UserInterfaceAuthDependency
from common.aspect.pre_auth import CurrentUserDependency, PreAuthDependency
from common.enums import BusinessType
from common.router import APIRouterPro
from common.vo import DataResponseModel, DynamicResponseModel, PageResponseModel, ResponseBaseModel
from module_admin.entity.vo.tender_vo import (
    TenderModel, TenderPageQueryModel, AddTenderModel, EditTenderModel,
    DeleteTenderModel, AddTenderAttachmentModel, DeleteTenderAttachmentModel,
    TenderAttachmentModel, TenderImportResponseModel
)
from module_admin.service.tender_service import TenderService
from exceptions.exception import ServiceException  # 新增：导入自定义异常
from utils.log_util import logger
from utils.response_util import ResponseUtil

# 路由定义
tender_controller = APIRouterPro(
    prefix='/tender', order_num=100, tags=['招投标管理'], dependencies=[PreAuthDependency()]
)

@tender_controller.get(
    '/list',
    summary='获取投标分页列表接口',
    description='用于获取投标分页列表',
    response_model=PageResponseModel[TenderModel],
    # dependencies=[UserInterfaceAuthDependency('tender:tender:list')],
)
async def get_tender_list(
        request: Request,
        tender_page_query: Annotated[TenderPageQueryModel, Query()],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    """获取投标分页列表"""
    try:
        logger.info(f'获取投标列表，page_num={tender_page_query.page_num}, page_size={tender_page_query.page_size}')
        
        tender_page_query_result = await TenderService.get_tender_list_services(
            query_db, tender_page_query, is_page=True
        )
        logger.info(f'获取投标列表成功，结果类型: {type(tender_page_query_result).__name__}')

        # 根据返回类型选择合适的响应方式
        from common.vo import PageModel
        if isinstance(tender_page_query_result, PageModel):
            # 分页结果：提取分页数据并转换
            result_dict = tender_page_query_result.model_dump()
            rows_data = result_dict.get('rows', [])
            processed_rows = []
            for item in rows_data:
                if hasattr(item, 'model_dump'):
                    row_dict = item.model_dump(by_alias=True)
                elif isinstance(item, dict):
                    row_dict = item.copy()
                else:
                    # 处理 SQLAlchemy Row 对象
                    from sqlalchemy.orm import class_mapper
                    try:
                        row_dict = {}
                        for key in item.keys():
                            value = getattr(item, key)
                            # 处理特殊类型
                            if hasattr(value, 'isoformat'):
                                # Date/DateTime 类型转换为字符串
                                row_dict[key] = value.isoformat()
                            elif hasattr(value, '__float__'):
                                # Decimal 类型转换为 float
                                row_dict[key] = float(value)
                            else:
                                row_dict[key] = value
                    except Exception as convert_error:
                        logger.error(f'数据转换失败：{str(convert_error)}')
                        row_dict = {'error': '数据转换失败'}
                
                # 时间格式化：将时间戳转换为可读格式
                if 'createTime' in row_dict and row_dict['createTime']:
                    try:
                        if isinstance(row_dict['createTime'], (int, float)):
                            row_dict['createTime'] = datetime.fromtimestamp(row_dict['createTime']).strftime('%Y-%m-%d %H:%M:%S')
                        elif hasattr(row_dict['createTime'], 'strftime'):
                            row_dict['createTime'] = row_dict['createTime'].strftime('%Y-%m-%d %H:%M:%S')
                    except Exception as e:
                        logger.warning(f'createTime格式化失败：{str(e)}')
                        pass
                if 'updateTime' in row_dict and row_dict['updateTime']:
                    try:
                        if isinstance(row_dict['updateTime'], (int, float)):
                            row_dict['updateTime'] = datetime.fromtimestamp(row_dict['updateTime']).strftime('%Y-%m-%d %H:%M:%S')
                        elif hasattr(row_dict['updateTime'], 'strftime'):
                            row_dict['updateTime'] = row_dict['updateTime'].strftime('%Y-%m-%d %H:%M:%S')
                    except Exception as e:
                        logger.warning(f'updateTime格式化失败：{str(e)}')
                        pass
                
                processed_rows.append(row_dict)
            
            page_info = {
                'rows': processed_rows,
                'total': result_dict.get('total', 0),
                'pageNum': result_dict.get('page_num', tender_page_query.page_num),
                'pageSize': result_dict.get('page_size', tender_page_query.page_size),
                'hasNext': result_dict.get('has_next', False)
            }
            return ResponseUtil.success(dict_content=page_info)
        elif isinstance(tender_page_query_result, list):
            # 列表结果：逐个处理
            processed_data = [
                item.model_dump(by_alias=True) if hasattr(item, 'model_dump')
                else jsonable_encoder(item)
                for item in tender_page_query_result
            ]
            return ResponseUtil.success(data=processed_data)
        else:
            # 其他类型：直接返回
            return ResponseUtil.success(data=tender_page_query_result)
    except ServiceException as e:
        logger.error(f'获取投标列表失败（业务异常）：{e.message}', exc_info=True)
        return ResponseUtil.error(msg=f'获取列表失败：{e.message}')
    except Exception as e:
        logger.error(f'获取投标列表失败（系统异常）：{str(e)}', exc_info=True)
        import traceback
        logger.error(f'异常堆栈：{traceback.format_exc()}')
        return ResponseUtil.error(msg=f'获取列表失败：{str(e)}')

@tender_controller.get(
    '/export',
    summary='导出投标信息接口',
    description='按照搜索条件导出投标信息到Excel',
    dependencies=[UserInterfaceAuthDependency('tender:tender:export')],
)
async def export_tender(
        request: Request,
        tender_page_query: Annotated[TenderPageQueryModel, Query()],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    """导出投标信息（支持搜索条件过滤）"""
    try:
        logger.info(f'导出投标信息，搜索条件: {tender_page_query}')
        
        # 调用服务层导出方法
        excel_file = await TenderService.export_tender_services(query_db, tender_page_query)
        
        filename = f'投标信息_{datetime.now().strftime("%Y%m%d_%H%M%S")}.xlsx'
        encoded_filename = urllib.parse.quote(filename)
        
        # 获取文件大小
        excel_file.seek(0, 2)  # 移动到文件末尾
        file_size = excel_file.tell()
        excel_file.seek(0)  # 重置到文件开头

        response = StreamingResponse(
            excel_file,
            media_type='application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
        )
        # 设置兼容Office的响应头
        response.headers["Content-Disposition"] = f"attachment; filename*=UTF-8''{encoded_filename}"
        response.headers["Content-Type"] = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
        response.headers["Content-Length"] = str(file_size)
        response.headers["Cache-Control"] = "no-cache"
        response.headers["X-Content-Type-Options"] = "nosniff"

        logger.info(f'导出投标信息成功，文件名：{filename}')
        return response
    except ServiceException as e:
        logger.error(f'导出投标信息失败：{e.message}')
        return ResponseUtil.error(msg=e.message.encode('utf-8').decode('latin-1'))
    except Exception as e:
        error_msg = f'导出失败：{str(e)}'
        logger.error(error_msg, exc_info=True)
        return ResponseUtil.error(msg=error_msg.encode('utf-8').decode('latin-1'))

@tender_controller.get(
    '/{tender_id}',
    summary='获取投标详情接口',
    description='用于获取投标详细信息',
    response_model=DynamicResponseModel[TenderModel],
    dependencies=[UserInterfaceAuthDependency('tender:tender:query')],
)
async def get_tender_detail(
        request: Request,
        tender_id: Annotated[int, Path(description='投标 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    """获取投标详情"""
    try:
        tender_detail = await TenderService.tender_detail_services(query_db, tender_id)
        logger.info(f'获取投标详情成功，ID：{tender_id}')

        if tender_detail and isinstance(tender_detail, dict):
            # 将 tender 和 attachments 中的字段转换为驼峰命名
            from utils.common_util import CamelCaseUtil
            result = {}
            if 'tender' in tender_detail:
                result['tender'] = CamelCaseUtil.transform_result(tender_detail['tender'])
            if 'attachments' in tender_detail:
                result['attachments'] = CamelCaseUtil.transform_result(tender_detail['attachments'])
            return ResponseUtil.success(data=result)
        elif tender_detail and hasattr(tender_detail, 'model_dump'):
            return ResponseUtil.success(data=tender_detail.model_dump(by_alias=True))
        return ResponseUtil.success(data=tender_detail)
    except ServiceException as e:
        logger.error(f'获取投标详情失败：{e.message}')
        return ResponseUtil.error(msg=e.message)
    except Exception as e:
        logger.error(f'获取投标详情失败：{str(e)}', exc_info=True)
        return ResponseUtil.error(msg=f'获取详情失败：{str(e)}')

@tender_controller.post(
    'add',
    summary='新增投标接口',
    description='用于新增投标',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('tender:tender:add')],
)
@Log(title='投标管理', business_type=BusinessType.INSERT)
async def add_tender(
        request: Request,
        add_tender: AddTenderModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    """新增投标"""
    try:
        add_tender.create_time = datetime.now()
        add_tender.update_time = datetime.now()
        await TenderService.add_tender_services(query_db, add_tender)
        logger.info(f'用户{current_user.user.user_name}新增投标成功')
        return ResponseUtil.success(msg='新增投标成功')
    except ServiceException as e:
        logger.error(f'新增投标失败：{e.message}')
        return ResponseUtil.error(msg=e.message)
    except Exception as e:
        logger.error(f'新增投标失败：{str(e)}', exc_info=True)
        return ResponseUtil.error(msg=f'新增失败：{str(e)}')

@tender_controller.post(
    'upd',
    summary='编辑投标接口',
    description='用于编辑投标',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('tender:tender:edit')],
)
@Log(title='投标管理', business_type=BusinessType.UPDATE)
async def edit_tender(
        request: Request,
        edit_tender: EditTenderModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    """编辑投标"""
    try:
        edit_tender.update_time = datetime.now()
        await TenderService.edit_tender_services(query_db, edit_tender)
        logger.info(f'用户{current_user.user.user_name}编辑投标成功，ID：{edit_tender.id}')
        return ResponseUtil.success(msg='编辑投标成功')
    except ServiceException as e:
        logger.error(f'编辑投标失败：{e.message}')
        return ResponseUtil.error(msg=e.message)
    except Exception as e:
        logger.error(f'编辑投标失败：{str(e)}', exc_info=True)
        return ResponseUtil.error(msg=f'编辑失败：{str(e)}')

@tender_controller.delete(
    '/{ids}',
    summary='删除投标接口',
    description='用于删除投标',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('tender:tender:remove')],
)
@Log(title='投标管理', business_type=BusinessType.DELETE)
async def delete_tender(
        request: Request,
        ids: Annotated[str, Path(description='需要删除的投标 ID，多个用逗号分隔')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    """删除投标（软删除）"""
    try:
        delete_tender_obj = DeleteTenderModel(
            ids=ids,
            update_by=current_user.user.user_name,
            update_time=datetime.now()
        )
        await TenderService.delete_tender_services(query_db, delete_tender_obj)
        logger.info(f'用户{current_user.user.user_name}删除投标成功，ID：{ids}')
        return ResponseUtil.success(msg='删除投标成功')
    except ServiceException as e:
        logger.error(f'删除投标失败：{e.message}')
        return ResponseUtil.error(msg=e.message)
    except Exception as e:
        logger.error(f'删除投标失败：{str(e)}', exc_info=True)
        return ResponseUtil.error(msg=f'删除失败：{str(e)}')

@tender_controller.post(
    '/attachment',
    summary='新增投标附件接口',
    description='用于新增投标附件',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('tender:attachment:add')],
)
@Log(title='投标附件', business_type=BusinessType.INSERT)
async def add_tender_attachment(
        request: Request,
        attachment: AddTenderAttachmentModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    """新增投标附件"""
    try:
        await TenderService.add_tender_attachment_services(query_db, attachment)
        logger.info(f'新增投标附件成功，投标ID：{attachment.project_tender_id}')
        return ResponseUtil.success(msg='新增投标附件成功')
    except ServiceException as e:
        logger.error(f'新增投标附件失败：{e.message}')
        return ResponseUtil.error(msg=e.message)
    except Exception as e:
        logger.error(f'新增投标附件失败：{str(e)}', exc_info=True)
        return ResponseUtil.error(msg=f'新增附件失败：{str(e)}')

@tender_controller.delete(
    '/attachment/{ids}',
    summary='删除投标附件接口',
    description='用于删除投标附件',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('tender:attachment:remove')],
)
@Log(title='投标附件', business_type=BusinessType.DELETE)
async def delete_tender_attachment(
        request: Request,
        ids: Annotated[str, Path(description='需要删除的附件 ID，多个用逗号分隔')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    """删除投标附件（软删除）"""
    try:
        delete_attachment_obj = DeleteTenderAttachmentModel(ids=ids)
        await TenderService.delete_tender_attachment_services(query_db, delete_attachment_obj)
        logger.info(f'删除投标附件成功，ID：{ids}')
        return ResponseUtil.success(msg='删除投标附件成功')
    except ServiceException as e:
        logger.error(f'删除投标附件失败：{e.message}')
        return ResponseUtil.error(msg=e.message)
    except Exception as e:
        logger.error(f'删除投标附件失败：{str(e)}', exc_info=True)
        return ResponseUtil.error(msg=f'删除附件失败：{str(e)}')

@tender_controller.get(
    '/import/template',
    summary='下载投标导入模板接口',
    description='用于下载投标信息Excel导入模板',
    dependencies=[UserInterfaceAuthDependency('tender:tender:import')],
)
async def download_tender_import_template(
        request: Request,
) -> Response:
    """下载投标导入Excel模板（修复中文编码问题）"""
    try:
        template_file = await TenderService.generate_tender_import_template()
        filename = f'投标信息导入模板_{datetime.now().strftime("%Y%m%d")}.xlsx'
        encoded_filename = urllib.parse.quote(filename)

        response = StreamingResponse(
            template_file,
            media_type='application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
        )
        response.headers["Content-Disposition"] = f"attachment; filename*=UTF-8''{encoded_filename}"
        response.headers["Content-Encoding"] = "identity"
        response.headers["Content-Type"] = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"

        logger.info(f'下载投标导入模板成功，文件名：{filename}')
        return response
    except ServiceException as e:
        logger.error(f'下载模板失败：{e.message}')
        return ResponseUtil.error(msg=e.message.encode('utf-8').decode('latin-1'))
    except Exception as e:
        error_msg = f'下载失败：{str(e)}'
        logger.error(error_msg, exc_info=True)
        return ResponseUtil.error(msg=error_msg.encode('utf-8').decode('latin-1'))

@tender_controller.post(
    '/import',
    summary='导入投标信息接口',
    description='用于批量导入投标信息',
    response_model=TenderImportResponseModel,
    dependencies=[UserInterfaceAuthDependency('tender:tender:import')],
)
@Log(title='投标管理', business_type=BusinessType.IMPORT)
async def import_tender(
        request: Request,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
        file: UploadFile = File(..., description='Excel导入文件')
) -> Response:
    """批量导入投标信息"""
    try:
        import_result = await TenderService.import_tender_services(query_db, file)
        logger.info(f'用户{current_user.user.user_name}导入投标信息成功，成功{import_result.success_count}条，失败{import_result.fail_count}条')
        return ResponseUtil.success(data=import_result.model_dump())
    except ServiceException as e:
        logger.error(f'导入投标信息失败：{e.message}')
        return ResponseUtil.error(msg=e.message)
    except Exception as e:
        logger.error(f'导入投标信息失败：{str(e)}', exc_info=True)
        return ResponseUtil.error(msg=f'导入失败：{str(e)}')



@tender_controller.post(
    '/attachment/upload',
    summary='上传投标附件接口',
    description='用于上传投标附件（支持单文件上传，仅上传文件，不关联数据库）',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('tender:attachment:upload')],
)
@Log(title='投标附件', business_type=BusinessType.INSERT)
async def upload_tender_attachment(
        request: Request,
        file: Annotated[UploadFile, File(..., description='附件文件')],
) -> Response:
    """上传投标附件（仅上传文件，文件关联由前端在新增投标接口中处理）"""
    try:
        # 调用Service层上传逻辑
        upload_result = await TenderService.upload_tender_attachment_services(file)

        # 正确从result字段获取文件信息
        file_data = upload_result.result if upload_result.result else {}

        # 构造前端需要的回显数据（驼峰命名）
        response_data = {
            "fileName": file_data.get("file_name", ""),
            "filePath": file_data.get("file_path", ""),
            "fileSize": file_data.get("file_size", 0),
            "fileExt": file_data.get("file_ext", ""),
            "fileMime": file_data.get("file_mime", "")
        }

        logger.info(f'投标附件上传成功，文件名：{file_data.get("file_name", "")}')
        return ResponseUtil.success(msg="上传成功", data=response_data)

    # 针对性捕获ServiceException（业务异常）
    except ServiceException as e:
        logger.error(f'投标附件上传失败：{e.message}')
        return ResponseUtil.error(msg=e.message)

    # 捕获其他未知异常
    except Exception as e:
        error_msg = f'附件上传失败：{str(e)}'
        logger.error(error_msg, exc_info=True)
        return ResponseUtil.error(msg=error_msg)



@tender_controller.get(
    '/attachment/download/{attachment_id}',
    summary='下载投标附件接口',
    description='用于下载投标附件',
    dependencies=[UserInterfaceAuthDependency('tender:attachment:download')],
)
async def download_tender_attachment(
        request: Request,
        attachment_id: Annotated[int, Path(description='附件ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    """下载投标附件"""
    try:
        # 查询附件信息
        query = select(OaProjectTenderAttachment).where(
            OaProjectTenderAttachment.id == attachment_id,
            OaProjectTenderAttachment.delete_time == 0
        )
        attachment = (await query_db.execute(query)).scalars().first()

        if not attachment:
            logger.warning(f'附件不存在或已删除，ID：{attachment_id}')
            return ResponseUtil.error(msg='附件不存在或已删除')

        # 依次在 uploads 根目录、uploads/tender_attachments 业务目录下查找文件
        candidate_paths = [
            os.path.join(get_uploads_dir(), attachment.file_path),
            os.path.join(get_tender_upload_dir(), attachment.file_path),
        ]
        absolute_path = next((path for path in candidate_paths if os.path.exists(path)), None)
        if not absolute_path:
            logger.error(f'附件文件不存在，已查找路径：{candidate_paths}')
            return ResponseUtil.error(msg='附件文件已被删除')

        # 处理中文文件名编码
        encoded_filename = urllib.parse.quote(attachment.file_name)

        # 返回文件响应
        response = FileResponse(
            path=absolute_path,
            media_type=attachment.file_mime or 'application/octet-stream',
            filename=attachment.file_name
        )
        response.headers["Content-Disposition"] = f"attachment; filename*=UTF-8''{encoded_filename}"

        logger.info(f'下载附件成功，ID：{attachment_id}，文件名：{attachment.file_name}')
        return response
    except Exception as e:
        logger.error(f'下载附件失败：{str(e)}', exc_info=True)
        return ResponseUtil.error(msg=f'下载失败：{str(e)}')