from sqlalchemy.ext.asyncio import AsyncSession
from typing import Any

from exceptions.exception import ServiceException
from module_finance.dao.ticket_dao import TicketDao
from module_finance.entity.do.ticket_do import OaTicket
from module_finance.service.approval_service import ApprovalService
from module_personnel.dao.file_dao import FileDAO
from module_personnel.dao.flow_record_dao import FlowRecordDao
from sqlalchemy.sql import ColumnElement
from module_finance.entity.vo.ticket_vo import OaTicketBaseModel, \
    OaTicketPageQueryModel, OaTicketPaymentBaseModel, OaTicketPaymentPageQueryModel, \
    OaTicketAttachmentAddModel, OaTicketAttachmentDeleteModel
from common.vo import PageModel, CrudResponseModel
from datetime import datetime
from utils.camel_converter import ModelConverter
from utils.excel_util import ExcelUtil
from utils.timeformat import int_time, format_timestamp


TICKET_OPEN_STATUS_MAP = {0: '未开票', 1: '正常', 2: '已作废'}
TICKET_PAY_STATUS_MAP = {0: '未付款', 1: '部分付款', 2: '全部付款'}
TICKET_CHECK_STATUS_MAP = {0: '待审核', 1: '审核中', 2: '审核通过', 3: '审核不通过', 4: '撤销审核'}

# 导出字段映射：数据字段 -> Excel 表头
TICKET_EXPORT_FIELD_MAP = {
    'code': '发票号码',
    'adminName': '发票接受人',
    'deptName': '发票接受部门',
    'customerName': '供应商',
    'amount': '发票金额(元)',
    'payAmount': '已付款金额(元)',
    'openStatus': '开票状态',
    'payStatus': '付款状态',
    'checkStatus': '审核状态',
    'checkName': '当前审批人',
    'openTime': '发票开具时间',
    'payTime': '最新付款时间',
    'createTime': '创建时间',
    'remark': '备注',
}

# 收票付款导出字段映射：数据字段 -> Excel 表头
PAYMENT_EXPORT_FIELD_MAP = {
    'id': '编号',
    'amount': '付款金额(元)',
    'payTime': '付款时间',
    'code': '发票编码',
    'invoiceTitle': '发票抬头',
    'adminName': '申请人',
    'deptName': '申请部门',
    'applyTime': '发票申请时间',
    'remarks': '备注信息',
}


class TicketService:
    @classmethod
    def _format_row(cls, row) -> dict[str, Any]:
        """将查询行转换为基础数据（驼峰命名）"""
        row = dict(row)
        row.update(row['OaTicket'].to_dict())
        row.pop('OaTicket')
        # 开票主体（前端 supplierId）实际存的是客户管理中的客户ID，对外统一按客户返回
        if row.get('supplier_id'):
            row['customer_id'] = row['supplier_id']
        if row.get('check_name') is not None:
            row['check_name'] = row['check_name'].strip(',')
            row['check_name'] = row['check_name'].replace(',,', ',')
        return ModelConverter.convert_to_camel_case(row)

    @classmethod
    async def get_page_list_service(cls, query_db: AsyncSession, query_object: OaTicketPageQueryModel,
                                    data_scope_sql: ColumnElement,user_id:int, is_admin: bool = False, is_page: bool = False) -> PageModel[
                                                                                                 OaTicketBaseModel] | \
                                                                                             list[dict[str, Any]]:
        query_list = await TicketDao.get_page_list(query_db, query_object, data_scope_sql, user_id, is_admin, is_page)
        if is_page:
            query_list.rows = [cls._format_row(row) for row in query_list.rows]
            result_list = ModelConverter.convert_to_camel_case(query_list)
        else:
            result_list = []
            if query_list:
                result_list = [{**row} for row in query_list]
        return result_list

    @classmethod
    async def get_summary_service(cls, query_db: AsyncSession, query_object: OaTicketPageQueryModel,
                                  data_scope_sql: ColumnElement, user_id: int,
                                  is_admin: bool = False) -> dict[str, Any]:
        """按查询条件汇总收票数据：记录数、发票金额、已付款金额、未付款金额"""
        summary = await TicketDao.get_summary(query_db, query_object, data_scope_sql, user_id, is_admin)
        return {
            'recordCount': int(summary.get('record_count') or 0),
            'totalAmount': float(summary.get('total_amount') or 0),
            'totalPayAmount': float(summary.get('total_pay_amount') or 0),
            'unpaidAmount': float(summary.get('unpaid_amount') or 0),
        }

    @classmethod
    async def export_list_service(cls, query_db: AsyncSession, query_object: OaTicketPageQueryModel,
                                  data_scope_sql: ColumnElement, user_id: int, is_admin: bool = False) -> bytes:
        """按查询条件导出收票数据"""
        query_list = await TicketDao.get_all_list(query_db, query_object, data_scope_sql, user_id, is_admin)
        row_list = []
        for row in query_list:
            row = cls._format_row(row)
            row['openStatus'] = TICKET_OPEN_STATUS_MAP.get(row.get('openStatus'), row.get('openStatus'))
            row['payStatus'] = TICKET_PAY_STATUS_MAP.get(row.get('payStatus'), row.get('payStatus'))
            row['checkStatus'] = TICKET_CHECK_STATUS_MAP.get(row.get('checkStatus'), row.get('checkStatus'))
            row_list.append({field: row.get(field) for field in TICKET_EXPORT_FIELD_MAP})
        return ExcelUtil.export_list2excel(row_list, TICKET_EXPORT_FIELD_MAP)

    @classmethod
    async def add_service(cls, query_db: AsyncSession, model: OaTicketBaseModel) -> CrudResponseModel:
        try:
            if model.id:
                ticket = await TicketDao.get_info_by_id(query_db, model.id)
                ticket = ticket['OaTicket']
                if ticket.check_status !=0 and ticket.check_last_status !=4:
                    return CrudResponseModel(is_success=False, message='当前收票发票已审核，请操作审核相关功能！')
                model.update_time = int(datetime.now().timestamp())
                model.open_time = int_time(model.open_time)
                model.pay_time = int_time(model.pay_time)
                if model.project_id == '':
                    model.project_id = 0
                if model.purchase_id == '':
                    model.purchase_id = 0
                await TicketDao.update(query_db, model)
                return CrudResponseModel(is_success=True, message='编辑成功')
            else:
                model.create_time = int(datetime.now().timestamp())
                model.open_time = int_time(model.open_time)
                model.pay_time = int_time(model.pay_time)
                model.open_status = 0
                await TicketDao.add(query_db, model)
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='新增成功')
        except Exception as e:
            await query_db.rollback()
            raise ServiceException(message=f"操作失败")


    @classmethod
    async def get_info_service(cls, query_db: \
            AsyncSession, id: int) -> dict[str, Any]:
        try:
            info = await TicketDao.get_info_by_id(query_db, id)
            if not info:
                raise ServiceException(message='未找到该数据')
            records = await FlowRecordDao.get_records_dict(query_db, info['OaTicket'].id, info['OaTicket'].check_flow_id)
            info = dict(info)
            info.update(info['OaTicket'].to_dict())
            info.pop('OaTicket')
            detail = {}
            detail.update(info)
            # 开票主体（前端 supplierId）实际存的是客户管理中的客户ID，对外统一按客户返回
            if detail.get('supplier_id'):
                detail['customer_id'] = detail['supplier_id']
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
            attachment_list = await TicketDao.get_attachment_list(query_db, id)
            detail['attachment_files'] = [
                ModelConverter.convert_to_camel_case(item.to_dict()) for item in attachment_list
            ]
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
            ticket = await TicketDao.get_info_by_id(db, id)
            if ticket is None:
                raise ServiceException(message="未找到该数据")
            ticket = ticket['OaTicket']
            if ticket.check_status !=0 and ticket.check_status !=4:
                return CrudResponseModel(is_success=False, message='当前收票发票已审核，请操作审核相关功能！')
            await TicketDao.del_by_id(db, id)
            return CrudResponseModel(is_success=True, message='删除成功')
        except Exception as e:
            await db.rollback()
            raise e

# ------------------------------------  收票附件  ------------------------------------
    @classmethod
    async def add_attachment_services(cls, db: AsyncSession,
                                      models: list[OaTicketAttachmentAddModel]) -> CrudResponseModel:
        """批量新增收票附件"""
        if not models:
            raise ServiceException(message='请选择需要新增的附件')
        for ticket_id in {model.ticket_id for model in models}:
            ticket = await TicketDao.get_info_by_id(db, ticket_id)
            if not ticket:
                raise ServiceException(message=f'关联的收票记录不存在，ID：{ticket_id}')
        try:
            attachment_ids = await TicketDao.add_attachments(db, models)
            await db.commit()
            return CrudResponseModel(is_success=True, message='新增附件成功', result={'ids': attachment_ids})
        except Exception as e:
            await db.rollback()
            raise ServiceException(message=f'新增附件失败：{str(e)}') from e

    @classmethod
    async def delete_attachment_services(cls, db: AsyncSession,
                                         model: OaTicketAttachmentDeleteModel) -> CrudResponseModel:
        """删除收票附件（软删除）"""
        ids = [int(i.strip()) for i in model.ids.split(',') if i.strip()]
        if not ids:
            raise ServiceException(message='传入附件 id 为空')
        try:
            await TicketDao.delete_attachments(db, ids)
            await db.commit()
            return CrudResponseModel(is_success=True, message='删除附件成功')
        except Exception as e:
            await db.rollback()
            raise ServiceException(message=f'删除附件失败：{str(e)}') from e

    @classmethod
    async def set_check_uid(cls, query_db: AsyncSession, query_object: OaTicketBaseModel, userId: int):
        db_model = await TicketDao.get_info_by_id(query_db, query_object.id)
        if userId not in db_model.check_history_uids.split(','):
            query_object.check_history_uids = ','.join([str(userId), db_model.check_history_uids])
        query_object.check_last_uid = str(userId)

    @classmethod
    async def open_status(cls, db: AsyncSession, data: OaTicketBaseModel):
        try:
            ticket = await TicketDao.get_info_by_id(db, data.id)
            if not ticket:
                return CrudResponseModel(is_success=False, message='未找到该数据')
            ticket = ticket['OaTicket']
            if ticket.pay_status != 0:
                return CrudResponseModel(is_success=False, message='当前收票发票已付款，无法作废')
            if ticket.check_status !=0 and ticket.check_status !=4:
                return CrudResponseModel(is_success=False, message='当前收票发票已审核，请操作审核相关功能！')
            if data.open_time:
                data.open_time = int_time(data.open_time)
            else:
                data.open_time = int(datetime.now().timestamp())
            await TicketDao.open_status(db, data)
            await db.commit()
            return CrudResponseModel(is_success=True, message='操作成功！')
        except Exception as e:
            await db.rollback()
            raise e
            return CrudResponseModel(is_success=False, message='操作失败')

# -------------------------- 以上为发票到账记录0_0 ----------------------------------

    @classmethod
    async def payment(cls, db: AsyncSession, data: OaTicketBaseModel, userId: int):
        try:
            info = await TicketDao.get_info_by_id(db, data.id)
            if info and info['OaTicket'].check_status != 2:
                return CrudResponseModel(is_success=False, message='请先审批通过再打款')
            result = await TicketDao.payment(db, data, userId)
            if result:
                return CrudResponseModel(is_success=True, message='打款成功')
            return CrudResponseModel(is_success=False, message='打款失败')
        except Exception:
            await db.rollback()
            return CrudResponseModel(is_success=False, message='打款失败')

    @classmethod
    async def payment_add(cls, db: AsyncSession, data_list: list[OaTicketPaymentBaseModel], userId: int):
        try:
            ticket = await TicketDao.get_info_by_id(db, data_list[0].ticket_id)
            ticket = ticket['OaTicket']
            ticket_dict = ticket.to_dict()
            if ticket.open_status != 1:
                return CrudResponseModel(is_success=False, message='当前收票发票已作废，无法付款')
            old_amount = ticket.pay_amount if ticket.pay_amount else 0
            pay_time = int(datetime.now().timestamp())
            create_time = int(datetime.now().timestamp())
            amount = 0
            for data in data_list:
                amount += data.amount
                data.pay_time = pay_time
                data.admin_id =userId
                data.create_time = create_time
            amount += old_amount
            if amount > ticket_dict['amount']:
                raise ServiceException(message='付款金额不能大于发票金额')

            ticket_dict['pay_amount'] = amount
            ticket_dict['pay_time'] = pay_time

            if amount < ticket_dict['pay_amount']:
                ticket_dict['pay_status'] = 1
            else:
                ticket_dict['pay_status'] = 2
            update_model = OaTicket(**ticket_dict)
            update_model.update_time = int(datetime.now().timestamp())
            update_model.delete_time = 0
            await TicketDao.payment_add(db, data_list)
            await TicketDao.update_by_entity(db, update_model)
            await db.commit()
            return CrudResponseModel(is_success=True, message='操作成功')
        except Exception as e:
            await db.rollback()
            raise e
            return CrudResponseModel(is_success=False, message='操作失败')

    @classmethod
    async def payment_del(cls, db: AsyncSession, ids: list[int]):
        try:
            ticket_id = await TicketDao.get_ticket_by_payment_id(db, ids[0])
            if not ticket_id:
                return CrudResponseModel(is_success=False, message='数据不存在')
            ticket = await TicketDao.get_info_by_id(db, ticket_id['ticket_id'])
            if not ticket:
                return CrudResponseModel(is_success=False, message='数据不存在')
            ticket = ticket['OaTicket']
            if ticket.open_status != 1:
                return CrudResponseModel(is_success=False, message='当前收票发票已作废，无法删除付款')
            if ticket.pay_status == 0:
                return CrudResponseModel(is_success=False, message='当前收票未付款，没有付款记录')
            ticket_id = await TicketDao.payment_get_id(db, ids[0])
            await TicketDao.payment_del(db, ids)
            payments = await TicketDao.ticket_get_payments(db,ticket_id)
            amount = 0
            pay_time = 0
            for inc in payments:
                amount += inc.amount
                if inc.pay_time > pay_time:
                    pay_time = inc.pay_time
            ticket = await TicketDao.get_info_by_id(db, ticket_id)
            ticket = ticket['OaTicket']
            ticket.pay_amount = amount
            ticket.pay_time = pay_time
            if payments:
                ticket.pay_status = 1
            else:
                ticket.pay_status = 0
            ticket.update_time = int(datetime.now().timestamp())
            await TicketDao.update_by_entity(db, ticket)
            return CrudResponseModel(is_success=True, message='操作成功')
        except Exception as e:
            await db.rollback()
            raise e
            return CrudResponseModel(is_success=False, message='操作失败')

    @classmethod
    async def ticket_get_payment(cls, db: AsyncSession, ticket_id: int):
        try:
            payments = await TicketDao.ticket_get_payments(db, ticket_id)
            ticket = await TicketDao.get_info_dict(db, ticket_id)
            detail = {}
            detail.update(ticket)
            payment_list = []
            if payments is not None:
                for pay in payments:
                    pay = pay.to_dict()
                    payment_list.append(pay)
            detail['payments'] = payment_list
            return ModelConverter.convert_to_camel_case(detail)
        except Exception as e:
            await db.rollback()
            raise e
    @classmethod
    async def ticket_get_payment_list(cls, db: AsyncSession, query_object: OaTicketPaymentPageQueryModel, data_scope_sql: ColumnElement,
                            is_page: bool = False):
        try:
            query_list = await TicketDao.ticket_get_payment_list(db, query_object, data_scope_sql,is_page)
            if is_page:
                row_list = []
                for row in query_list.rows:
                    row = dict(row)
                    row.update(row['OaTicketPayment'].to_dict())
                    row.pop('OaTicketPayment')
                    row_list.append(ModelConverter.convert_to_camel_case(row))
                query_list.rows = row_list
                return query_list
        except Exception as e:
            await db.rollback()
            raise e

    # ---------------------------------- 收票付款列表/详情/汇总/导出 ----------------------------------
    @classmethod
    def _format_payment_row(cls, row) -> dict[str, Any]:
        """格式化付款记录行数据（时间格式化 + 驼峰命名）"""
        row = dict(row)
        row['pay_time'] = format_timestamp(row.get('pay_time'))
        row['apply_time'] = format_timestamp(row.get('apply_time'))
        return ModelConverter.convert_to_camel_case(row)

    @classmethod
    async def get_payment_list_service(cls, db: AsyncSession, query_object: OaTicketPaymentPageQueryModel,
                                       data_scope_sql: ColumnElement) -> PageModel | list[dict[str, Any]]:
        """获取收票付款分页列表"""
        page_info = await TicketDao.get_payment_list(db, query_object, data_scope_sql, True)
        page_info.rows = [cls._format_payment_row(row) for row in page_info.rows]
        return page_info

    @classmethod
    async def _build_payment_approval(cls, db: AsyncSession, ticket_id: int | None) -> dict[str, Any]:
        """付款记录沿用关联收票单的审批数据"""
        if not ticket_id:
            return {}
        ticket = await TicketDao.get_info_by_id(db, ticket_id)
        if not ticket:
            return {}
        ticket_info = dict(ticket)
        ticket_info.update(ticket_info['OaTicket'].to_dict())
        ticket_info.pop('OaTicket')
        records = await FlowRecordDao.get_records_dict(
            db, ticket_info.get('id'), ticket_info.get('check_flow_id')
        )
        return await ApprovalService.build(db, ticket_info, records)

    @classmethod
    async def get_payment_info_service(cls, db: AsyncSession, id: int,
                                       data_scope_sql: ColumnElement) -> dict[str, Any]:
        """获取收票付款详情"""
        info = await TicketDao.get_payment_detail(db, id, data_scope_sql)
        if not info:
            raise ServiceException(message='未找到该数据')
        detail = cls._format_payment_row(info)
        detail['approval'] = await cls._build_payment_approval(db, info.get('ticket_id'))
        return detail

    @classmethod
    async def get_payment_summary_service(cls, db: AsyncSession, query_object: OaTicketPaymentPageQueryModel,
                                          data_scope_sql: ColumnElement) -> dict[str, Any]:
        """按查询条件汇总付款数据：记录数、付款总额"""
        summary = await TicketDao.get_payment_summary(db, query_object, data_scope_sql)
        return {
            'recordCount': int(summary.get('record_count') or 0),
            'totalAmount': float(summary.get('total_amount') or 0),
        }

    @classmethod
    async def export_payment_list_service(cls, db: AsyncSession, query_object: OaTicketPaymentPageQueryModel,
                                          data_scope_sql: ColumnElement) -> bytes:
        """按查询条件导出收票付款数据"""
        rows = await TicketDao.get_payment_list(db, query_object, data_scope_sql, False)
        row_list = []
        for row in rows:
            row = cls._format_payment_row(row)
            row_list.append({field: row.get(field) for field in PAYMENT_EXPORT_FIELD_MAP})
        return ExcelUtil.export_list2excel(row_list, PAYMENT_EXPORT_FIELD_MAP)
