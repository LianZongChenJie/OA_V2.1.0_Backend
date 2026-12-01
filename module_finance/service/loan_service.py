from decimal import Decimal

from sqlalchemy.ext.asyncio import AsyncSession
from typing import Any

from exceptions.exception import ServiceException
from module_finance.dao.loan_dao import LoanDao
from module_personnel.dao.file_dao import FileDAO
from module_personnel.dao.flow_record_dao import FlowRecordDao
from sqlalchemy.sql import ColumnElement
from module_finance.entity.vo.loan_vo import OaLoanBaseModel, \
    OaLoanPageQueryModel, OaLoanQueryModel
from common.vo import PageModel, CrudResponseModel
from datetime import datetime
from utils.camel_converter import ModelConverter
from utils.excel_util import ExcelUtil
from utils.timeformat import int_time


LOAN_TYPES_MAP = {1: '日常备用金', 2: '项目预支款'}
BALANCE_STATUS_MAP = {0: '待冲账', 1: '部分冲账', 2: '已冲账'}
PAY_STATUS_MAP = {0: '待打款', 1: '已打款'}
BACK_STATUS_MAP = {0: '待还款', 1: '已还款'}
CHECK_STATUS_MAP = {0: '待审核', 1: '审核中', 2: '审核通过', 3: '审核不通过', 4: '撤销审核'}

# 导出字段映射：数据字段 -> Excel 表头
LOAN_EXPORT_FIELD_MAP = {
    'code': '借支编码',
    'title': '借款主题',
    'adminName': '借支人',
    'deptName': '借支部门',
    'types': '借支类型',
    'cost': '借支金额(元)',
    'balanceCost': '已冲抵金额(元)',
    'balanceStatus': '冲账状态',
    'loanTime': '预期借支日期',
    'planTime': '预计还款日期',
    'payStatus': '打款状态',
    'backStatus': '还款状态',
    'checkStatus': '审核状态',
    'checkName': '当前审批人',
    'createTime': '创建时间',
}


class OaLoanService:
    @classmethod
    def _format_row(cls, row) -> dict[str, Any]:
        """将查询行转换为基础数据（驼峰命名）"""
        row = dict(row)
        row.update(row['OaLoan'].to_dict())
        row.pop('OaLoan')
        if row.get('check_name') is not None:
            row['check_name'] = row['check_name'].strip(',')
            row['check_name'] = row['check_name'].replace(',,', ',')
        return ModelConverter.convert_to_camel_case(row)

    @classmethod
    async def get_page_list_service(cls, query_db: AsyncSession, query_object: OaLoanPageQueryModel,
                                    data_scope_sql: ColumnElement, user_id: int, is_page: bool = False) -> PageModel[
                                                                                                 OaLoanBaseModel] | \
                                                                                             list[dict[str, Any]]:
        query_list = await LoanDao.get_page_list(query_db, query_object, data_scope_sql, user_id, is_page)
        if is_page:
            query_list.rows = [cls._format_row(row) for row in query_list.rows]
            result_list =  query_list
        else:
            result_list = []
            if query_list:
                result_list = [{**row} for row in query_list]
        return result_list

    @classmethod
    async def export_list_service(cls, query_db: AsyncSession, query_object: OaLoanQueryModel,
                                  data_scope_sql: ColumnElement, user_id: int) -> bytes:
        """按查询条件导出借支数据"""
        query_list = await LoanDao.get_all_list(query_db, query_object, data_scope_sql, user_id)
        row_list = []
        for row in query_list:
            row = cls._format_row(row)
            row['types'] = LOAN_TYPES_MAP.get(row.get('types'), row.get('types'))
            row['balanceStatus'] = BALANCE_STATUS_MAP.get(row.get('balanceStatus'), row.get('balanceStatus'))
            row['payStatus'] = PAY_STATUS_MAP.get(row.get('payStatus'), row.get('payStatus'))
            row['backStatus'] = BACK_STATUS_MAP.get(row.get('backStatus'), row.get('backStatus'))
            row['checkStatus'] = CHECK_STATUS_MAP.get(row.get('checkStatus'), row.get('checkStatus'))
            row_list.append({field: row.get(field) for field in LOAN_EXPORT_FIELD_MAP})
        return ExcelUtil.export_list2excel(row_list, LOAN_EXPORT_FIELD_MAP)


    @classmethod
    async def get_summary_service(cls, query_db: AsyncSession, query_object: OaLoanQueryModel,
                                  data_scope_sql: ColumnElement, user_id: int) -> dict[str, Any]:
        """按查询条件汇总借支数据：记录数、借支总额、已冲抵金额"""
        summary = await LoanDao.get_summary(query_db, query_object, data_scope_sql, user_id)
        return ModelConverter.convert_to_camel_case(summary)

    @classmethod
    async def add_service(cls, query_db: AsyncSession, model: OaLoanBaseModel) -> CrudResponseModel:
        if model.id:
            return await cls.update_service(query_db, model)

        try:
            model.create_time = int(datetime.now().timestamp())
            model.loan_time = int_time(model.loan_time)
            model.plan_time = int_time(model.plan_time)
            await LoanDao.add(query_db, model)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功')
        except Exception as e:
            await query_db.rollback()
            raise ServiceException(message=f"新增失败")

    @classmethod
    async def update_service(cls, query_db: AsyncSession, model: OaLoanBaseModel) -> CrudResponseModel:
        try:
            loan = await LoanDao.get_info_by_id(query_db, model.id)
            if loan['OaLoan'].check_status !=0 and loan['OaLoan'].check_status !=4:
                return CrudResponseModel(is_success=False, message='原单据已审核，无法编辑')
            model.update_time = int(datetime.now().timestamp())
            model.loan_time = int_time(model.loan_time)
            model.plan_time = int_time(model.plan_time)
            if model.id:
                if model.cost < 0:
                    model.cost = Decimal(0)
            await LoanDao.update(query_db, model)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='编辑成功')
        except Exception as e:
            await query_db.rollback()
            raise ServiceException(message=f"编辑失败")


    @classmethod
    async def get_info_service(cls, query_db: \
            AsyncSession, id: int) -> dict[str, Any]:
        try:
            info = await LoanDao.get_info_by_id(query_db, id)
            if not info:
                raise ServiceException(message="未找到该数据")
            check_records = await FlowRecordDao.get_records_dict(query_db, info['OaLoan'].id, info['OaLoan'].check_flow_id)
            detail = {}
            info = dict(info)
            info.update(info['OaLoan'].to_dict())
            info.pop('OaLoan')
            detail.update(info)
            detail['records'] = check_records
            if info['file_ids'] != '' and info['file_ids'] is not None:
                file_ids = info['file_ids'].split(',')
            else:
                file_ids = []
            attachments = await FileDAO.get_files(query_db, file_ids)
            file_list = []
            for attachment in attachments:
                file_list.append(ModelConverter.convert_to_camel_case(dict(attachment)))
            detail['attachments'] = file_list
            if not detail:
                raise ServiceException(message="未找到该数据")
            return ModelConverter.convert_to_camel_case(detail)
        except Exception as e:
            await query_db.rollback()
            raise e
        pass

    @classmethod
    async def del_by_id(cls, db: AsyncSession, id: int):
        try:
            loan = await LoanDao.get_info_by_id(db, id)
            if loan['OaLoan'].check_status !=0 and loan['OaLoan'].check_status !=4:
                return CrudResponseModel(is_success=False, message='原单据已经审核或者审核中，无法删除')
            await LoanDao.del_by_id(db, id)
            return CrudResponseModel(is_success=True, message='删除成功')
        except Exception as e:
            await db.rollback()
            raise ServiceException(message=f"删除失败")

    @classmethod
    async def pay_loan(cls, db: AsyncSession, data: OaLoanBaseModel, userId: int):
        try:
            loan = await LoanDao.get_info_by_id(db, data.id)
            if loan['OaLoan'].check_status !=2:
                return CrudResponseModel(is_success=False, message='原单据未审核通过')
            await LoanDao.pay_loan(db, data, userId)
            await db.commit()
            return CrudResponseModel(is_success=True, message='打款成功')
        except Exception as e:
            await db.rollback()
            return CrudResponseModel(is_success=False, message='打款失败')

    @classmethod
    async def back_loan(cls, db: AsyncSession, data: OaLoanBaseModel, userId: int):
        try:
            loan = await LoanDao.get_info_by_id(db, data.id)
            if loan['OaLoan'].check_status !=2 or loan['OaLoan'].pay_status !=1 or loan['OaLoan'].back_status !=0:
                return CrudResponseModel(is_success=False, message='原单据未审核通过或未打款或已还款')
            await LoanDao.back_loan(db, data, userId)
            await db.commit()
            return CrudResponseModel(is_success=True, message='还款成功')
        except Exception as e:
            await db.rollback()
            return CrudResponseModel(is_success=False, message='还款失败')

    @classmethod
    async def set_check_uid(cls, query_db: AsyncSession, query_object: OaLoanBaseModel, userId: int):
        db_model = await LoanDao.get_info_by_id(query_db, query_object.id)
        if userId not in db_model.check_history_uids.split(','):
            query_object.check_history_uids = ','.join([str(userId), db_model.check_history_uids])
        query_object.check_last_uid = str(userId)
