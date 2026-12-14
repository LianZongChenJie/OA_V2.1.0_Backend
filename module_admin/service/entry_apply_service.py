from datetime import datetime
from typing import Any

from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.sql import ColumnElement

from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_admin.dao.entry_apply_dao import EntryApplyDao
from module_admin.entity.vo.entry_apply_vo import EntryApplyBaseModel, EntryApplyPageQueryModel
from module_personnel.dao.flow_record_dao import FlowRecordDao
from utils.cache_util import CacheUtil
from utils.camel_converter import ModelConverter
from utils.log_util import logger
from utils.timeformat import int_time

SEX_MAP = {1: '男', 2: '女'}
POLITICAL_MAP = {0: '无', 1: '中共党员', 2: '共青团员', 3: '群众', 4: '民主党派'}
MARITAL_STATUS_MAP = {1: '未婚', 2: '已婚'}
RESIDENT_TYPE_MAP = {1: '农业户口', 2: '城镇户口'}
CHECK_STATUS_MAP = {0: '待审核', 1: '审核中', 2: '审核通过', 3: '审核不通过', 4: '撤销审核'}

TIME_FIELDS = ('entryTime', 'checkTime', 'createTime', 'updateTime', 'deleteTime')


class EntryApplyService:
    """
    入职申请模块服务层
    """

    @classmethod
    def _parse_entry_time(cls, value: int | str | None) -> int:
        """入职时间统一转为秒级时间戳"""
        if value is None or value == '':
            return 0
        if isinstance(value, (int, float)):
            timestamp = int(value)
            return timestamp // 1000 if timestamp > 9999999999 else timestamp
        return int_time(value)

    @classmethod
    def _format_row(cls, row: Any) -> dict[str, Any]:
        """将查询行转换为基础数据（驼峰命名 + 展示名称）"""
        row = dict(row)
        row.update(row['OaEntryApply'].to_dict())
        row.pop('OaEntryApply')

        for key in ('check_name', 'check_copy_name'):
            if row.get(key):
                row[key] = row[key].strip(',').replace(',,', ',')

        row['sex_name'] = SEX_MAP.get(row.get('sex'), '')
        row['political_name'] = POLITICAL_MAP.get(row.get('political'), '')
        row['marital_status_name'] = MARITAL_STATUS_MAP.get(row.get('marital_status'), '')
        row['resident_type_name'] = RESIDENT_TYPE_MAP.get(row.get('resident_type'), '')
        row['check_status_name'] = CHECK_STATUS_MAP.get(row.get('check_status'), '')

        result = ModelConverter.convert_to_camel_case(row)
        for field in TIME_FIELDS:
            if field in result and not result[field]:
                result[field] = None
        for field in ('adminName', 'pidName', 'deptName', 'positionTitle', 'positionRankName', 'staffingName'):
            if result.get(field) is None:
                result[field] = ''
        return result

    @classmethod
    async def get_page_list_service(
        cls,
        query_db: AsyncSession,
        query_object: EntryApplyPageQueryModel,
        data_scope_sql: ColumnElement | None,
        user_id: int,
        is_page: bool = False,
    ) -> PageModel | list[dict[str, Any]]:
        """获取入职申请分页列表"""
        query_list = await EntryApplyDao.get_page_list(query_db, query_object, data_scope_sql, user_id, is_page)
        if is_page:
            query_list.rows = [cls._format_row(row) for row in query_list.rows]
            return query_list
        return [cls._format_row(row) for row in query_list] if query_list else []

    @classmethod
    async def add_service(cls, query_db: AsyncSession, model: EntryApplyBaseModel, user_id: int = 0) -> CrudResponseModel:
        """新增入职申请"""
        if model.id:
            return await cls.update_service(query_db, model, user_id)

        if not model.name:
            raise ServiceException(message='员工姓名不能为空')
        if not model.mobile:
            raise ServiceException(message='手机号码不能为空')
        if not model.entry_did:
            raise ServiceException(message='入职部门不能为空')
        if not model.position_id:
            raise ServiceException(message='岗位/职称不能为空')
        if not model.entry_time:
            raise ServiceException(message='入职时间不能为空')

        try:
            model.entry_time = cls._parse_entry_time(model.entry_time)
            if not model.entry_time:
                raise ServiceException(message='入职时间格式不正确，应为 YYYY-MM-DD 或 YYYY-MM-DD HH:mm:ss')
            model.check_status = 0
            model.create_time = int(datetime.now().timestamp())
            apply_info = await EntryApplyDao.add(query_db, model)
            apply_id = apply_info.id
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功', result=apply_id)
        except ServiceException:
            await query_db.rollback()
            raise
        except Exception as e:
            await query_db.rollback()
            logger.error(f'新增入职申请失败：{e!s}')
            raise ServiceException(message='新增失败') from e

    @classmethod
    async def update_service(
        cls, query_db: AsyncSession, model: EntryApplyBaseModel, user_id: int = 0
    ) -> CrudResponseModel:
        """更新入职申请"""
        apply_info = await EntryApplyDao.get_info_by_id(query_db, model.id)
        if not apply_info:
            raise ServiceException(message='未找到入职申请')
        if user_id and CacheUtil.should_filter_by_owner(user_id) and apply_info.admin_id != user_id:
            raise ServiceException(message='只能编辑自己创建的入职申请')
        if apply_info.check_status not in (0, 3, 4):
            return CrudResponseModel(is_success=False, message='原单据已提交审核，无法编辑')

        try:
            if model.entry_time:
                model.entry_time = cls._parse_entry_time(model.entry_time)
                if not model.entry_time:
                    raise ServiceException(message='入职时间格式不正确，应为 YYYY-MM-DD 或 YYYY-MM-DD HH:mm:ss')
            await EntryApplyDao.update(query_db, model)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='编辑成功')
        except ServiceException:
            await query_db.rollback()
            raise
        except Exception as e:
            await query_db.rollback()
            logger.error(f'编辑入职申请失败：{e!s}')
            raise ServiceException(message='编辑失败') from e

    @classmethod
    async def get_info_service(cls, query_db: AsyncSession, id: int) -> dict[str, Any]:
        """获取入职申请详情（含审批记录）"""
        try:
            info = await EntryApplyDao.get_info_dict(query_db, id)
            if not info:
                raise ServiceException(message='未找到入职申请')
            detail = cls._format_row(info)
            records = await FlowRecordDao.get_records_dict(query_db, id, detail.get('checkFlowId') or 0)
            detail['records'] = ModelConverter.convert_to_camel_case(records or [])
            return detail
        except ServiceException:
            raise
        except Exception as e:
            await query_db.rollback()
            raise ServiceException(message='查询失败') from e

    @classmethod
    async def del_by_id(cls, db: AsyncSession, id: int, user_id: int = 0) -> CrudResponseModel:
        """删除入职申请"""
        apply_info = await EntryApplyDao.get_info_by_id(db, id)
        if not apply_info:
            raise ServiceException(message='未找到入职申请')
        if user_id and CacheUtil.should_filter_by_owner(user_id) and apply_info.admin_id != user_id:
            raise ServiceException(message='只能删除自己创建的入职申请')
        if apply_info.check_status not in (0, 3, 4):
            msg = '已审核通过的单据无法删除' if apply_info.check_status == 2 else '审核中的单据请先撤销申请再删除'
            return CrudResponseModel(is_success=False, message=msg)
        await EntryApplyDao.del_by_id(db, id)
        return CrudResponseModel(is_success=True, message='删除成功')
