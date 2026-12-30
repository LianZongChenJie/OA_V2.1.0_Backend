from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy import select, update, desc
from sqlalchemy.orm import aliased
from sqlalchemy.sql import ColumnElement, func,or_
from common.vo import PageModel
from module_admin.entity.do.customer_do import OaCustomer
from module_admin.entity.do.dept_do import SysDept
from module_admin.entity.do.user_do import SysUser
from utils.cache_util import CacheUtil
from utils.page_util import PageUtil
from utils.sql_util import find_in_set, group_concat
from module_finance.entity.vo.ticket_vo import OaTicketBaseModel, OaTicketPageQueryModel, OaTicketPaymentBaseModel, \
    OaTicketPaymentPageQueryModel, OaTicketAttachmentAddModel
from module_finance.entity.do.ticket_do import OaTicket,OaTicketPayment,OaTicketAttachment
from typing import Any
from datetime import datetime

class TicketDao:
    @classmethod
    def build_conditions(cls, query_object: OaTicketPageQueryModel, data_scope_sql: ColumnElement,
                         user_id: int, is_admin: bool = False) -> list:
        """构建列表/汇总/导出共用的查询条件"""
        conditions = []
        conditions.append(OaTicket.delete_time == 0)
        # 通用条件：审核状态
        if query_object.check_status is not None:
            conditions.append(OaTicket.check_status == query_object.check_status)
        if query_object.open_status is not None:
            conditions.append(OaTicket.open_status == query_object.open_status)

        # 通用条件：审核时间范围
        if query_object.begin_time and query_object.end_time:
            start_timestamp = int(datetime.strptime(query_object.begin_time, "%Y-%m-%d %H:%M:%S").timestamp())
            end_timestamp = int(datetime.strptime(query_object.end_time, "%Y-%m-%d %H:%M:%S").timestamp())
            conditions.append(OaTicket.check_time.between(start_timestamp, end_timestamp))

        # 页签条件（“我申请的”为个人查询，超级管理员查看全部）
        if query_object.tab == 0:
            # 全部：各页签条件的并集（我申请的 OR 待我审批 OR 我已审批 OR 抄送我的 OR 已打款的），超级管理员查看全部
            if CacheUtil.should_filter_by_owner(user_id):
                conditions.append(
                    or_(
                        OaTicket.admin_id == user_id,
                        find_in_set(str(user_id), OaTicket.check_uids),
                        find_in_set(str(user_id), OaTicket.check_history_uids),
                        find_in_set(str(user_id), OaTicket.check_copy_uids),
                        OaTicket.pay_status == 2
                    )
                )
        elif query_object.tab == 1:
            if CacheUtil.should_filter_by_owner(user_id):
                conditions.append(OaTicket.admin_id == user_id)
        elif query_object.tab == 2:
            conditions.append(find_in_set(str(user_id), OaTicket.check_uids))
        elif query_object.tab == 3:
            conditions.append(find_in_set(str(user_id), OaTicket.check_history_uids))
        elif query_object.tab == 4:
            conditions.append(find_in_set(str(user_id), OaTicket.check_copy_uids))
        elif query_object.tab == 5:
            conditions.append(OaTicket.pay_status == 2)

        # 处理其他查询条件（与 tab 条件独立）
        if query_object.check_uids and query_object.tab not in [0, 1, 2, 3, 4, 5]:
            conditions.append(find_in_set(query_object.check_uids, OaTicket.check_uids))

        if query_object.check_history_uids and query_object.tab not in [0, 1, 2, 3, 4, 5]:
            conditions.append(
                find_in_set(query_object.check_history_uids, OaTicket.check_history_uids))

        if query_object.check_copy_uids and query_object.tab not in [0, 1, 2, 3, 4, 5]:
            conditions.append(find_in_set(query_object.check_copy_uids, OaTicket.check_copy_uids))

        # 处理发票类型条件（所有用户都需要）
        if query_object.invoice_type:
            conditions.append(OaTicket.invoice_type == query_object.invoice_type)

        if query_object.is_ticket == 1:
            conditions.append(OaTicket.invoice_type != 0)
        elif query_object.is_ticket == 0:
            conditions.append(OaTicket.invoice_type == 0)

        # 添加数据权限条件
        if data_scope_sql is not None:
            conditions.append(data_scope_sql)

        return conditions

    @classmethod
    def build_list_query(cls, query_object: OaTicketPageQueryModel, data_scope_sql: ColumnElement,
                         user_id: int, is_admin: bool = False):
        """构建列表/导出共用的查询语句"""
        # 构建基础查询
        customer = aliased(OaCustomer, name='customer')
        admin = aliased(SysUser, name='admin')
        dept = aliased(SysDept, name='dept')
        check = aliased(SysUser, name='check')
        # 供应商名称：收票表 supplier_name 有值时直接使用，否则按 supplier_id 关联客户表获取
        supplier_name_expr = func.coalesce(func.nullif(OaTicket.supplier_name, ''), customer.name)
        query = (select(OaTicket,
                       supplier_name_expr.label('customer_name'),
                       admin.nick_name.label('admin_name'),
                       dept.dept_name.label('dept_name'),
                       group_concat(check.nick_name).label('check_name'),
                       )
                 .join(customer, customer.id == OaTicket.supplier_id, isouter=True)
                 .join(admin, admin.user_id == OaTicket.admin_id, isouter=True)
                 .join(dept, dept.dept_id == OaTicket.did, isouter=True)
                 .join(check, find_in_set(check.user_id, OaTicket.check_uids), isouter=True)
                 )

        # 应用所有条件
        conditions = cls.build_conditions(query_object, data_scope_sql, user_id, is_admin)
        query = query.where(*conditions).group_by(OaTicket.id, customer.id, admin.user_id, dept.dept_id)

        # 排序
        return query.order_by(desc(OaTicket.create_time))

    @classmethod
    async def get_page_list(cls, db: AsyncSession, query_object: OaTicketPageQueryModel,
                            data_scope_sql: ColumnElement, user_id: int, is_admin: bool = False,
                            is_page: bool = False) -> PageModel | list[list[dict[str, Any]]]:
        query = cls.build_list_query(query_object, data_scope_sql, user_id, is_admin)

        # 分页查询
        page_list: PageModel | list[list[dict[str, Any]]] = await PageUtil.paginate_dict(
            db, query, query_object.page_num, query_object.page_size, is_page
        )
        return page_list

    @classmethod
    async def get_all_list(cls, db: AsyncSession, query_object: OaTicketPageQueryModel,
                           data_scope_sql: ColumnElement, user_id: int, is_admin: bool = False) -> list:
        """获取符合查询条件的全部收票数据（导出用）"""
        query = cls.build_list_query(query_object, data_scope_sql, user_id, is_admin)
        result = await db.execute(query)
        return result.mappings().all()

    @classmethod
    async def get_summary(cls, db: AsyncSession, query_object: OaTicketPageQueryModel,
                          data_scope_sql: ColumnElement, user_id: int, is_admin: bool = False) -> dict[str, Any]:
        """按查询条件汇总：记录数、发票金额、已付款金额、未付款金额"""
        conditions = cls.build_conditions(query_object, data_scope_sql, user_id, is_admin)
        query = (select(
            func.count(OaTicket.id).label('record_count'),
            func.coalesce(func.sum(OaTicket.amount), 0).label('total_amount'),
            func.coalesce(func.sum(OaTicket.pay_amount), 0).label('total_pay_amount'),
            func.coalesce(func.sum(OaTicket.amount - OaTicket.pay_amount), 0).label('unpaid_amount'),
        ).select_from(OaTicket).where(*conditions))
        result = await db.execute(query)
        row = result.mappings().first()
        return dict(row) if row else {
            'record_count': 0, 'total_amount': 0, 'total_pay_amount': 0, 'unpaid_amount': 0
        }

    @classmethod
    async def add(cls, db: AsyncSession, model: OaTicketBaseModel):
        db_model = OaTicket(**model.model_dump(exclude={"id", "create_time",'open_time', 'pay_time'}, exclude_none=True),
                                 create_time=model.create_time, open_time=model.open_time, pay_time=model.pay_time)
        if db_model.purchase_id is None or db_model.purchase_id == '':
            db_model.purchase_id = 0
        if db_model.project_id is None or db_model.project_id == '':
            db_model.project_id = 0
        db.add(db_model)
        await db.commit()
        await db.refresh(db_model)
        return db_model

    @classmethod
    async def update(cls, db: AsyncSession, model: OaTicketBaseModel):
        result = await db.execute(
            update(OaTicket)
            .values(
                **model.model_dump(exclude={"id", "update_time",'open_time', 'pay_time','purchase_id', 'project_id'}, exclude_none=True),
                update_time=model.update_time,  open_time=model.open_time, pay_time=model.pay_time, purchase_id = model.purchase_id, project_id = model.project_id
            )
            .where(OaTicket.id == model.id)
        )
        await db.commit()
        return result.rowcount

    @classmethod
    async def update_by_entity(cls, db: AsyncSession, model: OaTicket):
        result = await db.merge(model)
        await db.commit()
        return result

    @classmethod
    async def get_info_by_id(cls, db: AsyncSession, id: int):
        customer = aliased(OaCustomer, name='customer')
        admin = aliased(SysUser, name='admin')
        dept = aliased(SysDept, name='dept')
        check = aliased(SysUser, name='check')
        # 供应商名称：收票表 supplier_name 有值时直接使用，否则按 supplier_id 关联客户表获取
        supplier_name_expr = func.coalesce(func.nullif(OaTicket.supplier_name, ''), customer.name)
        query = (select(OaTicket,
                        supplier_name_expr.label('customer_name'),
                        admin.user_name.label('admin_name'),
                        dept.dept_name.label('dept_name'),
                        check.user_name.label('check_name'),
                        )
                 .join(customer, customer.id == OaTicket.supplier_id, isouter=True)
                 .join(admin, admin.user_id == OaTicket.admin_id, isouter=True)
                 .join(dept, dept.dept_id == OaTicket.did, isouter=True)
                 .join(check, find_in_set(check.user_id, OaTicket.check_uids), isouter=True)
        .where(
            OaTicket.id == id))
        info = await db.execute(query)
        return info.mappings().first()

    @classmethod
    async def get_info_dict(cls,db: AsyncSession, id: int):
        info = await cls.get_info_by_id(db, id)
        if info is None:
            return {}
        info = dict(info)
        info.update(info['OaTicket'].to_dict())
        info.pop('OaTicket')
        return info

    @classmethod
    async def del_by_id(cls, db: AsyncSession, id: int):
        result = await db.execute(update(OaTicket).values(delete_time=int(datetime.now().timestamp())).where(OaTicket.id == id))
        await db.commit()
        return result.rowcount

# ---------------------------------- 收票附件 ----------------------------------
    @classmethod
    async def get_attachment_list(cls, db: AsyncSession, ticket_id: int) -> list[OaTicketAttachment]:
        """根据收票ID获取附件列表"""
        query = (select(OaTicketAttachment)
                 .where(
                    OaTicketAttachment.ticket_id == ticket_id,
                    OaTicketAttachment.delete_time == 0
                 )
                 .order_by(OaTicketAttachment.sort, OaTicketAttachment.id))
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def get_attachment_by_id(cls, db: AsyncSession, attachment_id: int):
        """根据附件ID获取附件"""
        query = select(OaTicketAttachment).where(
            OaTicketAttachment.id == attachment_id,
            OaTicketAttachment.delete_time == 0
        )
        result = await db.execute(query)
        return result.scalars().first()

    @classmethod
    async def add_attachments(cls, db: AsyncSession, models: list[OaTicketAttachmentAddModel]) -> list[int]:
        """批量新增收票附件"""
        now = int(datetime.now().timestamp())
        db_models = [
            OaTicketAttachment(
                **model.model_dump(exclude={'id', 'create_time', 'update_time', 'delete_time'}, exclude_none=True),
                create_time=now
            )
            for model in models
        ]
        db.add_all(db_models)
        await db.flush()
        return [db_model.id for db_model in db_models]

    @classmethod
    async def delete_attachments(cls, db: AsyncSession, ids: list[int]) -> int:
        """批量软删除收票附件"""
        result = await db.execute(
            update(OaTicketAttachment)
            .values(delete_time=int(datetime.now().timestamp()))
            .where(OaTicketAttachment.id.in_(ids), OaTicketAttachment.delete_time == 0)
        )
        return result.rowcount

    @classmethod
    async def open_status(cls, db: AsyncSession, query_model: OaTicketBaseModel):
        result = await db.execute(update(OaTicket).values(
            open_time=query_model.open_time,
            open_status=query_model.open_status,
            admin_id=query_model.admin_id
        ).where(OaTicket.id == query_model.id))
        await db.commit()
        return result.rowcount

    @classmethod
    async def payment(cls, db: AsyncSession, data: OaTicketBaseModel, userId: int):
        try:
            ticket = (await db.execute(select(OaTicket).where(OaTicket.id == data.id))).scalars().first()
            if not ticket:
                return 0
            now = int(datetime.now().timestamp())
            pay_amount = ticket.pay_amount or 0
            amount = ticket.amount or 0
            unpaid_amount = amount - pay_amount
            # 无待付金额时不产生付款记录
            if unpaid_amount <= 0:
                return 0
            # 打款即付清剩余金额，同步写入付款记录表
            db.add(OaTicketPayment(
                ticket_id=ticket.id,
                amount=unpaid_amount,
                admin_id=userId,
                pay_time=now,
                create_time=now,
                status=1,
            ))
            result = await db.execute(
                update(OaTicket)
                .values(
                    pay_time=now,
                    pay_amount=amount,
                    pay_status=2,
                    # pay_admin_id=userId,
                )
                .where(OaTicket.id == data.id)
            )
            await db.commit()
            return result.rowcount
        except Exception as e:
            await db.rollback()
            raise e

    @classmethod
    async def get_ticket_by_payment_id(cls, db: AsyncSession, paytmen_id: int):
        result = await db.execute(select(OaTicketPayment.ticket_id).where(OaTicketPayment.id == paytmen_id))
        await db.commit()
        return result.mappings().one_or_none()

# ---------------------------------- 以下为收票付款记录0_0 ----------------------------------
    @classmethod
    async def payment_add(cls, db: AsyncSession, data_list: list[OaTicketPaymentBaseModel]):
        insert_list = []
        for data in data_list:
            db_model = OaTicketPayment(**data.model_dump(exclude={"id", "create_time"}, exclude_none=True),
                                    create_time=data.create_time)
            insert_list.append(db_model)
        db.add_all(insert_list)
        await db.commit()

    @classmethod
    async def payment_del(cls, db: AsyncSession, ids: list[int]):
        result = await db.execute(update(OaTicketPayment).values(status=6).where(OaTicketPayment.id.in_(ids)))
        await db.commit()
        return result.rowcount

    @classmethod
    async def payment_count(cls, db: AsyncSession, ticket_id: int):
        result = await db.execute(
            select(func.count()).select_from(OaTicketPayment).where(OaTicketPayment.ticket_id == ticket_id , OaTicketPayment.status == 1)
        )
        await db.commit()
        return result.scalar()

    @classmethod
    async def ticket_get_payments(cls, db: AsyncSession, ticket_id: int):

        # 构建基础查询
        query = select(OaTicketPayment).where(OaTicketPayment.ticket_id == ticket_id, OaTicketPayment.status == 1)
        result = await db.execute(query)
        payments = result.scalars().all()
        return payments

    @classmethod
    async def payment_get_id(cls, db: AsyncSession, id: int):
        query = select(OaTicketPayment.ticket_id).where(OaTicketPayment.id == id)
        result = await db.execute(query)
        return result.scalar()

    @classmethod
    async def get_ticket_count(cls, db: AsyncSession, user_id: int, is_admin: bool = False):
        """
        获取用户收票统计信息（与列表查询逻辑保持一致）

        :param db: orm 对象
        :param user_id: 用户ID
        :param is_admin: 是否超级管理员
        :return: 收票数量
        """
        from sqlalchemy import or_
        
        # 构建条件列表（与列表查询 get_page_list 逻辑保持一致）
        conditions = [OaTicket.delete_time == 0]
        
        # isTicket=1 的逻辑：只统计发票类型不为0的收票（收票列表默认过滤）
        conditions.append(OaTicket.invoice_type != 0)
        
        # 超级管理员可以查看所有数据，不需要添加用户权限过滤
        if not is_admin:
            # tab=0 的逻辑：我创建的 OR 我是审核人的 OR 我是抄送人 OR 我是已审核人的
            conditions.append(
                or_(
                    OaTicket.admin_id == user_id,
                    find_in_set(str(user_id), OaTicket.check_uids),
                    find_in_set(str(user_id), OaTicket.check_copy_uids),
                    find_in_set(str(user_id), OaTicket.check_history_uids)
                )
            )
        
        query = select(func.count()).select_from(OaTicket).where(*conditions)
        result = await db.execute(query)
        return result.scalar()

    @classmethod
    async def get_wait_check_count(cls, db: AsyncSession, user_id: int):
        """
        获取待审收票数量

        :param db: orm 对象
        :param user_id: 用户 ID
        :return: 待审收票数量
        """
        query = select(func.count()).select_from(OaTicket).where(
            OaTicket.delete_time == 0,
            OaTicket.check_status == 1,
            find_in_set(str(user_id), OaTicket.check_uids),
        )
        result = await db.execute(query)
        count = result.scalar()
        return count

    @classmethod
    async def ticket_get_payment_list(cls, db: AsyncSession, query_object: OaTicketPaymentPageQueryModel, data_scope_sql: ColumnElement,
                            is_page: bool = False) -> PageModel | list[list[dict[str, Any]]]:
        query = (select(OaTicketPayment,
                       OaTicket.code.label('ticket_code'),
                       OaTicket.invoice_title.label('invoice_title'),
                       OaTicket.open_time.label('open_time'),
                       func.coalesce(func.nullif(OaTicket.supplier_name, ''), OaCustomer.name).label('customer_name'),
                       SysDept.dept_name.label('dept_name'),
                       SysUser.nick_name.label('admin_name'),
                       )
                 .join(OaTicket, OaTicket.id == OaTicketPayment.ticket_id, isouter=True)
                 .join(OaCustomer, OaCustomer.id == OaTicket.supplier_id, isouter=True)
                 .join(SysDept, SysDept.dept_id == OaTicket.did, isouter=True)
                 .join(SysUser, SysUser.user_id == OaTicket.admin_id, isouter=True)
                 .where(
                    OaTicketPayment.status == 1,
                    OaTicketPayment.ticket_id == query_object.ticket_id if query_object.ticket_id else True,
                    OaTicket.invoice_type !=0 if query_object.tab == 0 else True,
                    OaTicket.invoice_type == 0 if query_object.tab == 1 else True,
                    OaTicket.admin_id == query_object.admin_id if query_object.admin_id else True,
                    # OaTicket.id == query_object.id if query_object.id else True,
                    # OaTicket.code.like(f'%{query_object.code}%') if query_object.code else True,
                    # OaTicket.invoice_title.like(f'%{query_object.invoice_title}%') if query_object.invoice_title else True,
                    # OaTicket.invoice_subject == query_object.invoice_subject if query_object.invoice_subject else True,
                    # OaTicket.invoice_type !=0 if query_object.is_ticket else True,
                    # OaTicket.invoice_type == query_object.invoice_type if query_object.invoice_type else True,
                    # OaTicket.id == query_object.id if query_object.id else True,
                    data_scope_sql
        )
                 .order_by(desc(OaTicketPayment.create_time)))
        # 分页查询
        page_list: PageModel | list[list[dict[str, Any]]] = await PageUtil.paginate_dict(
            db, query, query_object.page_num, query_object.page_size, is_page
        )
        return page_list

# ---------------------------------- 收票付款列表（抬头模糊搜索） ----------------------------------
    @classmethod
    def build_payment_conditions(cls, query_object: OaTicketPaymentPageQueryModel,
                                 data_scope_sql: ColumnElement) -> list:
        """构建付款列表/汇总/导出共用的查询条件"""
        conditions = [OaTicketPayment.status == 1]
        if query_object.check_status is not None:
            conditions.append(OaTicket.check_status == query_object.check_status)
        if query_object.invoice_title:
            conditions.append(OaTicket.invoice_title.like(f'%{query_object.invoice_title}%'))
        if data_scope_sql is not None:
            conditions.append(data_scope_sql)
        return conditions

    @classmethod
    def build_payment_query(cls, query_object: OaTicketPaymentPageQueryModel, data_scope_sql: ColumnElement):
        """构建付款列表/导出共用的查询语句"""
        conditions = cls.build_payment_conditions(query_object, data_scope_sql)
        query = (select(
            OaTicketPayment.id.label('id'),
            OaTicketPayment.amount.label('amount'),
            OaTicketPayment.pay_time.label('pay_time'),
            OaTicket.code.label('code'),
            OaTicket.invoice_title.label('invoice_title'),
            SysUser.nick_name.label('admin_name'),
            SysDept.dept_name.label('dept_name'),
            OaTicket.create_time.label('apply_time'),
            OaTicketPayment.remarks.label('remarks'),
        )
        .join(OaTicket, OaTicket.id == OaTicketPayment.ticket_id, isouter=True)
        .join(SysUser, SysUser.user_id == OaTicket.admin_id, isouter=True)
        .join(SysDept, SysDept.dept_id == OaTicket.did, isouter=True)
        .where(*conditions))
        return query.order_by(desc(OaTicketPayment.pay_time), desc(OaTicketPayment.id))

    @classmethod
    async def get_payment_list(cls, db: AsyncSession, query_object: OaTicketPaymentPageQueryModel,
                               data_scope_sql: ColumnElement, is_page: bool = True) -> PageModel | list[dict[str, Any]]:
        query = cls.build_payment_query(query_object, data_scope_sql)
        if not is_page:
            return (await db.execute(query)).mappings().all()

        total = (await db.execute(select(func.count()).select_from(query.subquery()))).scalar() or 0
        page_size = query_object.page_size
        rows = (await db.execute(
            query.offset((query_object.page_num - 1) * page_size).limit(page_size)
        )).mappings().all()
        return PageModel(
            rows=[dict(row) for row in rows],
            pageNum=query_object.page_num,
            pageSize=page_size,
            total=total,
            hasNext=((total + page_size - 1) // page_size) > query_object.page_num,
        )

    @classmethod
    async def get_payment_detail(cls, db: AsyncSession, id: int, data_scope_sql: ColumnElement):
        conditions = [OaTicketPayment.status == 1, OaTicketPayment.id == id]
        if data_scope_sql is not None:
            conditions.append(data_scope_sql)
        query = (select(
            OaTicketPayment.id.label('id'),
            OaTicketPayment.ticket_id.label('ticket_id'),
            OaTicketPayment.amount.label('amount'),
            OaTicketPayment.pay_time.label('pay_time'),
            OaTicket.code.label('code'),
            OaTicket.invoice_title.label('invoice_title'),
            SysUser.nick_name.label('admin_name'),
            SysDept.dept_name.label('dept_name'),
            OaTicket.create_time.label('apply_time'),
            OaTicketPayment.remarks.label('remarks'),
        )
        .join(OaTicket, OaTicket.id == OaTicketPayment.ticket_id, isouter=True)
        .join(SysUser, SysUser.user_id == OaTicket.admin_id, isouter=True)
        .join(SysDept, SysDept.dept_id == OaTicket.did, isouter=True)
        .where(*conditions))
        result = await db.execute(query)
        row = result.mappings().first()
        return dict(row) if row else None

    @classmethod
    async def get_payment_summary(cls, db: AsyncSession, query_object: OaTicketPaymentPageQueryModel,
                                  data_scope_sql: ColumnElement) -> dict[str, Any]:
        """按查询条件汇总付款数据：记录数、付款总额"""
        conditions = cls.build_payment_conditions(query_object, data_scope_sql)
        query = (select(
            func.count(OaTicketPayment.id).label('record_count'),
            func.coalesce(func.sum(OaTicketPayment.amount), 0).label('total_amount'),
        )
        .select_from(OaTicketPayment)
        .join(OaTicket, OaTicket.id == OaTicketPayment.ticket_id, isouter=True)
        .where(*conditions))
        result = await db.execute(query)
        row = result.mappings().first()
        return dict(row) if row else {'record_count': 0, 'total_amount': 0}
