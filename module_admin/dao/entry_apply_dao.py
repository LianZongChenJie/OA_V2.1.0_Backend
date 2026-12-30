from datetime import datetime
from typing import Any

from sqlalchemy import and_, desc, or_, select, update
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.orm import aliased
from sqlalchemy.sql import ColumnElement

from common.vo import PageModel
from module_admin.entity.do.basic_user_do import SysBasicUser
from module_admin.entity.do.dept_do import SysDept
from module_admin.entity.do.entry_apply_do import OaEntryApply
from module_admin.entity.do.post_do import SysPost
from module_admin.entity.do.user_do import SysUser
from module_admin.entity.vo.entry_apply_vo import EntryApplyBaseModel, EntryApplyPageQueryModel, EntryApplyQueryModel
from utils.cache_util import CacheUtil
from utils.page_util import PageUtil
from utils.sql_util import find_in_set, group_concat

# 审批字段统一由审批流程（/api/flow/submitCheck）维护，新增/编辑时不允许直接落库
APPROVAL_FIELDS = {
    'check_status',
    'check_flow_id',
    'check_step_sort',
    'check_uids',
    'check_last_uid',
    'check_history_uids',
    'check_copy_uids',
    'check_time',
}


class EntryApplyDao:
    """
    入职申请模块数据库操作层
    """

    @classmethod
    def _parse_time(cls, value: str, is_end: bool = False) -> int:
        """解析前端传入的时间字符串为秒级时间戳（兼容日期与日期时间两种格式）"""
        value = value.strip()
        try:
            if len(value) > 10:
                timestamp = int(datetime.strptime(value, '%Y-%m-%d %H:%M:%S').timestamp())
            else:
                timestamp = int(datetime.strptime(value, '%Y-%m-%d').timestamp())
                if is_end:
                    timestamp += 86399
            return timestamp
        except (ValueError, TypeError):
            return 0

    @classmethod
    def build_conditions(
        cls, query_object: EntryApplyQueryModel, data_scope_sql: ColumnElement | None, user_id: int
    ) -> list:
        """构建列表查询条件"""
        conditions = [OaEntryApply.delete_time == 0]

        if query_object.check_status is not None:
            conditions.append(OaEntryApply.check_status == query_object.check_status)

        if query_object.entry_did:
            conditions.append(OaEntryApply.entry_did == query_object.entry_did)

        if query_object.keywords:
            keyword = f'%{query_object.keywords.strip()}%'
            conditions.append(
                or_(
                    OaEntryApply.name.like(keyword),
                    OaEntryApply.mobile.like(keyword),
                    OaEntryApply.idcard.like(keyword),
                )
            )

        if query_object.begin_time:
            begin_time = cls._parse_time(query_object.begin_time)
            if begin_time:
                conditions.append(OaEntryApply.create_time >= begin_time)
        if query_object.end_time:
            end_time = cls._parse_time(query_object.end_time, is_end=True)
            if end_time:
                conditions.append(OaEntryApply.create_time <= end_time)

        # 页签：0 全部，1 我申请的，2 待我审批，3 我已审批，4 抄送我的
        # 审批相关页签按审批人/抄送人直接过滤，不再叠加数据权限，避免审批人看不到待办
        if query_object.tab == 0:
            # 全部：各页签条件的并集（我申请的 OR 待我审批 OR 我已审批 OR 抄送我的），超级管理员查看全部
            if CacheUtil.should_filter_by_owner(user_id):
                conditions.append(
                    or_(
                        OaEntryApply.admin_id == user_id,
                        and_(
                            OaEntryApply.check_status == 1,
                            find_in_set(str(user_id), OaEntryApply.check_uids),
                        ),
                        find_in_set(str(user_id), OaEntryApply.check_history_uids),
                        find_in_set(str(user_id), OaEntryApply.check_copy_uids),
                    )
                )
        elif query_object.tab == 1:
            conditions.append(OaEntryApply.admin_id == user_id)
        elif query_object.tab == 2:
            conditions.extend(
                [
                    OaEntryApply.check_status == 1,
                    find_in_set(str(user_id), OaEntryApply.check_uids),
                ]
            )
        elif query_object.tab == 3:
            conditions.append(find_in_set(str(user_id), OaEntryApply.check_history_uids))
        elif query_object.tab == 4:
            conditions.append(find_in_set(str(user_id), OaEntryApply.check_copy_uids))
        elif data_scope_sql is not None:
            conditions.append(data_scope_sql)

        return conditions

    @classmethod
    def build_list_query(
        cls, query_object: EntryApplyQueryModel, data_scope_sql: ColumnElement | None, user_id: int
    ):
        """构建列表/详情共用的查询语句（含关联名称）"""
        check_subq = (
            select(
                OaEntryApply.id.label('apply_id'),
                group_concat(SysUser.nick_name).label('check_names'),
            )
            .join(SysUser, find_in_set(SysUser.user_id, OaEntryApply.check_uids))
            .group_by(OaEntryApply.id)
            .subquery('entry_check_agg')
        )
        copy_subq = (
            select(
                OaEntryApply.id.label('apply_id'),
                group_concat(SysUser.nick_name).label('copy_names'),
            )
            .join(SysUser, find_in_set(SysUser.user_id, OaEntryApply.check_copy_uids))
            .group_by(OaEntryApply.id)
            .subquery('entry_copy_agg')
        )

        admin_user = aliased(SysUser, name='admin_user')
        pid_user = aliased(SysUser, name='pid_user')
        dept = aliased(SysDept, name='entry_dept')
        post = aliased(SysPost, name='sys_post')
        rank_user = aliased(SysBasicUser, name='entry_rank')
        staffing_user = aliased(SysBasicUser, name='entry_staffing')

        query = (
            select(
                OaEntryApply,
                admin_user.nick_name.label('admin_name'),
                pid_user.nick_name.label('pid_name'),
                dept.dept_name.label('dept_name'),
                post.post_name.label('position_title'),
                rank_user.title.label('position_rank_name'),
                staffing_user.title.label('staffing_name'),
                check_subq.c.check_names.label('check_name'),
                copy_subq.c.copy_names.label('check_copy_name'),
            )
            .join(admin_user, OaEntryApply.admin_id == admin_user.user_id, isouter=True)
            .join(pid_user, OaEntryApply.pid == pid_user.user_id, isouter=True)
            .join(dept, OaEntryApply.entry_did == dept.dept_id, isouter=True)
            .join(post, OaEntryApply.position_id == post.post_id, isouter=True)
            .join(rank_user, OaEntryApply.position_rank == rank_user.id, isouter=True)
            .join(staffing_user, OaEntryApply.staffing == staffing_user.id, isouter=True)
            .join(check_subq, OaEntryApply.id == check_subq.c.apply_id, isouter=True)
            .join(copy_subq, OaEntryApply.id == copy_subq.c.apply_id, isouter=True)
        )

        conditions = cls.build_conditions(query_object, data_scope_sql, user_id)
        return query.where(*conditions).order_by(desc(OaEntryApply.create_time), desc(OaEntryApply.id))

    @classmethod
    async def get_page_list(
        cls,
        db: AsyncSession,
        query_object: EntryApplyPageQueryModel,
        data_scope_sql: ColumnElement | None,
        user_id: int,
        is_page: bool = False,
    ) -> PageModel | list[list[dict[str, Any]]]:
        """获取入职申请分页列表"""
        query = cls.build_list_query(query_object, data_scope_sql, user_id)
        page_list: PageModel | list[list[dict[str, Any]]] = await PageUtil.paginate_dict(
            db, query, query_object.page_num, query_object.page_size, is_page
        )
        return page_list

    @classmethod
    async def get_info_dict(cls, db: AsyncSession, id: int):
        """获取入职申请详情（含关联名称）"""
        query = cls.build_list_query(EntryApplyQueryModel(), None, 0).where(OaEntryApply.id == id)
        result = await db.execute(query)
        return result.mappings().first()

    @classmethod
    async def get_info_by_id(cls, db: AsyncSession, id: int) -> OaEntryApply | None:
        """根据主键获取入职申请实体"""
        return await db.scalar(select(OaEntryApply).where(OaEntryApply.id == id))

    @classmethod
    def _to_column_values(cls, model: EntryApplyBaseModel, exclude: set[str], only_set: bool = False) -> dict[str, Any]:
        """
        过滤出数据表中真实存在的字段

        :param only_set: 为 True 时仅处理请求中显式传入的字段（更新场景），
                         显式传入的空值会写成 NULL；非空字段的 None 会被忽略
        """
        columns = {column.name: column for column in OaEntryApply.__table__.columns}
        data = model.model_dump(exclude_unset=True) if only_set else model.model_dump(exclude_none=True)
        values = {}
        for key, value in data.items():
            column = columns.get(key)
            if column is None or key in exclude:
                continue
            if value is None and not column.nullable:
                continue
            values[key] = value
        return values

    @classmethod
    async def add(cls, db: AsyncSession, model: EntryApplyBaseModel) -> OaEntryApply:
        """新增入职申请"""
        values = cls._to_column_values(
            model, {'id', 'create_time', 'update_time', 'delete_time'} | APPROVAL_FIELDS
        )
        db_model = OaEntryApply(**values, create_time=int(datetime.now().timestamp()))
        db.add(db_model)
        await db.flush()
        return db_model

    @classmethod
    async def update(cls, db: AsyncSession, model: EntryApplyBaseModel) -> int:
        """更新入职申请"""
        values = cls._to_column_values(model, {'id', 'create_time', 'delete_time'} | APPROVAL_FIELDS, only_set=True)
        values['update_time'] = int(datetime.now().timestamp())
        result = await db.execute(update(OaEntryApply).where(OaEntryApply.id == model.id).values(**values))
        return result.rowcount

    @classmethod
    async def confirm_entry_by_id(
        cls, db: AsyncSession, id: int, user_id: int, entry_did: int, position_id: int, entry_time: int
    ) -> int:
        """按入职申请ID将其标记为已确认入职，并回写入职员工用户ID、入职部门、入职岗位及入职时间"""
        result = await db.execute(
            update(OaEntryApply)
            .where(OaEntryApply.id == id, OaEntryApply.delete_time == 0)
            .values(
                confirm_status=1,
                user_id=user_id,
                entry_did=entry_did,
                position_id=position_id,
                entry_time=entry_time,
                update_time=int(datetime.now().timestamp()),
            )
        )
        return result.rowcount

    @classmethod
    async def del_by_id(cls, db: AsyncSession, id: int) -> int:
        """逻辑删除入职申请"""
        result = await db.execute(
            update(OaEntryApply).where(OaEntryApply.id == id).values(delete_time=int(datetime.now().timestamp()))
        )
        await db.commit()
        return result.rowcount
