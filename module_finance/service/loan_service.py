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
from utils.timeformat import int_time, format_date, format_month


LOAN_TYPES_MAP = {1: '日常备用金', 2: '项目预支款'}
BALANCE_STATUS_MAP = {0: '待冲账', 1: '部分冲账', 2: '已冲账'}
PAY_STATUS_MAP = {0: '待打款', 1: '已打款'}
BACK_STATUS_MAP = {0: '待还款', 1: '已还款'}
CHECK_STATUS_MAP = {0: '待审核', 1: '审核中', 2: '审核通过', 3: '审核不通过', 4: '撤销审核'}
FLOW_RECORD_STATUS_MAP = {0: '提交', 1: '审核通过', 2: '审核通过', 3: '审核拒绝', 4: '撤销'}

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
            result = await cls.update_service(query_db, model)
            if result.is_success:
                result.result = {'id': model.id}
            return result

        try:
            model.create_time = int(datetime.now().timestamp())
            model.loan_time = int_time(model.loan_time)
            model.plan_time = int_time(model.plan_time)
            db_model = await LoanDao.add(query_db, model)
            loan_id = db_model.id  # commit 前取值，避免 expire_on_commit 后在异步上下文中触发惰性加载
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功', result={'id': loan_id})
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
    async def _get_offset_records(cls, query_db: AsyncSession, loan_id: int) -> list[dict[str, Any]]:
        """获取借支的冲抵记录"""
        rows = await LoanDao.get_offset_records(query_db, loan_id)
        records = []
        for row in rows:
            row = dict(row)
            records.append({
                'cost': f"{row['cost'] or 0:.2f}",
                'balance_cost': f"{row['balance_cost'] or 0:.2f}",
                'pay_amount': f"{row['pay_amount'] or 0:.2f}",
                'code': row['code'],
                'expense_time': format_date(row['expense_time']),
                'income_month': format_month(row['income_month']),
            })
        return records

    @classmethod
    async def _build_approval(cls, query_db: AsyncSession, info: dict[str, Any],
                              check_records: list[dict[str, Any]] | None) -> dict[str, Any]:
        """构建详情页/审批单导出所需的审批数据"""
        check_status = info.get('check_status')
        check_uids = [u for u in str(info.get('check_uids') or '').split(',') if u]
        copy_uids = [u for u in str(info.get('check_copy_uids') or '').split(',') if u]

        records = []
        for record in check_records or []:
            records.append({
                'time': (record.get('check_time') or '')[:16],
                'user_name': record.get('check_user') or '',
                'action': FLOW_RECORD_STATUS_MAP.get(record.get('check_status'), ''),
                'opinion': record.get('content') or '',
                'step_id': record.get('step_id'),
                'check_status': record.get('check_status'),
            })
        # 审批记录按时间正序展示
        records.reverse()

        steps = await LoanDao.get_flow_steps(query_db, info.get('id'), info.get('check_flow_id'))
        user_ids = {int(u) for u in check_uids + copy_uids if u.isdigit()}
        for step in steps:
            user_ids.update(int(u) for u in str(step.check_uids or '').split(',') if u.isdigit())
        name_map = await LoanDao.get_user_nick_names(query_db, user_ids)

        flow_nodes = [{'user_name': info.get('admin_name') or '-', 'action': '创建'}]
        for step in steps:
            step_records = [r for r in records if r['step_id'] == step.id]
            approved = [r for r in step_records if r['check_status'] in (1, 2)]
            rejected = [r for r in step_records if r['check_status'] == 3]
            if approved:
                action = '通过'
                names = '、'.join(r['user_name'] for r in approved)
            elif rejected:
                action = '拒绝'
                names = '、'.join(r['user_name'] for r in rejected)
            else:
                if check_status == 2:
                    action = '通过'
                elif check_status == 3:
                    action = '拒绝'
                elif check_status == 4:
                    action = '撤销'
                else:
                    action = '待审批'
                names = '、'.join(
                    name_map.get(int(u), '') for u in str(step.check_uids or '').split(',') if u.isdigit()
                )
            flow_nodes.append({'user_name': names or step.flow_name, 'action': action})

        current_approver = '-'
        if check_status in (0, 1) and check_uids:
            current_approver = '、'.join(name_map.get(int(u), '') for u in check_uids if u.isdigit()) or '-'
        copy_user = '、'.join(name_map.get(int(u), '') for u in copy_uids if u.isdigit()) or '-'

        display_records = [
            {key: record[key] for key in ('time', 'user_name', 'action', 'opinion')}
            for record in records
        ]
        # 审批单不展示申请人提交记录
        print_records = [
            {key: record[key] for key in ('time', 'user_name', 'action', 'opinion')}
            for record in records if record['check_status'] != 0
        ]
        return {
            'status_text': CHECK_STATUS_MAP.get(check_status, ''),
            'current_approver': current_approver,
            'copy_user': copy_user,
            'flow_nodes': flow_nodes,
            'records': display_records,
            'print_records': print_records,
        }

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
            detail['types_text'] = LOAN_TYPES_MAP.get(info['types'], info['types'])
            detail['company_name'] = await LoanDao.get_enterprise_title(query_db, info['subject_id'])
            detail['offset_records'] = await cls._get_offset_records(query_db, info['id'])
            detail['approval'] = await cls._build_approval(query_db, info, check_records)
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
