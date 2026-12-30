from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy import select, update, desc
from sqlalchemy.orm import aliased
from sqlalchemy.sql import ColumnElement, func,or_
from common.vo import PageModel
from module_admin.entity.do.dept_do import SysDept
from module_admin.entity.do.user_do import SysUser
from module_finance.entity.do.loan_do import OaLoan
from utils.cache_util import CacheUtil
from utils.page_util import PageUtil
from utils.sql_util import find_in_set, group_concat
from module_finance.entity.vo.expense_vo import OaExpenseBaseModel, OaExpensePageQueryModel, \
    OaExpenseAttachmentAddModel
from module_finance.entity.do.expense_do import OaExpense, OaExpenseAttachment
from typing import Any
from datetime import datetime

class ExpenseDao:
    @classmethod
    def build_conditions(cls, query_object: OaExpensePageQueryModel, data_scope_sql: ColumnElement,
                         user_id: int) -> list:
        """构建列表/汇总/导出共用的查询条件"""
        conditions = []
        conditions.append(OaExpense.delete_time == 0)
        # 通用条件：审核状态
        if query_object.check_status is not None:
            conditions.append(OaExpense.check_status == query_object.check_status)
        # 报销人员
        if query_object.admin_id is not None:
            conditions.append(OaExpense.admin_id == query_object.admin_id)
        # 打款状态
        if query_object.pay_status is not None:
            conditions.append(OaExpense.pay_status == query_object.pay_status)

        # 根据不同的查询条件添加特定条件
        if query_object.admin_id:
            conditions.append(OaExpense.admin_id == query_object.admin_id)

        # 通用条件：审核时间范围
        if query_object.begin_time and query_object.end_time:
            start_timestamp = int(datetime.strptime(query_object.begin_time, "%Y-%m-%d %H:%M:%S").timestamp())
            end_timestamp = int(datetime.strptime(query_object.end_time, "%Y-%m-%d %H:%M:%S").timestamp())
            conditions.append(OaExpense.check_time.between(start_timestamp, end_timestamp))
        # 页签条件
        if query_object.tab == 0:
            # 全部：各页签条件的并集（我申请的 OR 待我审批 OR 我已审批 OR 抄送我的 OR 已打款的），超级管理员查看全部
            if CacheUtil.should_filter_by_owner(user_id):
                conditions.append(
                    or_(
                        OaExpense.admin_id == user_id,
                        find_in_set(user_id, OaExpense.check_uids),
                        find_in_set(user_id, OaExpense.check_history_uids),
                        find_in_set(user_id, OaExpense.check_copy_uids),
                        OaExpense.pay_status == 1
                    )
                )
        elif query_object.tab == 1:
            if CacheUtil.should_filter_by_owner(user_id):
                conditions.append(OaExpense.admin_id == user_id)
        elif query_object.tab == 2:
            conditions.append(find_in_set(user_id, OaExpense.check_uids))
        elif query_object.tab == 3:
            conditions.append(find_in_set(user_id, OaExpense.check_history_uids))
        elif query_object.tab == 4:
            conditions.append(find_in_set(user_id, OaExpense.check_copy_uids))
        elif query_object.tab == 5:
            conditions.append(OaExpense.pay_status == 1)

        elif query_object.check_uids:
            conditions.append(find_in_set(query_object.check_uids, OaExpense.check_uids))

        elif query_object.check_history_uids:
            conditions.append(
                find_in_set(query_object.check_history_uids, OaExpense.check_history_uids))

        elif query_object.check_copy_uids:
            conditions.append(find_in_set(query_object.check_copy_uids, OaExpense.check_copy_uids))

        elif query_object.check_status:
            conditions.append(OaExpense.check_status == query_object.check_status)

        else:
            # 没有特定条件时，使用 OR 组合
            or_conditions = []
            if query_object.admin_id:
                or_conditions.append(OaExpense.admin_id == query_object.admin_id)
            if query_object.check_uids:
                or_conditions.append(find_in_set(query_object.check_uids, OaExpense.check_uids))
            if query_object.check_copy_uids:
                or_conditions.append(
                    find_in_set(query_object.check_copy_uids, OaExpense.check_copy_uids))
            if query_object.check_history_uids:
                or_conditions.append(
                    find_in_set(query_object.check_history_uids, OaExpense.check_history_uids))

            if or_conditions:
                conditions.append(or_(*or_conditions))

        # 添加数据权限条件
        if data_scope_sql is not None:
            conditions.append(data_scope_sql)

        return conditions

    @classmethod
    def build_list_query(cls, query_object: OaExpensePageQueryModel, data_scope_sql: ColumnElement, user_id: int):
        """构建列表/导出共用的查询语句"""
        # 构建基础查询
        pay = aliased(SysUser, name='pay')
        admin = aliased(SysUser, name='admin')
        dept = aliased(SysDept, name='dept')
        check = aliased(SysUser, name='check')
        query = (select(OaExpense,
                        pay.nick_name.label('pay_name'),
                        admin.nick_name.label('admin_name'),
                        dept.dept_name.label('dept_name'),
                        group_concat(check.nick_name).label('check_name')
                        )
                 .join(pay, OaExpense.pay_admin_id == pay.user_id, isouter=True)
                 .join(admin, OaExpense.admin_id == admin.user_id, isouter=True)
                 .join(dept, OaExpense.did == dept.dept_id, isouter=True)
                 .join(check, find_in_set(check.user_id, OaExpense.check_uids), isouter=True))

        # 应用所有条件
        conditions = cls.build_conditions(query_object, data_scope_sql, user_id)
        query = query.where(*conditions).group_by(OaExpense.id, pay.user_id, admin.user_id, dept.dept_id)

        # 排序
        return query.order_by(desc(OaExpense.create_time))

    @classmethod
    async def get_page_list(cls, db: AsyncSession, query_object: OaExpensePageQueryModel,
                            data_scope_sql: ColumnElement, user_id: int,
                            is_page: bool = False) -> PageModel | list[list[dict[str, Any]]]:
        query = cls.build_list_query(query_object, data_scope_sql, user_id)

        # 分页查询
        page_list: PageModel | list[list[dict[str, Any]]] = await PageUtil.paginate_dict(
            db, query, query_object.page_num, query_object.page_size, is_page
        )
        return page_list

    @classmethod
    async def get_all_list(cls, db: AsyncSession, query_object: OaExpensePageQueryModel,
                           data_scope_sql: ColumnElement, user_id: int) -> list:
        """获取符合查询条件的全部报销数据（导出用）"""
        query = cls.build_list_query(query_object, data_scope_sql, user_id)
        result = await db.execute(query)
        return result.mappings().all()

    @classmethod
    async def get_summary(cls, db: AsyncSession, query_object: OaExpensePageQueryModel,
                          data_scope_sql: ColumnElement, user_id: int) -> dict[str, Any]:
        """按查询条件汇总：记录数、报销总额、已冲抵金额、需打款金额"""
        conditions = cls.build_conditions(query_object, data_scope_sql, user_id)
        query = (select(
            func.count(OaExpense.id).label('record_count'),
            func.coalesce(func.sum(OaExpense.cost), 0).label('total_cost'),
            func.coalesce(func.sum(OaExpense.balance_cost), 0).label('total_balance_cost'),
            func.coalesce(func.sum(OaExpense.pay_amount), 0).label('total_pay_amount'),
        ).select_from(OaExpense).where(*conditions))
        result = await db.execute(query)
        row = result.mappings().first()
        return dict(row) if row else {
            'record_count': 0, 'total_cost': 0, 'total_balance_cost': 0, 'total_pay_amount': 0
        }

    @classmethod
    async def add(cls, db: AsyncSession, model: OaExpenseBaseModel):
        db_model = OaExpense(**model.model_dump(exclude={"id", "create_time",'income_month', 'expense_time'}, exclude_none=True),
                                 create_time=model.create_time, income_month=model.income_month, expense_time=model.expense_time)
        if db_model.loan_id is None:
            db_model.loan_id = 0
        if db_model.project_id is None:
            db_model.project_id = 0
        db.add(db_model)
        await db.commit()
        await db.refresh(db_model)
        return db_model

    @classmethod
    async def update(cls, db: AsyncSession, model: OaExpenseBaseModel):
        result = await db.execute(
            update(OaExpense)
            .values(
                **model.model_dump(exclude={"id", "update_time",'income_month', 'expense_time','pay_time','project_id'}, exclude_none=True),
                update_time=model.update_time,  income_month=model.income_month, expense_time=model.expense_time,project_id=model.project_id,
            )
            .where(OaExpense.id == model.id)
        )
        await db.commit()
        return result.rowcount

    @classmethod
    async def update_by_entity(cls, db: AsyncSession, entity: OaExpense):
        result = await db.merge(entity)
        await db.commit()
        return result

    @classmethod
    async def get_info_by_id(cls, db: AsyncSession, id: int):
        pay = aliased(SysUser, name='pay')
        admin = aliased(SysUser, name='admin')
        dept = aliased(SysDept, name='dept')
        query = (select(OaExpense,
                        pay.nick_name.label('pay_name'),
                        admin.nick_name.label('admin_name'),
                        dept.dept_name.label('dept_name'),
                        OaLoan.cost.label('loan_cost'),
                        )
                 .join(pay, OaExpense.pay_admin_id == pay.user_id, isouter=True)
                 .join(admin, OaExpense.admin_id == admin.user_id, isouter=True)
                 .join(dept, OaExpense.did == dept.dept_id, isouter=True)
                 .join(OaLoan, OaExpense.loan_id == OaLoan.id, isouter=True)

    .where(
            OaExpense.id == id))
        info = await db.execute(query)
        return info.mappings().first()
    @classmethod
    async def del_by_id(cls, db: AsyncSession, id: int):
        result = await db.execute(update(OaExpense).values(delete_time=int(datetime.now().timestamp())).where(OaExpense.id == id))
        await db.commit()
        return result.rowcount

    @classmethod
    async def pay_expense(cls, db: AsyncSession, data: OaExpenseBaseModel, userId: int):
        try:
            result = await db.execute(
                update(OaExpense)
                .values(
                    pay_time=int(datetime.now().timestamp()),
                    pay_status=1,
                    pay_admin_id=userId,
                )
                .where(OaExpense.id == data.id)
            )
            await db.commit()
            return result.rowcount
        except Exception as e:
            await db.rollback()
            raise e
    @classmethod
    async def get_count(cls, query_db: AsyncSession, user_id: int):
        """
        获取首页我的报销数据统计信息
        """
        query = select(func.count()).select_from(OaExpense).where(
            OaExpense.admin_id == user_id, 
            OaExpense.delete_time == 0, 
            OaExpense.check_status != 3  # 排除审核不通过的
        )
        count = await query_db.execute(query)
        return count.scalar()

    @classmethod
    async def get_wait_check_count(cls, db: AsyncSession, user_id: int):
        """
        获取待审采报销数量

        :param db: orm 对象
        :param user_id: 用户 ID
        :return: 待审报销数量
        """
        query = select(func.count()).select_from(OaExpense).where(
            OaExpense.delete_time == 0,
            OaExpense.check_status == 1,
            find_in_set(str(user_id), OaExpense.check_uids),
        )
        result = await db.execute(query)
        count = result.scalar()
        return count

# ---------------------------------- 报销附件 ----------------------------------
    @classmethod
    async def get_attachment_list(cls, db: AsyncSession, expense_id: int) -> list[OaExpenseAttachment]:
        """根据报销ID获取附件列表"""
        query = (select(OaExpenseAttachment)
                 .where(
                    OaExpenseAttachment.expense_id == expense_id,
                    OaExpenseAttachment.delete_time == 0
                 )
                 .order_by(OaExpenseAttachment.sort, OaExpenseAttachment.id))
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def get_attachment_by_id(cls, db: AsyncSession, attachment_id: int):
        """根据附件ID获取附件"""
        query = select(OaExpenseAttachment).where(
            OaExpenseAttachment.id == attachment_id,
            OaExpenseAttachment.delete_time == 0
        )
        result = await db.execute(query)
        return result.scalars().first()

    @classmethod
    async def add_attachments(cls, db: AsyncSession, models: list[OaExpenseAttachmentAddModel]) -> list[int]:
        """批量新增报销附件"""
        now = int(datetime.now().timestamp())
        db_models = [
            OaExpenseAttachment(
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
        """批量软删除报销附件"""
        result = await db.execute(
            update(OaExpenseAttachment)
            .values(delete_time=int(datetime.now().timestamp()))
            .where(OaExpenseAttachment.id.in_(ids), OaExpenseAttachment.delete_time == 0)
        )
        return result.rowcount
