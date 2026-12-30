from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy import select, update, desc
from sqlalchemy.orm import aliased
from sqlalchemy.sql import ColumnElement, func,or_
from common.vo import PageModel
from module_admin.entity.do.dept_do import SysDept
from module_admin.entity.do.user_do import SysUser
from utils.cache_util import CacheUtil
from utils.page_util import PageUtil
from utils.sql_util import find_in_set, group_concat
from module_finance.entity.vo.loan_vo import OaLoanBaseModel, OaLoanPageQueryModel, OaLoanQueryModel
from module_finance.entity.do.loan_do import OaLoan
from module_finance.entity.do.expense_do import OaExpense
from module_basicdata.entity.do.public.flow_step_do import OaFlowStep
from module_basicdata.entity.do.public.enterprise_do import OaEnterprise
from typing import Any
from datetime import datetime

class LoanDao:
    @classmethod
    def build_conditions(cls, query_object: OaLoanQueryModel, data_scope_sql: ColumnElement,
                         user_id: int) -> list:
        """构建列表/汇总共用的查询条件"""
        conditions = []
        conditions.append(OaLoan.delete_time == 0)
        # 冲抵状态
        if query_object.balance_status is not None:
            conditions.append(OaLoan.balance_status == query_object.balance_status)
        # 借支类型
        if query_object.types is not None:
            conditions.append(OaLoan.types == query_object.types)

        # 打款状态
        if query_object.pay_status is not None:
            conditions.append(OaLoan.pay_status == query_object.pay_status)
        # 通用条件：审核状态
        if query_object.check_status is not None:
            conditions.append(OaLoan.check_status == query_object.check_status)

        if query_object.admin_id:
            conditions.append(OaLoan.admin_id == query_object.admin_id)

        # 通用条件：审核时间范围
        if query_object.begin_time and query_object.end_time:
            start_timestamp = int(datetime.strptime(query_object.begin_time, "%Y-%m-%d %H:%M:%S").timestamp())
            end_timestamp = int(datetime.strptime(query_object.end_time, "%Y-%m-%d %H:%M:%S").timestamp())
            conditions.append(OaLoan.check_time.between(start_timestamp, end_timestamp))

        if query_object.tab == 0:
            # 全部：各页签条件的并集（我申请的 OR 待我审批 OR 我已审批 OR 抄送我的 OR 已打款的），超级管理员查看全部
            if CacheUtil.should_filter_by_owner(user_id):
                conditions.append(
                    or_(
                        OaLoan.admin_id == user_id,
                        find_in_set(str(user_id), OaLoan.check_uids),
                        find_in_set(str(user_id), OaLoan.check_history_uids),
                        find_in_set(str(user_id), OaLoan.check_copy_uids),
                        OaLoan.pay_status == 1
                    )
                )
        elif query_object.tab == 1:
            if CacheUtil.should_filter_by_owner(user_id):
                conditions.append(OaLoan.admin_id == user_id)
        elif query_object.tab == 2:
            conditions.append(find_in_set(str(user_id), OaLoan.check_uids))
        elif query_object.tab == 3:
            conditions.append(find_in_set(str(user_id), OaLoan.check_history_uids))
        elif query_object.tab == 4:
            conditions.append(find_in_set(str(user_id), OaLoan.check_copy_uids))
        elif query_object.tab == 5:
            conditions.append(OaLoan.pay_status == 1)

        # 根据不同的查询条件添加特定条件

        elif query_object.check_uids:
            conditions.append(find_in_set(query_object.check_uids, OaLoan.check_uids))

        elif query_object.check_history_uids:
            conditions.append(
                find_in_set(query_object.check_history_uids, OaLoan.check_history_uids))

        elif query_object.check_copy_uids:
            conditions.append(find_in_set(query_object.check_copy_uids, OaLoan.check_copy_uids))
        elif query_object.check_status:
            conditions.append(OaLoan.check_status == query_object.check_status)

        else:
            # 没有特定条件时，使用 OR 组合
            or_conditions = []
            if query_object.admin_id:
                or_conditions.append(OaLoan.admin_id == query_object.admin_id)
            if query_object.check_uids:
                or_conditions.append(find_in_set(query_object.check_uids, OaLoan.check_uids))
            if query_object.check_copy_uids:
                or_conditions.append(
                    find_in_set(query_object.check_copy_uids, OaLoan.check_copy_uids))
            if query_object.check_history_uids:
                or_conditions.append(
                    find_in_set(query_object.check_history_uids, OaLoan.check_history_uids))

            if or_conditions:
                conditions.append(or_(*or_conditions))


        # 添加数据权限条件
        if data_scope_sql is not None:
            conditions.append(data_scope_sql)

        return conditions

    @classmethod
    def build_list_query(cls, query_object: OaLoanQueryModel, data_scope_sql: ColumnElement, user_id: int):
        """构建列表/导出共用的查询语句"""
        # 构建基础查询
        pay = aliased(SysUser, name='pay')
        admin = aliased(SysUser, name='admin')
        dept = aliased(SysDept, name='dept')
        check = aliased(SysUser, name='check')
        query = (select(OaLoan,
                        pay.nick_name.label('pay_name'),
                        admin.nick_name.label('admin_name'),
                        dept.dept_name.label('dept_name'),
                        group_concat(check.nick_name).label('check_name')
                        )
        .join(pay, OaLoan.pay_admin_id == pay.user_id, isouter=True)
        .join(admin, OaLoan.admin_id == admin.user_id, isouter=True)
         .join(dept, OaLoan.did == dept.dept_id, isouter=True)
         .join(check, find_in_set(check.user_id, OaLoan.check_uids), isouter=True)
         )

        # 应用查询条件
        conditions = cls.build_conditions(query_object, data_scope_sql, user_id)
        query = query.where(*conditions).group_by(OaLoan.id, pay.user_id, admin.user_id, dept.dept_id)

        # 排序
        return query.order_by(desc(OaLoan.create_time))

    @classmethod
    async def get_page_list(cls, db: AsyncSession, query_object: OaLoanPageQueryModel,
                            data_scope_sql: ColumnElement, user_id: int,
                            is_page: bool = False) -> PageModel | list[list[dict[str, Any]]]:
        query = cls.build_list_query(query_object, data_scope_sql, user_id)

        # 分页查询
        page_list: PageModel | list[list[dict[str, Any]]] = await PageUtil.paginate_dict(
            db, query, query_object.page_num, query_object.page_size, is_page
        )
        return page_list

    @classmethod
    async def get_all_list(cls, db: AsyncSession, query_object: OaLoanQueryModel,
                           data_scope_sql: ColumnElement, user_id: int) -> list:
        """获取符合查询条件的全部借支数据（导出用）"""
        query = cls.build_list_query(query_object, data_scope_sql, user_id)
        result = await db.execute(query)
        return result.mappings().all()

    @classmethod
    async def get_summary(cls, db: AsyncSession, query_object: OaLoanQueryModel,
                          data_scope_sql: ColumnElement, user_id: int) -> dict[str, Any]:
        """按查询条件汇总：记录数、借支总额、已冲抵金额"""
        conditions = cls.build_conditions(query_object, data_scope_sql, user_id)
        query = (select(
            func.count(OaLoan.id).label('total_count'),
            func.coalesce(func.sum(OaLoan.cost), 0).label('total_cost'),
            func.coalesce(func.sum(OaLoan.balance_cost), 0).label('total_balance_cost'),
        ).select_from(OaLoan).where(*conditions))
        result = await db.execute(query)
        row = result.mappings().first()
        return dict(row) if row else {'total_count': 0, 'total_cost': 0, 'total_balance_cost': 0}

    @classmethod
    async def add(cls, db: AsyncSession, model: OaLoanBaseModel):
        db_model = OaLoan(**model.model_dump(exclude={"id", "create_time",'loan_time', 'plan_time'}, exclude_none=True),
                                 create_time=model.create_time, loan_time=model.loan_time, plan_time=model.plan_time)
        db.add(db_model)
        await db.commit()
        await db.refresh(db_model)
        return db_model

    @classmethod
    async def update(cls, db: AsyncSession, model: OaLoanBaseModel):
        result = await db.execute(
            update(OaLoan)
            .values(
                **model.model_dump(exclude={"id", "update_time",'loan_time', 'plan_time'}, exclude_none=True), update_time=model.update_time, loan_time=model.loan_time, plan_time=model.plan_time
            )
            .where(OaLoan.id == model.id)
        )
        await db.commit()
        return result.rowcount

    @classmethod
    async def update_by_entity(cls,db:AsyncSession, entity:OaLoan):
        result = await db.merge(entity)
        await db.commit()
        return result

    @classmethod
    async def get_info_by_id(cls, db: AsyncSession, id: int):
        pay = aliased(SysUser, name='pay')
        admin = aliased(SysUser, name='admin')
        dept = aliased(SysDept, name='dept')
        query = (select(OaLoan,
                        pay.nick_name.label('pay_name'),
                        admin.nick_name.label('admin_name'),
                        dept.dept_name.label('dept_name'),
                        )
        .join(pay, OaLoan.pay_admin_id == pay.user_id, isouter=True)
        .join(admin, OaLoan.admin_id == admin.user_id, isouter=True)
         .join(dept, OaLoan.did == dept.dept_id, isouter=True)
        .where(
            OaLoan.id == id))
        info = await db.execute(query)
        return info.mappings().first()

    @classmethod
    async def get_offset_records(cls, db: AsyncSession, loan_id: int) -> list[dict[str, Any]]:
        """获取借支的冲抵记录（审核通过的报销单）"""
        query = (
            select(
                OaExpense.id,
                OaExpense.code,
                OaExpense.cost,
                OaExpense.balance_cost,
                OaExpense.pay_amount,
                OaExpense.expense_time,
                OaExpense.income_month,
            )
            .where(
                OaExpense.loan_id == loan_id,
                OaExpense.delete_time == 0,
                OaExpense.check_status == 2,
            )
            .order_by(desc(OaExpense.expense_time), desc(OaExpense.id))
        )
        result = await db.execute(query)
        return result.mappings().all()

    @classmethod
    async def get_flow_steps(cls, db: AsyncSession, action_id: int, flow_id: int) -> list[OaFlowStep]:
        """获取单据提交时生成的审批步骤"""
        if not flow_id:
            return []
        query = (
            select(OaFlowStep)
            .where(
                OaFlowStep.action_id == action_id,
                OaFlowStep.flow_id == flow_id,
                OaFlowStep.delete_time == 0,
            )
            .order_by(OaFlowStep.sort.asc())
        )
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def get_user_nick_names(cls, db: AsyncSession, user_ids: set[int]) -> dict[int, str]:
        """批量获取用户昵称"""
        if not user_ids:
            return {}
        query = select(SysUser.user_id, SysUser.nick_name).where(SysUser.user_id.in_(user_ids))
        result = await db.execute(query)
        return {row[0]: row[1] for row in result.all()}

    @classmethod
    async def get_enterprise_title(cls, db: AsyncSession, enterprise_id: int) -> str | None:
        """获取企业主体名称"""
        if not enterprise_id:
            return None
        query = select(OaEnterprise.title).where(OaEnterprise.id == enterprise_id)
        return await db.scalar(query)

    @classmethod
    async def del_by_id(cls, db: AsyncSession, id: int):
        result = await db.execute(update(OaLoan).values(delete_time=int(datetime.now().timestamp())).where(OaLoan.id == id))
        await db.commit()
        return result.rowcount

    @classmethod
    async def pay_loan(cls, db: AsyncSession, data: OaLoanBaseModel, userId: int):
        try:
            result = await db.execute(
                update(OaLoan)
                .values(
                    pay_time=int(datetime.now().timestamp()),
                    pay_status=1,
                    pay_admin_id=userId,
                )
                .where(OaLoan.id == data.id)
            )
            await db.commit()
            return result.rowcount
        except Exception as e:
            await db.rollback()
            raise e

    @classmethod
    async def back_loan(cls, db: AsyncSession, data: OaLoanBaseModel, userId: int):
        try:
            result = await db.execute(
                update(OaLoan)
                .values(
                    back_time=int(datetime.now().timestamp()),
                    back_status=1,
                    back_admin_id=userId,
                )
                .where(OaLoan.id == data.id)
            )
            await db.commit()
            return result.rowcount
        except Exception as e:
            await db.rollback()
            raise e
