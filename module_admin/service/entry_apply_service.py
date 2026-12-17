from datetime import datetime
from typing import Any

from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.sql import ColumnElement

from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_admin.dao.entry_apply_dao import EntryApplyDao
from module_admin.dao.resume_dao import ResumeDao
from module_admin.dao.user_dao import UserDao
from module_admin.entity.do.user_do import SysUser, SysUserRole
from module_admin.entity.vo.entry_apply_vo import (
    EntryApplyBaseModel,
    EntryApplyConfirmModel,
    EntryApplyPageQueryModel,
)
from module_api.entity.vo.flow_check_vo import SubmitCheckRequest
from module_api.service.flow_check_service import FlowCheckService
from module_personnel.dao.flow_record_dao import FlowRecordDao
from utils.cache_util import CacheUtil
from utils.camel_converter import ModelConverter
from utils.excel_util import ExcelUtil
from utils.log_util import logger
from utils.timeformat import format_timestamp, int_time

SEX_MAP = {1: '男', 2: '女'}
# 入职申请性别（1男,2女）转用户表性别（0男,1女,2未知）
SYS_SEX_MAP = {1: '0', 2: '1'}
POLITICAL_MAP = {0: '无', 1: '中共党员', 2: '共青团员', 3: '群众', 4: '民主党派'}
MARITAL_STATUS_MAP = {1: '未婚', 2: '已婚'}
RESIDENT_TYPE_MAP = {1: '农业户口', 2: '城镇户口'}
CHECK_STATUS_MAP = {0: '待审核', 1: '审核中', 2: '审核通过', 3: '审核不通过', 4: '撤销审核'}
CONFIRM_STATUS_MAP = {0: '暂未确认入职', 1: '已确认入职'}

TIME_FIELDS = ('entryTime', 'checkTime', 'createTime', 'updateTime', 'deleteTime')
# 审批类型名称，与 oa_flow_cate.name 保持一致（见 sql/entry_apply_flow.sql）
CHECK_NAME = 'entry_apply'

# 导出字段映射（键为列表接口返回的驼峰字段名）
EXPORT_FIELD_MAPPING = {
    'id': '申请编号',
    'name': '姓名',
    'sexName': '性别',
    'mobile': '手机号码',
    'email': '电子邮箱',
    'idcard': '身份证号码',
    'age': '年龄',
    'nation': '民族',
    'nativePlace': '籍贯',
    'politicalName': '政治面貌',
    'maritalStatusName': '婚姻状况',
    'residentTypeName': '户口性质',
    'residentPlace': '户口所在地',
    'homeAddress': '家庭住址',
    'currentAddress': '现住地址',
    'contact': '紧急联系人',
    'contactMobile': '紧急联系电话',
    'graduateSchool': '毕业院校',
    'speciality': '专业',
    'education': '最高学历',
    'graduateDay': '毕业年份',
    'deptName': '入职部门',
    'positionTitle': '岗位/职称',
    'positionRankName': '职级',
    'staffingName': '编制',
    'entryTime': '入职时间',
    'checkStatusName': '审核状态',
    'confirmStatusName': '确认入职状态',
    'checkName': '当前审批人',
    'adminName': '创建人',
    'createTime': '创建时间',
}
# 导出时需要格式化的时间字段及格式
EXPORT_TIME_FORMAT = {'entryTime': '%Y-%m-%d', 'createTime': '%Y-%m-%d %H:%M:%S'}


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
        row['confirm_status_name'] = CONFIRM_STATUS_MAP.get(row.get('confirm_status'), '')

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
    def _format_export_time(cls, value: Any, format_str: str) -> str | None:
        """导出时间格式化：列表数据的时间字段可能已是时间字符串，统一转为指定格式"""
        if not value:
            return None
        if isinstance(value, str):
            # 纯数字字符串按时间戳处理，其余已格式化字符串按目标格式截取
            if value.isdigit():
                return format_timestamp(int(value), format_str)
            return value[:10] if format_str == '%Y-%m-%d' else value
        return format_timestamp(value, format_str)

    @classmethod
    async def export_entry_apply_list_services(
        cls,
        query_db: AsyncSession,
        query_object: EntryApplyPageQueryModel,
        data_scope_sql: ColumnElement | None,
        user_id: int,
    ) -> bytes:
        """按当前查询条件导出入职申请列表，返回excel二进制数据"""
        entry_list = await cls.get_page_list_service(query_db, query_object, data_scope_sql, user_id, False)
        export_data = []
        for item in entry_list:
            row = {}
            for field in EXPORT_FIELD_MAPPING:
                value = item.get(field)
                if field in EXPORT_TIME_FORMAT:
                    value = cls._format_export_time(value, EXPORT_TIME_FORMAT[field])
                row[field] = '' if value is None else value
            export_data.append(row)
        return ExcelUtil.export_list2excel(export_data, EXPORT_FIELD_MAPPING)

    @classmethod
    async def add_service(cls, query_db: AsyncSession, model: EntryApplyBaseModel, user_id: int = 0) -> CrudResponseModel:
        """新增入职申请，传入 flow_id 时保存成功即直接提交审批"""
        if model.id:
            return await cls.update_service(query_db, model, user_id)

        if not model.name:
            raise ServiceException(message='姓名不能为空')
        if not model.sex:
            raise ServiceException(message='性别不能为空')
        if not model.mobile:
            raise ServiceException(message='手机号不能为空')
        if not model.idcard:
            raise ServiceException(message='身份证号不能为空')
        if not model.native_place:
            raise ServiceException(message='所在城市不能为空')
        if not model.age:
            raise ServiceException(message='年龄不能为空')
        if not model.education:
            raise ServiceException(message='最高学历不能为空')
        if not model.graduate_school:
            raise ServiceException(message='毕业院校不能为空')
        if not model.graduate_day:
            raise ServiceException(message='毕业年份不能为空')

        try:
            if model.entry_time:
                model.entry_time = cls._parse_entry_time(model.entry_time)
                if not model.entry_time:
                    raise ServiceException(message='入职时间格式不正确，应为 YYYY-MM-DD 或 YYYY-MM-DD HH:mm:ss')
            model.check_status = 0
            model.create_time = int(datetime.now().timestamp())
            apply_info = await EntryApplyDao.add(query_db, model)
            apply_id = apply_info.id
            submit_msg = await cls._submit_flow(query_db, apply_id, model, user_id)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message=submit_msg or '新增成功', result=apply_id)
        except ServiceException:
            await query_db.rollback()
            raise
        except Exception as e:
            await query_db.rollback()
            logger.error(f'新增入职申请失败：{e!s}')
            raise ServiceException(message='新增失败') from e

    @classmethod
    async def confirm_entry_service(cls, query_db: AsyncSession, model: EntryApplyConfirmModel) -> CrudResponseModel:
        """确认入职：按入职申请信息创建员工账号，并将申请标记为已确认入职"""
        apply_info = await EntryApplyDao.get_info_by_id(query_db, model.entry_apply_id)
        if not apply_info or apply_info.delete_time:
            raise ServiceException(message='未找到入职申请')
        if apply_info.check_status != 2:
            raise ServiceException(
                message=f'当前审核状态为{CHECK_STATUS_MAP.get(apply_info.check_status, "未知")}，只有审核通过的入职申请才能确认入职'
            )
        if apply_info.confirm_status == 1:
            raise ServiceException(message='该入职申请已确认入职')
        existing_user = await UserDao.get_user_by_name(query_db, model.user_name)
        if existing_user:
            raise ServiceException(message=f'登录账号已存在：{model.user_name}')

        try:
            entry_time = apply_info.entry_time or 0
            if model.entry_time:
                entry_time = cls._parse_entry_time(model.entry_time)
                if not entry_time:
                    raise ServiceException(message='入职时间格式不正确，应为 YYYY-MM-DD 或 YYYY-MM-DD HH:mm:ss')

            user_info = SysUser(
                dept_id=model.dept_id,
                did=model.post_id,
                pid=model.dept_id,
                position_id=model.position_id,
                position_name=0,
                position_rank=apply_info.position_rank or 0,
                user_name=model.user_name,
                nick_name=model.nick_name or apply_info.name,
                user_type=model.user_type or '01',
                is_staff=model.is_staff or 1,
                email=model.email or apply_info.email or '',
                phonenumber=apply_info.mobile or '',
                idcard=apply_info.idcard or '',
                sex=SYS_SEX_MAP.get(apply_info.sex, '2'),
                password=model.password,
                status='0',
                del_flag='0',
                admin_status=1,
                birthday=apply_info.birthday or '',
                age=apply_info.age,
                nation=apply_info.nation or '',
                native_place=apply_info.native_place or '',
                political=apply_info.political,
                marital_status=apply_info.marital_status,
                resident_type=apply_info.resident_type,
                resident_place=apply_info.resident_place or '',
                home_address=apply_info.home_address or '',
                current_address=apply_info.current_address or '',
                contact=apply_info.contact or '',
                contact_mobile=apply_info.contact_mobile or '',
                work_date=apply_info.work_date or '',
                graduate_school=apply_info.graduate_school or '',
                graduate_day=apply_info.graduate_day or '',
                education=apply_info.education or '',
                speciality=apply_info.speciality or '',
                avatar=apply_info.thumb or '',
                user_desc=apply_info.personal_desc or '',
                entry_time=entry_time,
                create_time=datetime.now(),
                update_time=datetime.now(),
            )
            query_db.add(user_info)
            await query_db.flush()
            user_id = user_info.user_id

            for role_id in model.role_ids:
                query_db.add(SysUserRole(user_id=user_id, role_id=role_id))

            # 来源简历存在时同步简历状态为已入职并关联用户
            if apply_info.resume_id:
                await ResumeDao.update_resume_user_id_dao(query_db, apply_info.resume_id, user_id)

            count = await EntryApplyDao.confirm_entry_by_id(
                query_db, model.entry_apply_id, user_id, model.dept_id, model.post_id, entry_time
            )
            if not count:
                raise ServiceException(message='入职申请确认状态回写失败')

            await query_db.commit()
            return CrudResponseModel(is_success=True, message='入职办理成功', result={'user_id': user_id})
        except ServiceException:
            await query_db.rollback()
            raise
        except Exception as e:
            await query_db.rollback()
            logger.error(f'入职办理失败：{e!s}')
            raise ServiceException(message=f'入职办理失败：{e!s}') from e

    @classmethod
    async def update_service(
        cls, query_db: AsyncSession, model: EntryApplyBaseModel, user_id: int = 0
    ) -> CrudResponseModel:

        if not model.id:
            raise ServiceException(message='id不能为空')
        if not model.name:
            raise ServiceException(message='姓名不能为空')
        if not model.sex:
            raise ServiceException(message='性别不能为空')
        if not model.mobile:
            raise ServiceException(message='手机号不能为空')
        if not model.idcard:
            raise ServiceException(message='身份证号不能为空')
        if not model.native_place:
            raise ServiceException(message='所在城市不能为空')
        if not model.age:
            raise ServiceException(message='年龄不能为空')
        if not model.education:
            raise ServiceException(message='最高学历不能为空')
        if not model.graduate_school:
            raise ServiceException(message='毕业院校不能为空')
        if not model.graduate_day:
            raise ServiceException(message='毕业年份不能为空')

        """更新入职申请，传入 flow_id 时保存成功即直接提交审批"""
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
            submit_msg = await cls._submit_flow(query_db, model.id, model, user_id)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message=submit_msg or '编辑成功')
        except ServiceException:
            await query_db.rollback()
            raise
        except Exception as e:
            await query_db.rollback()
            logger.error(f'编辑入职申请失败：{e!s}')
            raise ServiceException(message='编辑失败') from e

    @classmethod
    async def _submit_flow(
        cls, query_db: AsyncSession, apply_id: int, model: EntryApplyBaseModel, user_id: int
    ) -> str:
        """保存后直接提交审批（与 /api/flow/submitCheck 同一套逻辑），未传 flow_id 时仅保存草稿"""
        if not model.flow_id:
            return ''
        if not user_id:
            raise ServiceException(message='当前用户信息异常，请重新登录')
        result = await FlowCheckService.submit_check(
            query_db,
            SubmitCheckRequest(
                action_id=apply_id,
                flow_id=model.flow_id,
                check_name=CHECK_NAME,
                check_uids=model.check_uids or None,
                check_copy_uids=model.check_copy_uids or '',
            ),
            user_id,
        )
        if not result.get('success'):
            raise ServiceException(message=result.get('msg') or '提交审批失败')
        return '提交审批成功'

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
