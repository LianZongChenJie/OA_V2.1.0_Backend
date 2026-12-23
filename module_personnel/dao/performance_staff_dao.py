from typing import Any

from sqlalchemy import delete, func, or_, select, update
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.orm import aliased

from common.vo import PageModel
from module_admin.entity.do.dept_do import SysDept
from module_admin.entity.do.post_do import SysPost
from module_admin.entity.do.user_do import SysUser, SysUserPost
from module_personnel.entity.do.performance_staff_do import OaPerformanceStaff
from module_personnel.entity.do.performance_template_do import OaPerformanceTemplate
from module_personnel.entity.vo.performance_staff_vo import PerformanceStaffPageQueryModel
from utils.common_util import CamelCaseUtil
from utils.page_util import PageUtil
from utils.sql_util import find_in_set


class PerformanceStaffDao:
    """
    绩效人员模块数据库操作层
    """

    @classmethod
    def _build_staff_query(cls) -> Any:
        """
        构建绩效人员列表/详情基础查询（关联员工、部门、岗位、绩效模板）

        :return: 查询语句
        """
        # PostgreSQL 严格分组：先为每个用户确定一个岗位，避免 GROUP BY 非聚合列
        one_post_subquery = (
            select(SysUserPost.user_id, func.min(SysUserPost.post_id).label('post_id'))
            .group_by(SysUserPost.user_id)
            .subquery('one_post')
        )

        return (
            select(
                OaPerformanceStaff.id.label('id'),
                OaPerformanceStaff.admin_id.label('admin_id'),
                OaPerformanceStaff.tid.label('tid'),
                OaPerformanceStaff.kpi_collector_id.label('kpi_collector_id'),
                OaPerformanceStaff.kpi_collector_name.label('kpi_collector_name'),
                OaPerformanceStaff.behavior_evaluator_id.label('behavior_evaluator_id'),
                OaPerformanceStaff.behavior_evaluator_name.label('behavior_evaluator_name'),
                OaPerformanceStaff.adjust_collector_id.label('adjust_collector_id'),
                OaPerformanceStaff.adjust_collector_name.label('adjust_collector_name'),
                OaPerformanceStaff.admin_auditor_id.label('admin_auditor_id'),
                OaPerformanceStaff.admin_auditor_name.label('admin_auditor_name'),
                OaPerformanceStaff.remark.label('remark'),
                OaPerformanceStaff.create_by.label('create_by'),
                OaPerformanceStaff.create_time.label('create_time'),
                OaPerformanceStaff.update_time.label('update_time'),
                SysUser.user_name.label('user_name'),
                SysUser.nick_name.label('nick_name'),
                SysUser.job_number.label('job_number'),
                SysDept.dept_id.label('dept_id'),
                SysDept.dept_name.label('dept_name'),
                SysPost.post_name.label('post_name'),
                OaPerformanceTemplate.title.label('template_title'),
                OaPerformanceTemplate.score.label('score'),
                OaPerformanceTemplate.kpi_ratio.label('kpi_ratio'),
                OaPerformanceTemplate.behavior_ratio.label('behavior_ratio'),
            )
            .select_from(OaPerformanceStaff)
            .join(SysUser, OaPerformanceStaff.admin_id == SysUser.user_id, isouter=True)
            .join(SysDept, SysUser.dept_id == SysDept.dept_id, isouter=True)
            .join(one_post_subquery, SysUser.user_id == one_post_subquery.c.user_id, isouter=True)
            .join(SysPost, one_post_subquery.c.post_id == SysPost.post_id, isouter=True)
            .join(OaPerformanceTemplate, OaPerformanceStaff.tid == OaPerformanceTemplate.id, isouter=True)
        )

    @classmethod
    def _build_conditions(
            cls, query_object: PerformanceStaffPageQueryModel, data_scope_sql: Any = None
    ) -> list[Any]:
        """
        构建绩效人员查询条件

        :param query_object: 查询参数对象
        :param data_scope_sql: 数据权限对应的查询 sql 语句
        :return: 查询条件列表
        """
        conditions: list[Any] = []
        if query_object.dept_id:
            child_dept = aliased(SysDept)
            conditions.append(
                or_(
                    SysUser.dept_id == query_object.dept_id,
                    SysUser.dept_id.in_(
                        select(child_dept.dept_id).where(find_in_set(query_object.dept_id, child_dept.ancestors))
                    ),
                )
            )
        if query_object.tid:
            conditions.append(OaPerformanceStaff.tid == query_object.tid)
        if query_object.nick_name:
            conditions.append(SysUser.nick_name.like(f'%{query_object.nick_name}%'))
        if query_object.keywords:
            keyword = f'%{query_object.keywords}%'
            conditions.append(
                or_(
                    SysUser.nick_name.like(keyword),
                    SysUser.user_name.like(keyword),
                    SysUser.job_number.like(keyword),
                )
            )
        if data_scope_sql is not None:
            conditions.append(data_scope_sql)

        return conditions

    @classmethod
    async def get_staff_list(
            cls,
            db: AsyncSession,
            query_object: PerformanceStaffPageQueryModel,
            data_scope_sql: Any = None,
            is_page: bool = False,
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取绩效人员列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param data_scope_sql: 数据权限对应的查询 sql 语句
        :param is_page: 是否开启分页
        :return: 绩效人员列表信息对象
        """
        query = (
            cls._build_staff_query()
            .where(*cls._build_conditions(query_object, data_scope_sql))
            .order_by(OaPerformanceStaff.id.desc())
        )

        return await PageUtil.paginate(db, query, query_object.page_num, query_object.page_size, is_page)

    @classmethod
    async def get_staff_detail_by_id(cls, db: AsyncSession, staff_id: int) -> dict[str, Any] | None:
        """
        根据绩效人员 ID 获取详情（含员工、部门、岗位及绩效模板信息）

        :param db: orm 对象
        :param staff_id: 绩效人员 ID
        :return: 绩效人员信息
        """
        row = (await db.execute(cls._build_staff_query().where(OaPerformanceStaff.id == staff_id))).mappings().first()

        return CamelCaseUtil.transform_result(dict(row)) if row else None

    @classmethod
    async def get_staff_id_by_id(cls, db: AsyncSession, staff_id: int) -> int | None:
        """
        根据绩效人员 ID 获取记录 ID（用于校验记录是否存在）

        :param db: orm 对象
        :param staff_id: 绩效人员 ID
        :return: 绩效人员 ID
        """
        return (
            await db.execute(select(OaPerformanceStaff.id).where(OaPerformanceStaff.id == staff_id))
        ).scalar()

    @classmethod
    async def get_staff_id_by_admin_id(cls, db: AsyncSession, admin_id: int) -> int | None:
        """
        根据绩效员工 ID 获取绩效配置记录 ID（用于校验员工是否重复配置）

        :param db: orm 对象
        :param admin_id: 绩效员工 ID
        :return: 绩效人员 ID
        """
        return (
            await db.execute(select(OaPerformanceStaff.id).where(OaPerformanceStaff.admin_id == admin_id))
        ).scalar()

    @classmethod
    async def get_template_info(cls, db: AsyncSession, template_id: int) -> tuple[int, int] | None:
        """
        根据绩效模板 ID 获取模板 ID 与状态

        :param db: orm 对象
        :param template_id: 绩效模板 ID
        :return: (绩效模板 ID, 状态)
        """
        row = (
            await db.execute(
                select(OaPerformanceTemplate.id, OaPerformanceTemplate.status).where(
                    OaPerformanceTemplate.id == template_id
                )
            )
        ).first()

        return (row[0], row[1]) if row else None

    @classmethod
    async def get_template_options(cls, db: AsyncSession) -> list[dict[str, Any]]:
        """
        获取可关联的绩效模板选项（仅启用状态）

        :param db: orm 对象
        :return: 绩效模板选项列表
        """
        rows = (
            await db.execute(
                select(
                    OaPerformanceTemplate.id.label('id'),
                    OaPerformanceTemplate.title.label('title'),
                    OaPerformanceTemplate.score.label('score'),
                    OaPerformanceTemplate.kpi_ratio.label('kpi_ratio'),
                    OaPerformanceTemplate.behavior_ratio.label('behavior_ratio'),
                )
                .where(OaPerformanceTemplate.status == 1)
                .order_by(OaPerformanceTemplate.id.desc())
            )
        ).mappings().all()

        return [CamelCaseUtil.transform_result(dict(row)) for row in rows]

    @classmethod
    async def get_user_nick_name_map(cls, db: AsyncSession, user_ids: list[int]) -> dict[int, str]:
        """
        批量获取用户姓名（用于保存各环节负责人姓名）

        :param db: orm 对象
        :param user_ids: 用户 ID 列表
        :return: 用户 ID 与姓名映射
        """
        if not user_ids:
            return {}

        rows = (
            await db.execute(select(SysUser.user_id, SysUser.nick_name).where(SysUser.user_id.in_(user_ids)))
        ).all()

        return {row[0]: row[1] for row in rows}

    @classmethod
    async def get_user_options(
            cls, db: AsyncSession, keywords: str | None = None, exclude_configured: bool = False
    ) -> list[dict[str, Any]]:
        """
        获取人员选项列表（绩效员工及各环节负责人下拉数据）

        :param db: orm 对象
        :param keywords: 关键字（姓名/账号/员工编号）
        :param exclude_configured: 是否排除已配置绩效的员工
        :return: 人员选项列表
        """
        one_post_subquery = (
            select(SysUserPost.user_id, func.min(SysUserPost.post_id).label('post_id'))
            .group_by(SysUserPost.user_id)
            .subquery('one_post')
        )
        query = (
            select(
                SysUser.user_id.label('user_id'),
                SysUser.user_name.label('user_name'),
                SysUser.nick_name.label('nick_name'),
                SysUser.job_number.label('job_number'),
                SysDept.dept_id.label('dept_id'),
                SysDept.dept_name.label('dept_name'),
                SysPost.post_name.label('post_name'),
            )
            .select_from(SysUser)
            .join(SysDept, SysUser.dept_id == SysDept.dept_id, isouter=True)
            .join(one_post_subquery, SysUser.user_id == one_post_subquery.c.user_id, isouter=True)
            .join(SysPost, one_post_subquery.c.post_id == SysPost.post_id, isouter=True)
            .where(
                SysUser.del_flag == '0',
                SysUser.status == '0',
                SysUser.user_id.notin_(select(OaPerformanceStaff.admin_id)) if exclude_configured else True,
            )
            .order_by(SysUser.user_id.asc())
        )
        if keywords:
            keyword = f'%{keywords}%'
            query = query.where(
                or_(
                    SysUser.nick_name.like(keyword),
                    SysUser.user_name.like(keyword),
                    SysUser.job_number.like(keyword),
                )
            )
        rows = (await db.execute(query)).mappings().all()

        return [CamelCaseUtil.transform_result(dict(row)) for row in rows]

    @classmethod
    async def add_staff_dao(cls, db: AsyncSession, staff: dict[str, Any]) -> OaPerformanceStaff:
        """
        新增绩效人员数据库操作

        :param db: orm 对象
        :param staff: 绩效人员数据字典
        :return: 新增的绩效人员实体对象
        """
        db_staff = OaPerformanceStaff(**staff)
        db.add(db_staff)
        await db.flush()

        return db_staff

    @classmethod
    async def edit_staff_dao(cls, db: AsyncSession, staff: dict[str, Any]) -> None:
        """
        编辑绩效人员数据库操作

        :param db: orm 对象
        :param staff: 需要更新的绩效人员数据字典（含 id）
        :return:
        """
        staff_id = staff.pop('id', None)
        await db.execute(update(OaPerformanceStaff).where(OaPerformanceStaff.id == staff_id).values(**staff))

    @classmethod
    async def delete_staff_dao(cls, db: AsyncSession, staff_ids: list[int]) -> None:
        """
        删除绩效人员数据库操作

        :param db: orm 对象
        :param staff_ids: 需要删除的绩效人员 ID 列表
        :return:
        """
        if not staff_ids:
            return

        await db.execute(delete(OaPerformanceStaff).where(OaPerformanceStaff.id.in_(staff_ids)))
