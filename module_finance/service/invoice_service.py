from sqlalchemy.ext.asyncio import AsyncSession
from typing import Any

from exceptions.exception import ServiceException
from module_basicdata.dao.public.flow_cate_dao import FlowCateDao
from module_basicdata.dao.public.flow_step_dao import OaFlowStepDao
from module_finance.dao.invoice_dao import InvoiceDao
from module_finance.entity.do.invoice_do import OaInvoiceIncome
from module_finance.service.approval_service import ApprovalService
from module_personnel.dao.file_dao import FileDAO
from module_personnel.dao.flow_record_dao import FlowRecordDao
from sqlalchemy.sql import ColumnElement
from module_finance.entity.vo.invoice_vo import OaInvoiceBaseModel, \
    OaInvoicePageQueryModel, OaInvoiceDetailModel, OaInvoiceIncomeDetailModel, OaInvoiceIncomePageQueryModel
from common.vo import PageModel, CrudResponseModel
from datetime import datetime

from module_personnel.entity.vo.flow_record_vo import OaFlowRecordBaseModel
from utils.camel_converter import ModelConverter
from utils.excel_util import ExcelUtil
from utils.timeformat import int_time, format_timestamp


INVOICE_OPEN_STATUS_MAP = {0: '未开票', 1: '已开票', 2: '已作废'}
INVOICE_ENTER_STATUS_MAP = {0: '未回款', 1: '部分回款', 2: '全部回款'}
INVOICE_CHECK_STATUS_MAP = {0: '待审核', 1: '审核中', 2: '审核通过', 3: '审核不通过', 4: '撤销审核'}

# 导出字段映射：数据字段 -> Excel 表头
INVOICE_EXPORT_FIELD_MAP = {
    'code': '发票号码',
    'adminName': '申请人',
    'deptName': '申请部门',
    'enterName': '发票主体',
    'invoiceTitle': '开票抬头',
    'amount': '发票金额(元)',
    'enterAmount': '已到账金额(元)',
    'openStatus': '开票状态',
    'enterStatus': '回款状态',
    'checkStatus': '审核状态',
    'checkName': '当前审批人',
    'delivery': '快递单号',
    'createTime': '申请时间',
    'remark': '备注',
}

# 发票回款导出字段映射：数据字段 -> Excel 表头
INCOME_EXPORT_FIELD_MAP = {
    'id': '编号',
    'amount': '回款金额(元)',
    'enterTime': '回款时间',
    'invoiceId': '发票Id',
    'invoiceTitle': '发票抬头',
    'adminName': '申请人',
    'deptName': '申请部门',
    'applyTime': '发票申请时间',
    'remarks': '备注信息',
}


class InvoiceService:
    @classmethod
    def _format_row(cls, row) -> dict[str, Any]:
        """将查询行转换为基础数据（驼峰命名）"""
        row = dict(row)
        row.update(row['OaInvoice'].to_dict())
        row.pop('OaInvoice')
        if row.get('check_name') is not None:
            row['check_name'] = row['check_name'].strip(',')
            row['check_name'] = row['check_name'].replace(',,', ',')
        return ModelConverter.convert_to_camel_case(row)

    @classmethod
    async def get_page_list_service(cls, query_db: AsyncSession, query_object: OaInvoicePageQueryModel,
                                    data_scope_sql: ColumnElement, user_id: int, is_page: bool = False) -> PageModel[
                                                                                                 OaInvoiceBaseModel] | \
                                                                                             list[dict[str, Any]]:
        query_list = await InvoiceDao.get_page_list(query_db, query_object, data_scope_sql, user_id, is_page)
        if is_page:
            query_list.rows = [cls._format_row(row) for row in query_list.rows]
            result_list = query_list
        else:
            result_list = []
            if query_list:
                result_list = [{**row} for row in query_list]
        return result_list

    @classmethod
    async def get_summary_service(cls, query_db: AsyncSession, query_object: OaInvoicePageQueryModel,
                                  data_scope_sql: ColumnElement, user_id: int) -> dict[str, Any]:
        """按查询条件汇总开票数据：记录数、发票金额、已到账金额、未到账金额"""
        summary = await InvoiceDao.get_summary(query_db, query_object, data_scope_sql, user_id)
        return {
            'recordCount': int(summary.get('record_count') or 0),
            'totalAmount': float(summary.get('total_amount') or 0),
            'totalEnterAmount': float(summary.get('total_enter_amount') or 0),
            'unarrivedAmount': float(summary.get('unarrived_amount') or 0),
        }

    @classmethod
    async def export_list_service(cls, query_db: AsyncSession, query_object: OaInvoicePageQueryModel,
                                  data_scope_sql: ColumnElement, user_id: int) -> bytes:
        """按查询条件导出开票数据"""
        query_list = await InvoiceDao.get_all_list(query_db, query_object, data_scope_sql, user_id)
        row_list = []
        for row in query_list:
            row = cls._format_row(row)
            row['openStatus'] = INVOICE_OPEN_STATUS_MAP.get(row.get('openStatus'), row.get('openStatus'))
            row['enterStatus'] = INVOICE_ENTER_STATUS_MAP.get(row.get('enterStatus'), row.get('enterStatus'))
            row['checkStatus'] = INVOICE_CHECK_STATUS_MAP.get(row.get('checkStatus'), row.get('checkStatus'))
            row_list.append({field: row.get(field) for field in INVOICE_EXPORT_FIELD_MAP})
        return ExcelUtil.export_list2excel(row_list, INVOICE_EXPORT_FIELD_MAP)

    @classmethod
    async def add_service(cls, query_db: AsyncSession, model: OaInvoiceBaseModel) -> CrudResponseModel:
        try:
            if model.id:
                model.update_time = int(datetime.now().timestamp())
                model.open_time = int_time(model.open_time)
                model.enter_time = int_time(model.enter_time)
                if model.project_id == '':
                    model.project_id = 0
                if model.contract_id == '':
                    model.contract_id = 0
                await InvoiceDao.update(query_db, model)
                return CrudResponseModel(is_success=True, message='编辑成功')
            else:
                model.create_time = int(datetime.now().timestamp())
                model.open_status = 0
                await InvoiceDao.add(query_db, model)
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='新增成功')
        except Exception as e:
            await query_db.rollback()
            return CrudResponseModel(is_success=False, message='操作失败')


    @classmethod
    async def get_info_service(cls, query_db: \
            AsyncSession, id: int) -> dict[str, Any]:
        try:
            info = await InvoiceDao.get_info_by_id(query_db, id)
            if info is None:
                raise ServiceException(message="未找到该数据")
            records = await FlowRecordDao.get_records_dict(query_db, info['OaInvoice'].id, info['OaInvoice'].check_flow_id)
            detail = OaInvoiceDetailModel(info=None, records=None)
            info = dict(info)
            info.update(info['OaInvoice'].to_dict())
            info.pop('OaInvoice')
            records = records
            detail = {}
            detail.update(info)
            detail['records'] = records
            detail['approval'] = await ApprovalService.build(query_db, info, records)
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
            info = await InvoiceDao.get_info_by_id(db, id)
            if not info:
                return CrudResponseModel(is_success=False, message='未找到该数据')
            if info['OaInvoice'].check_status !=0 and info['OaInvoice'].check_status !=4:
                raise CrudResponseModel(is_success=False, message='请先撤销申请再删除')
            await InvoiceDao.del_by_id(db, id)
            return CrudResponseModel(is_success=True, message='删除成功')
        except Exception as e:
            await db.rollback()
            raise e

    @classmethod
    async def payment(cls, db: AsyncSession, data: OaInvoiceBaseModel, userId: int):
        try:
            info = await InvoiceDao.get_info_by_id(db, data.id)
            if info['OaInvoice'].check_status !=0 or info['OaInvoice'].check_flow_id !=0:
                raise CrudResponseModel(is_success=False, message='请先审批通过再打款')
            await InvoiceDao.payment(db, data, userId)
            await db.commit()
            return CrudResponseModel(is_success=True, message='打款成功')
        except Exception as e:
            await db.rollback()
            return CrudResponseModel(is_success=False, message='打款失败')

    @classmethod
    async def add_record(cls, db: AsyncSession, change: OaFlowRecordBaseModel, model: OaInvoiceBaseModel, userId: int):
        try:
            flow_cate = await FlowCateDao.get_flow_cate_info(db, change.check_flow_id)
            step = await OaFlowStepDao.get_info_by_flow_id(db, change.check_flow_id)
            record = OaFlowRecordBaseModel()
            record.action_id = change.id
            record.check_table = flow_cate.check_table
            record.flow_id = change.check_flow_id
            record.check_files = model.file_ids
            record.check_uid = userId
            record.check_status = model.check_status
            record.step_id = step.id if step is not None else 0
            record.content = model.remark
            record.check_time = int(datetime.now().timestamp())
            await FlowRecordDao.add(db, record)
        except Exception as e:
            await db.rollback()
            raise e

    @classmethod
    async def set_check_uid(cls, query_db: AsyncSession, query_object: OaInvoiceBaseModel, userId: int):
        db_model = await InvoiceDao.get_info_by_id(query_db, query_object.id)
        if userId not in db_model.check_history_uids.split(','):
            query_object.check_history_uids = ','.join([str(userId), db_model.check_history_uids])
        query_object.check_last_uid = str(userId)

    @classmethod
    async def open_status(cls, db: AsyncSession, data: OaInvoiceBaseModel):
        try:
            info = await InvoiceDao.get_info_by_id(db, data.id)
            if not info:
                return CrudResponseModel(is_success=False, message='未找到该数据')
            if info['OaInvoice'].enter_status !=2:
                return CrudResponseModel(is_success=False, message='仅支持全部回款后执行此操作！')
            if data.open_status == 1:
                if data.open_time:
                    data.open_time = int_time(data.open_time)
            else:
                data.code = ''
                data.open_time = 0
                data.open_admin_id = 0
                data.delivery = ''
            await InvoiceDao.open_status(db, data)
            await db.commit()
            return CrudResponseModel(is_success=True, message='操作成功！')
        except Exception as e:
            await db.rollback()
            raise e
            return CrudResponseModel(is_success=False, message='操作失败')

# -------------------------- 以上为发票到账记录0_0 ----------------------------------

    @classmethod
    async def income_add(cls, db: AsyncSession, data_list: list[OaInvoiceIncome], userId: int):
        try:
            invoice = await InvoiceDao.get_info_by_id(db, data_list[0].invoice_id)
            invoice  = invoice['OaInvoice']
            old_amount = invoice.amount
            enter_time = int(datetime.now().timestamp())
            create_time = int(datetime.now().timestamp())
            amount = 0
            for data in data_list:
                amount += data.amount
                data.enter_time = enter_time
                data.admin_id =userId
                data.create_time = create_time
            amount = amount + invoice.enter_amount

            invoice.enter_amount = amount
            invoice.enter_time = enter_time
            if amount > old_amount:
                raise ServiceException(message='回款金额不能大于发票金额')
            else:
                await InvoiceDao.income_add(db, data_list)
            if amount < old_amount:
                invoice.enter_status = 1
            else:
                invoice.enter_status = 2
            invoice.update_time = int(datetime.now().timestamp())
            await InvoiceDao.update_by_entity(db, invoice)
            await db.commit()
            return CrudResponseModel(is_success=True, message='操作成功')
        except Exception as e:
            await db.rollback()
            raise e
            return CrudResponseModel(is_success=False, message='操作失败')

    @classmethod
    async def income_del(cls, db: AsyncSession, ids: list[int]):
        try:
            income = await InvoiceDao.income_get_id(db, ids[0])

            if not income or not income['id']:
                return CrudResponseModel(is_success=False, message='未找到该数据')
            await InvoiceDao.income_del(db, ids)
            invoice_id = income['invoice_id']
            incomes = await InvoiceDao.income_get_incomes(db, invoice_id)
            amount = 0
            enter_time = 0
            for inc in incomes:
                amount += inc.amount
                if inc.enter_time > enter_time:
                    enter_time = inc.enter_time
            invoice_info = await InvoiceDao.get_info_by_id(db, invoice_id)
            invoice = invoice_info['OaInvoice']
            invoice.enter_amount = amount
            invoice.enter_time = enter_time
            if invoice.enter_amount == 0:
                invoice.enter_status = 0
            elif invoice.enter_amount < invoice.amount:
                invoice.enter_status = 1
            else:
                invoice.enter_status = 2
            invoice.update_time = int(datetime.now().timestamp())
            await InvoiceDao.update_by_entity(db, invoice)
            return CrudResponseModel(is_success=True, message='操作成功')
        except Exception as e:
            await db.rollback()
            raise e

    @classmethod
    async def income_get_incomes(cls, db: AsyncSession, invoice_id: int):
        try:
            incomes = await InvoiceDao.income_get_incomes(db, invoice_id)
            invoice = await InvoiceDao.get_info_by_id(db, invoice_id)
            invoice_model = OaInvoiceBaseModel.model_validate(invoice['OaInvoice']) if invoice else None
            return OaInvoiceIncomeDetailModel(info=invoice_model, income_list=incomes)
        except Exception as e:
            await db.rollback()
            raise e

    @classmethod
    async def income_get_id(cls, db: AsyncSession, user_id: int):
        try:
            income = await InvoiceDao.get_invoice_count(db, user_id)
            return income
        except Exception as e:
            await db.rollback()
            raise e

    @classmethod
    async def get_invoice_incomes_details(cls, db: AsyncSession, query_model: OaInvoicePageQueryModel, data_scope_sql: ColumnElement, is_page: bool = False) -> list[list[dict[str, Any]]]:
        try:
            details = await InvoiceDao.get_invoices_incomes_detail(db, query_model, data_scope_sql, is_page)
            if len(details.rows) > 0:
                row_list = []
                for row in details.rows:
                    row = dict(row)
                    row.update(row['OaInvoiceIncome'].to_dict())
                    row.pop('OaInvoiceIncome')
                    row_list.append(ModelConverter.convert_to_camel_case(row))
                details.rows = ModelConverter.convert_to_camel_case(row_list)
            return details
        except Exception as e:
            await db.rollback()
            raise e

    # ---------------------------------- 发票回款列表/详情/汇总/导出 ----------------------------------
    @classmethod
    def _format_income_row(cls, row) -> dict[str, Any]:
        """格式化回款记录行数据（时间格式化 + 驼峰命名）"""
        row = dict(row)
        row['enter_time'] = format_timestamp(row.get('enter_time'))
        row['apply_time'] = format_timestamp(row.get('apply_time'))
        return ModelConverter.convert_to_camel_case(row)

    @classmethod
    async def get_income_list_service(cls, db: AsyncSession, query_object: OaInvoiceIncomePageQueryModel,
                                      data_scope_sql: ColumnElement) -> PageModel | list[dict[str, Any]]:
        """获取发票回款分页列表"""
        page_info = await InvoiceDao.get_income_list(db, query_object, data_scope_sql, True)
        page_info.rows = [cls._format_income_row(row) for row in page_info.rows]
        return page_info

    @classmethod
    async def _build_income_approval(cls, db: AsyncSession, invoice_id: int | None) -> dict[str, Any]:
        """回款记录沿用关联开票单的审批数据"""
        if not invoice_id:
            return {}
        invoice = await InvoiceDao.get_info_by_id(db, invoice_id)
        if not invoice:
            return {}
        invoice_info = dict(invoice)
        invoice_info.update(invoice_info['OaInvoice'].to_dict())
        invoice_info.pop('OaInvoice')
        records = await FlowRecordDao.get_records_dict(
            db, invoice_info.get('id'), invoice_info.get('check_flow_id')
        )
        return await ApprovalService.build(db, invoice_info, records)

    @classmethod
    async def get_income_info_service(cls, db: AsyncSession, id: int,
                                      data_scope_sql: ColumnElement) -> dict[str, Any]:
        """获取发票回款详情"""
        info = await InvoiceDao.get_income_detail(db, id, data_scope_sql)
        if not info:
            raise ServiceException(message='未找到该数据')
        detail = cls._format_income_row(info)
        detail['approval'] = await cls._build_income_approval(db, info.get('invoice_id'))
        return detail

    @classmethod
    async def get_income_summary_service(cls, db: AsyncSession, query_object: OaInvoiceIncomePageQueryModel,
                                         data_scope_sql: ColumnElement) -> dict[str, Any]:
        """按查询条件汇总回款数据：记录数、回款总额"""
        summary = await InvoiceDao.get_income_summary(db, query_object, data_scope_sql)
        return {
            'recordCount': int(summary.get('record_count') or 0),
            'totalAmount': float(summary.get('total_amount') or 0),
        }

    @classmethod
    async def export_income_list_service(cls, db: AsyncSession, query_object: OaInvoiceIncomePageQueryModel,
                                         data_scope_sql: ColumnElement) -> bytes:
        """按查询条件导出发票回款数据"""
        rows = await InvoiceDao.get_income_list(db, query_object, data_scope_sql, False)
        row_list = []
        for row in rows:
            row = cls._format_income_row(row)
            row_list.append({field: row.get(field) for field in INCOME_EXPORT_FIELD_MAP})
        return ExcelUtil.export_list2excel(row_list, INCOME_EXPORT_FIELD_MAP)
