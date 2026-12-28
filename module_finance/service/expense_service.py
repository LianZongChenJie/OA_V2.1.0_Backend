from sqlalchemy.ext.asyncio import AsyncSession
from typing import Any

from exceptions.exception import ServiceException
from module_finance.dao.expense_dao import ExpenseDao
from module_finance.dao.expense_interfix_dao import ExpenseInterfixDao
from module_finance.dao.loan_dao import LoanDao
from module_finance.service.approval_service import ApprovalService
from module_personnel.dao.file_dao import FileDAO
from module_personnel.dao.flow_record_dao import FlowRecordDao
from sqlalchemy.sql import ColumnElement
from module_finance.entity.vo.expense_vo import OaExpenseBaseModel, \
    OaExpenseDetailModel, OaExpensePageQueryModel, \
    OaExpenseAttachmentAddModel, OaExpenseAttachmentDeleteModel
from common.vo import PageModel, CrudResponseModel
from datetime import datetime
from utils.camel_converter import ResponseConverter, ModelConverter
from utils.excel_util import ExcelUtil
from utils.timeformat import int_time, int_month, format_month
from decimal import Decimal


EXPENSE_PAY_STATUS_MAP = {0: '待打款', 1: '已打款'}
EXPENSE_CHECK_STATUS_MAP = {0: '待审核', 1: '审核中', 2: '审核通过', 3: '审核不通过', 4: '撤销审核'}

# 导出字段映射：数据字段 -> Excel 表头
EXPENSE_EXPORT_FIELD_MAP = {
    'code': '报销编码',
    'adminName': '报销人',
    'deptName': '报销部门',
    'cost': '报销总金额(元)',
    'balanceCost': '冲账金额(元)',
    'payAmount': '需打款金额(元)',
    'incomeMonth': '入账月份',
    'expenseTime': '原始单据日期',
    'payStatus': '打款状态',
    'checkStatus': '审核状态',
    'checkName': '当前审批人',
    'createTime': '创建时间',
    'remark': '备注',
}


class OaExpenseService:
    time_fields = ['create_time', 'update_time', 'income_month', 'expense_time', 'pay_time']

    @classmethod
    def _format_row(cls, row) -> dict[str, Any]:
        """将查询行转换为基础数据（驼峰命名）"""
        row = dict(row)
        row.update(row['OaExpense'].to_dict())
        row.pop('OaExpense')
        row['income_month'] = format_month(row['income_month'])
        if row.get('check_name') is not None:
            row['check_name'] = row['check_name'].strip(',')
            row['check_name'] = row['check_name'].replace(',,', ',')
        return ModelConverter.convert_to_camel_case(row)

    @classmethod
    async def get_page_list_service(cls, query_db: AsyncSession, query_object: OaExpensePageQueryModel,
                                    data_scope_sql: ColumnElement, user_id: int ,is_page: bool = False) -> PageModel[
                                                                                                 OaExpenseBaseModel] | \
                                                                                             list[dict[str, Any]]:
        query_list = await ExpenseDao.get_page_list(query_db, query_object, data_scope_sql, user_id, is_page)
        if is_page:
            query_list.rows = [cls._format_row(row) for row in query_list.rows]
            result_list = query_list
        else:
            result_list = []
            if query_list:
                result_list = [{**row} for row in query_list]
        return result_list

    @classmethod
    async def get_summary_service(cls, query_db: AsyncSession, query_object: OaExpensePageQueryModel,
                                  data_scope_sql: ColumnElement, user_id: int) -> dict[str, Any]:
        """按查询条件汇总报销数据：记录数、报销总额、已冲抵金额、需打款金额"""
        summary = await ExpenseDao.get_summary(query_db, query_object, data_scope_sql, user_id)
        return {
            'recordCount': int(summary.get('record_count') or 0),
            'totalCost': float(summary.get('total_cost') or 0),
            'totalBalanceCost': float(summary.get('total_balance_cost') or 0),
            'totalPayAmount': float(summary.get('total_pay_amount') or 0),
        }

    @classmethod
    async def export_list_service(cls, query_db: AsyncSession, query_object: OaExpensePageQueryModel,
                                  data_scope_sql: ColumnElement, user_id: int) -> bytes:
        """按查询条件导出报销数据"""
        query_list = await ExpenseDao.get_all_list(query_db, query_object, data_scope_sql, user_id)
        row_list = []
        for row in query_list:
            row = cls._format_row(row)
            row['payStatus'] = EXPENSE_PAY_STATUS_MAP.get(row.get('payStatus'), row.get('payStatus'))
            row['checkStatus'] = EXPENSE_CHECK_STATUS_MAP.get(row.get('checkStatus'), row.get('checkStatus'))
            row_list.append({field: row.get(field) for field in EXPENSE_EXPORT_FIELD_MAP})
        return ExcelUtil.export_list2excel(row_list, EXPENSE_EXPORT_FIELD_MAP)

    @classmethod
    async def add_service(cls, query_db: AsyncSession, model_detail: OaExpenseDetailModel) -> CrudResponseModel:
        try:
            interfix = model_detail.interfix
            model = model_detail
            delattr(model_detail, 'interfix')
            delattr(model_detail, 'flow_records')
            model.create_time = int(datetime.now().timestamp())
            model.income_month = int_month(model.income_month)
            model.expense_time = int_time(model.expense_time)
            if model.loan_id:
                loan = await LoanDao.get_info_by_id(query_db, model.loan_id)
                if loan['OaLoan'].back_status != 0:
                    return CrudResponseModel(is_success=False, message='该借支已还款，不能继续冲抵')
                model.balance_cost = loan['OaLoan'].cost
                if model.cost < 0:
                    model.cost = Decimal(0)
                    model.expense_time = int_time(model.expense_time)
            else:
                model.loan_id = 0
            if model.project_id is None or model.project_id == '':
                model.project_id = 0

            model = await ExpenseDao.add(query_db, model)
            expense_id = model.id  # commit 前取值，避免 expire_on_commit 后在异步上下文中触发惰性加载
            for item in interfix:
                item.create_time = int(datetime.now().timestamp())
                item.admin_id = model.admin_id
                item.exid = expense_id
            await ExpenseInterfixDao.add(query_db, interfix)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功', result={'id': expense_id})
        except Exception as e:
            await query_db.rollback()
            raise ServiceException(message=f"新增失败")

    @classmethod
    async def update_service(cls, query_db: AsyncSession, model_detail: OaExpenseDetailModel) -> CrudResponseModel:
        try:
            expense = await ExpenseDao.get_info_by_id(query_db, model_detail.id)
            if expense['OaExpense'].check_status != 0 and expense['OaExpense'].check_status != 4:
                return CrudResponseModel(is_success=False, message='请先撤销申请再编辑')
            interfix  = model_detail.interfix
            delattr(model_detail, 'interfix')
            delattr(model_detail, 'flow_records')
            model = model_detail
            model.update_time = int(datetime.now().timestamp())
            model.income_month = int_time(model.income_month)
            model.expense_time = int_time(model.expense_time)
            if model.loan_id:
                loan = await LoanDao.get_info_by_id(query_db, model.loan_id)
                if loan['OaLoan'].back_status != 0:
                    return CrudResponseModel(is_success=False, message='该借支已还款，不能继续冲抵')
                model.balance_cost = loan['OaLoan'].cost
                if model.cost < 0:
                    model.cost = Decimal(0)
                    model.expense_time = int_time(model.expense_time)
            else:
                model.loan_id = 0
            if model_detail.project_id == '':
                model.project_id = 0
            await ExpenseInterfixDao.delete_by_exid(query_db, model.id)
            await ExpenseDao.update(query_db, model)
            for item in interfix:
                item.create_time = int(datetime.now().timestamp())
                item.admin_id = model.admin_id
                item.exid = model.id
            await ExpenseInterfixDao.add(query_db, interfix)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='编辑成功')
        except Exception as e:
            await query_db.rollback()
            raise ServiceException(message=f"编辑失败")


    @classmethod
    async def get_info_service(cls, query_db: \
            AsyncSession, id: int) -> dict[str, Any]:
        try:
            info = await ExpenseDao.get_info_by_id(query_db, id)
            if not info:
                raise ServiceException(message="未找到该数据")
            records = await FlowRecordDao.get_records_dict(query_db, info['OaExpense'].id, info['OaExpense'].check_flow_id)
            inter = await ExpenseInterfixDao.get_list_by_exid(query_db, info['OaExpense'].id)
            detail = {}
            info = dict(info)
            info.update(info['OaExpense'].to_dict())
            info.pop('OaExpense')
            detail.update(info)
            detail['records'] = ModelConverter.convert_to_camel_case(records)
            detail['approval'] = await ApprovalService.build(query_db, info, records)
            inter_list = []
            for item in inter:
                inter_list.append(ModelConverter.convert_to_camel_case(item.to_dict()))
            detail['interfix'] = inter_list
            if info['file_ids'] != '' and info['file_ids'] is not None:
                file_ids = info['file_ids'].split(',')
            else:
                file_ids = []
            attachments = await FileDAO.get_files(query_db, file_ids)
            file_list = []
            for attachment in attachments:
                file_list.append(ModelConverter.convert_to_camel_case(dict(attachment)))
            detail['attachments'] = file_list
            attachment_list = await ExpenseDao.get_attachment_list(query_db, id)
            detail['attachment_files'] = [
                ModelConverter.convert_to_camel_case(item.to_dict()) for item in attachment_list
            ]
            if not detail:
                raise ServiceException(message="未找到该数据")
            detail = ResponseConverter.convert_to_camel_and_format_time(detail, cls.time_fields)
            return detail
        except Exception as e:
            await query_db.rollback()
            raise e
        pass

    @classmethod
    async def del_by_id(cls, db: AsyncSession, id: int):
        try:
            expense = await ExpenseDao.get_info_by_id(db, id)
            if not expense:
                return CrudResponseModel(is_success=False, message='未找到该数据')
            if expense['OaExpense'].check_status != 0 and expense['OaExpense'].check_status != 4:
                return CrudResponseModel(is_success=False, message='请先撤销申请再删除')
            await ExpenseDao.del_by_id(db, id)
            return CrudResponseModel(is_success=True, message='删除成功')
        except Exception as e:
            await db.rollback()
            raise ServiceException(message=f"删除失败")

# ------------------------------------  报销附件  ------------------------------------
    @classmethod
    async def add_attachment_services(cls, db: AsyncSession,
                                      models: list[OaExpenseAttachmentAddModel]) -> CrudResponseModel:
        """批量新增报销附件"""
        if not models:
            raise ServiceException(message='请选择需要新增的附件')
        for expense_id in {model.expense_id for model in models}:
            expense = await ExpenseDao.get_info_by_id(db, expense_id)
            if not expense:
                raise ServiceException(message=f'关联的报销记录不存在，ID：{expense_id}')
        try:
            attachment_ids = await ExpenseDao.add_attachments(db, models)
            await db.commit()
            return CrudResponseModel(is_success=True, message='新增附件成功', result={'ids': attachment_ids})
        except Exception as e:
            await db.rollback()
            raise ServiceException(message=f'新增附件失败：{str(e)}') from e

    @classmethod
    async def delete_attachment_services(cls, db: AsyncSession,
                                         model: OaExpenseAttachmentDeleteModel) -> CrudResponseModel:
        """删除报销附件（软删除）"""
        ids = [int(i.strip()) for i in model.ids.split(',') if i.strip()]
        if not ids:
            raise ServiceException(message='传入附件 id 为空')
        try:
            await ExpenseDao.delete_attachments(db, ids)
            await db.commit()
            return CrudResponseModel(is_success=True, message='删除附件成功')
        except Exception as e:
            await db.rollback()
            raise ServiceException(message=f'删除附件失败：{str(e)}') from e

    @classmethod
    async def pay_expense(cls, db: AsyncSession, data: OaExpenseBaseModel, userId: int):
        try:
            expense = await ExpenseDao.get_info_by_id(db, data.id)
            if expense['OaExpense'].check_status !=2 and expense['OaExpense'].pay_status !=0:
                return CrudResponseModel(is_success=False, message='当前状态不支持打款操作')
            await ExpenseDao.pay_expense(db, data, userId)
            await db.commit()
            return CrudResponseModel(is_success=True, message='打款成功')
        except Exception as e:
            await db.rollback()
            return CrudResponseModel(is_success=False, message='打款失败')

    @classmethod
    async def set_check_uid(cls, query_db: AsyncSession, query_object: OaExpenseBaseModel, userId: int):
        db_model = await ExpenseDao.get_info_by_id(query_db, query_object.id)
        if userId not in db_model.check_history_uids.split(','):
            query_object.check_history_uids = ','.join([str(userId), db_model.check_history_uids])
        query_object.check_last_uid = str(userId)

    @classmethod
    async def get_count(cls, query_db: AsyncSession, user_id: int):
        """
        获取首页我的报销开票等数据统计信息
        """
        return await ExpenseDao.get_count(query_db, user_id)
