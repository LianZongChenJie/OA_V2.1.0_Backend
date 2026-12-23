from collections.abc import Sequence
from datetime import datetime, time
from typing import Any

from sqlalchemy import ColumnElement, and_, delete, desc, func, or_, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_admin.entity.do.dept_do import SysDept
from module_admin.entity.do.menu_do import SysMenu
from module_admin.entity.do.post_do import SysPost
from module_admin.entity.do.role_do import SysRole, SysRoleMenu
from module_admin.entity.do.user_do import SysUser, SysUserPost, SysUserRole
from module_admin.entity.vo.user_vo import (
    UserModel,
    UserPageQueryModel,
    UserPostModel,
    UserRoleModel,
    UserRolePageQueryModel,
    UserRoleQueryModel,
)
from utils.page_util import PageUtil
from utils.sql_util import coerce_model_values, find_in_set


class UserDao:
    """
    用户管理模块数据库操作层
    """

    @classmethod
    async def get_user_by_name(cls, db: AsyncSession, user_name: str) -> SysUser | None:
        """
        根据用户名获取用户信息

        :param db: orm对象
        :param user_name: 用户名
        :return: 当前用户名的用户信息对象
        """
        query_user_info = (
            (
                await db.execute(
                    select(SysUser)
                    .where(SysUser.status == '0', SysUser.del_flag == '0', SysUser.user_name == user_name)
                    .order_by(desc(SysUser.create_time))
                    .distinct()
                )
            )
            .scalars()
            .first()
        )

        return query_user_info

    @classmethod
    async def get_user_by_info(cls, db: AsyncSession, user: UserModel) -> SysUser | None:
        """
        根据用户参数获取用户信息

        :param db: orm对象
        :param user: 用户参数
        :return: 当前用户参数的用户信息对象
        """
        query_user_info = (
            (
                await db.execute(
                    select(SysUser)
                    .where(
                        SysUser.del_flag == '0',
                        SysUser.user_name == user.user_name if user.user_name else True,
                        SysUser.phonenumber == user.phonenumber if user.phonenumber else True,
                        SysUser.email == user.email if user.email else True,
                    )
                    .order_by(desc(SysUser.create_time))
                    .distinct()
                )
            )
            .scalars()
            .first()
        )

        return query_user_info

    @classmethod
    async def get_user_by_id(cls, db: AsyncSession, user_id: int) -> dict[str, Any]:
        """
        根据user_id获取用户信息

        :param db: orm对象
        :param user_id: 用户id
        :return: 当前user_id的用户信息对象
        """
        query_user_basic_info = (
            (
                await db.execute(
                    select(SysUser)
                    .where(SysUser.status == '0', SysUser.del_flag == '0', SysUser.user_id == user_id)
                    .distinct()
                )
            )
            .scalars()
            .first()
        )
        query_user_dept_info = (
            (
                await db.execute(
                    select(SysDept)
                    .select_from(SysUser)
                    .where(SysUser.status == '0', SysUser.del_flag == '0', SysUser.user_id == user_id)
                    .join(
                        SysDept,
                        and_(SysUser.dept_id == SysDept.dept_id, SysDept.status == '0', SysDept.del_flag == '0'),
                    )
                    .distinct()
                )
            )
            .scalars()
            .first()
        )
        query_user_role_info = (
            (
                await db.execute(
                    select(SysRole)
                    .select_from(SysUser)
                    .where(SysUser.status == '0', SysUser.del_flag == '0', SysUser.user_id == user_id)
                    .join(SysUserRole, SysUser.user_id == SysUserRole.user_id, isouter=True)
                    .join(
                        SysRole,
                        and_(SysUserRole.role_id == SysRole.role_id, SysRole.status == '0', SysRole.del_flag == '0'),
                    )
                    .distinct()
                )
            )
            .scalars()
            .all()
        )
        query_user_post_info = (
            (
                await db.execute(
                    select(SysPost)
                    .select_from(SysUser)
                    .where(SysUser.status == '0', SysUser.del_flag == '0', SysUser.user_id == user_id)
                    .join(SysUserPost, SysUser.user_id == SysUserPost.user_id, isouter=True)
                    .join(SysPost, and_(SysUserPost.post_id == SysPost.post_id, SysPost.status == '0'))
                    .distinct()
                )
            )
            .scalars()
            .all()
        )
        role_id_list = [item.role_id for item in query_user_role_info]
        if 1 in role_id_list:
            query_user_menu_info = (
                (await db.execute(select(SysMenu).where(SysMenu.status == '0').distinct())).scalars().all()
            )
        else:
            query_user_menu_info = (
                (
                    await db.execute(
                        select(SysMenu)
                        .select_from(SysUser)
                        .where(SysUser.status == '0', SysUser.del_flag == '0', SysUser.user_id == user_id)
                        .join(SysUserRole, SysUser.user_id == SysUserRole.user_id, isouter=True)
                        .join(
                            SysRole,
                            and_(
                                SysUserRole.role_id == SysRole.role_id, SysRole.status == '0', SysRole.del_flag == '0'
                            ),
                            isouter=True,
                        )
                        .join(SysRoleMenu, SysRole.role_id == SysRoleMenu.role_id, isouter=True)
                        .join(SysMenu, and_(SysRoleMenu.menu_id == SysMenu.menu_id, SysMenu.status == '0'))
                        .order_by(SysMenu.order_num)
                        .distinct()
                    )
                )
                .scalars()
                .all()
            )

        results = {
            'user_basic_info': query_user_basic_info,
            'user_dept_info': query_user_dept_info,
            'user_role_info': query_user_role_info,
            'user_post_info': query_user_post_info,
            'user_menu_info': query_user_menu_info,
        }

        return results

    @classmethod
    async def get_user_detail_by_id(cls, db: AsyncSession, user_id: int) -> dict[str, Any]:
        """
        根据user_id获取用户详细信息

        :param db: orm对象
        :param user_id: 用户id
        :return: 当前user_id的用户信息对象
        """
        query_user_basic_info = (
            (await db.execute(select(SysUser).where(SysUser.del_flag == '0', SysUser.user_id == user_id).distinct()))
            .scalars()
            .first()
        )
        query_user_dept_info = (
            (
                await db.execute(
                    select(SysDept)
                    .select_from(SysUser)
                    .where(SysUser.del_flag == '0', SysUser.user_id == user_id)
                    .join(
                        SysDept,
                        and_(SysUser.dept_id == SysDept.dept_id, SysDept.status == '0', SysDept.del_flag == '0'),
                    )
                    .distinct()
                )
            )
            .scalars()
            .first()
        )
        query_user_role_info = (
            (
                await db.execute(
                    select(SysRole)
                    .select_from(SysUser)
                    .where(SysUser.del_flag == '0', SysUser.user_id == user_id)
                    .join(SysUserRole, SysUser.user_id == SysUserRole.user_id, isouter=True)
                    .join(
                        SysRole,
                        and_(SysUserRole.role_id == SysRole.role_id, SysRole.status == '0', SysRole.del_flag == '0'),
                    )
                    .distinct()
                )
            )
            .scalars()
            .all()
        )
        query_user_post_info = (
            (
                await db.execute(
                    select(SysPost)
                    .select_from(SysUser)
                    .where(SysUser.del_flag == '0', SysUser.user_id == user_id)
                    .join(SysUserPost, SysUser.user_id == SysUserPost.user_id, isouter=True)
                    .join(SysPost, and_(SysUserPost.post_id == SysPost.post_id, SysPost.status == '0'))
                    .distinct()
                )
            )
            .scalars()
            .all()
        )
        query_user_menu_info = (
            (
                await db.execute(
                    select(SysMenu)
                    .select_from(SysUser)
                    .where(SysUser.del_flag == '0', SysUser.user_id == user_id)
                    .join(SysUserRole, SysUser.user_id == SysUserRole.user_id, isouter=True)
                    .join(
                        SysRole,
                        and_(SysUserRole.role_id == SysRole.role_id, SysRole.status == '0', SysRole.del_flag == '0'),
                        isouter=True,
                    )
                    .join(SysRoleMenu, SysRole.role_id == SysRoleMenu.role_id, isouter=True)
                    .join(SysMenu, and_(SysRoleMenu.menu_id == SysMenu.menu_id, SysMenu.status == '0'))
                    .distinct()
                )
            )
            .scalars()
            .all()
        )
        results = {
            'user_basic_info': query_user_basic_info,
            'user_dept_info': query_user_dept_info,
            'user_role_info': query_user_role_info,
            'user_post_info': query_user_post_info,
            'user_menu_info': query_user_menu_info,
        }

        return results

    @classmethod
    async def get_user_list(
        cls, db: AsyncSession, query_object: UserPageQueryModel, data_scope_sql: ColumnElement, is_page: bool = False
    ) -> PageModel | list[list[dict[str, Any]]]:
        """
        根据查询参数获取用户列表信息

        :param db: orm对象
        :param query_object: 查询参数对象
        :param data_scope_sql: 数据权限对应的查询sql语句
        :param is_page: 是否开启分页
        :return: 用户列表信息对象
        """
        # PostgreSQL 严格分组：先为每个用户确定一个岗位，避免 GROUP BY 非聚合列
        one_post_subquery = (
            select(SysUserPost.user_id, func.min(SysUserPost.post_id).label('post_id'))
            .group_by(SysUserPost.user_id)
            .subquery('one_post')
        )
        query = (
            select(SysUser, SysDept, SysPost)
            .join(one_post_subquery, SysUser.user_id == one_post_subquery.c.user_id, isouter=True)
            .join(SysPost, one_post_subquery.c.post_id == SysPost.post_id, isouter=True)
            .where(
                SysUser.del_flag == '0',
                or_(
                    SysUser.dept_id == query_object.dept_id,
                    SysUser.dept_id.in_(
                        select(SysDept.dept_id).where(find_in_set(query_object.dept_id, SysDept.ancestors))
                    )
                )
                if query_object.dept_id
                else True,
                SysUser.user_id == query_object.user_id if query_object.user_id is not None else True,
                SysUser.user_name.like(f'%{query_object.user_name}%') if query_object.user_name else True,
                SysUser.nick_name.like(f'%{query_object.nick_name}%') if query_object.nick_name else True,
                SysUser.email.like(f'%{query_object.email}%') if query_object.email else True,
                SysUser.phonenumber.like(f'%{query_object.phonenumber}%') if query_object.phonenumber else True,
                SysUser.status == query_object.status if query_object.status else True,
                SysUser.sex == query_object.sex if query_object.sex else True,
                SysUser.city.like(f'%{query_object.city}%') if query_object.city else True,
                SysUser.city_id == query_object.city_id if query_object.city_id else True,
                SysUser.create_time.between(
                    datetime.combine(datetime.strptime(query_object.begin_time, '%Y-%m-%d'), time(00, 00, 00)),
                    datetime.combine(datetime.strptime(query_object.end_time, '%Y-%m-%d'), time(23, 59, 59)),
                )
                if query_object.begin_time and query_object.end_time
                else True,
                data_scope_sql,
            )
            .join(
                SysDept,
                and_(SysUser.dept_id == SysDept.dept_id, SysDept.status == '0', SysDept.del_flag == '0'),
                isouter=True,
            )
            .distinct()
        )
        # 动态排序
        order_field = getattr(SysUser, query_object.order_by, SysUser.create_time)
        if query_object.order_type == 'desc':
            query = query.order_by(order_field.desc())
        else:
            query = query.order_by(order_field.asc())
        user_list: PageModel | list[list[dict[str, Any]]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return user_list

    @classmethod
    async def add_user_dao(cls, db: AsyncSession, user: UserModel) -> SysUser:
        """
        新增用户数据库操作

        :param db: orm对象
        :param user: 用户对象
        :return: 新增校验结果
        """
        db_user = SysUser(**user.model_dump(exclude={'admin','is_leader'}))
        db.add(db_user)
        await db.flush()

        return db_user

    @classmethod
    async def edit_user_dao(cls, db: AsyncSession, user: dict) -> None:
        """
        编辑用户数据库操作

        :param db: orm对象
        :param user: 需要更新的用户字典
        :return: 编辑校验结果
        """
        await db.execute(update(SysUser), [coerce_model_values(SysUser, user)])

    @classmethod
    async def delete_user_dao(cls, db: AsyncSession, user: UserModel) -> None:
        """
        删除用户数据库操作

        :param db: orm对象
        :param user: 用户对象
        :return:
        """
        await db.execute(
            update(SysUser)
            .where(SysUser.user_id == user.user_id)
            .values(del_flag='2', update_by=user.update_by, update_time=user.update_time)
        )

    @classmethod
    async def get_user_role_allocated_list_by_user_id(
        cls, db: AsyncSession, query_object: UserRoleQueryModel
    ) -> Sequence[SysRole]:
        """
        根据用户id获取用户已分配的角色列表信息数据库操作

        :param db: orm对象
        :param query_object: 用户角色查询对象
        :return: 用户已分配的角色列表信息
        """
        allocated_role_list = (
            (
                await db.execute(
                    select(SysRole)
                    .where(
                        SysRole.del_flag == '0',
                        SysRole.role_id != 1,
                        SysRole.role_name == query_object.role_name if query_object.role_name else True,
                        SysRole.role_key == query_object.role_key if query_object.role_key else True,
                        SysRole.role_id.in_(
                            select(SysUserRole.role_id).where(SysUserRole.user_id == query_object.user_id)
                        ),
                    )
                    .distinct()
                )
            )
            .scalars()
            .all()
        )

        return allocated_role_list

    @classmethod
    async def get_user_role_allocated_list_by_role_id(
        cls,
        db: AsyncSession,
        query_object: UserRolePageQueryModel,
        data_scope_sql: ColumnElement,
        is_page: bool = False,
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据角色id获取已分配的用户列表信息

        :param db: orm对象
        :param query_object: 用户角色查询对象
        :param data_scope_sql: 数据权限对应的查询sql语句
        :param is_page: 是否开启分页
        :return: 角色已分配的用户列表信息
        """
        query = (
            select(SysUser)
            .join(SysDept, SysDept.dept_id == SysUser.dept_id, isouter=True)
            .join(SysUserRole, SysUserRole.user_id == SysUser.user_id, isouter=True)
            .join(SysRole, SysRole.role_id == SysUserRole.role_id, isouter=True)
            .where(
                SysUser.del_flag == '0',
                SysUser.user_name == query_object.user_name if query_object.user_name else True,
                SysUser.phonenumber == query_object.phonenumber if query_object.phonenumber else True,
                SysRole.role_id == query_object.role_id,
                data_scope_sql,
            )
            .distinct()
        )
        allocated_user_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return allocated_user_list

    @classmethod
    async def get_user_role_unallocated_list_by_role_id(
        cls,
        db: AsyncSession,
        query_object: UserRolePageQueryModel,
        data_scope_sql: ColumnElement,
        is_page: bool = False,
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据角色id获取未分配的用户列表信息

        :param db: orm对象
        :param query_object: 用户角色查询对象
        :param data_scope_sql: 数据权限对应的查询sql语句
        :param is_page: 是否开启分页
        :return: 角色未分配的用户列表信息
        """
        query = (
            select(SysUser)
            .join(SysDept, SysDept.dept_id == SysUser.dept_id, isouter=True)
            .join(SysUserRole, SysUserRole.user_id == SysUser.user_id, isouter=True)
            .join(SysRole, SysRole.role_id == SysUserRole.role_id, isouter=True)
            .where(
                SysUser.del_flag == '0',
                SysUser.user_name == query_object.user_name if query_object.user_name else True,
                SysUser.phonenumber == query_object.phonenumber if query_object.phonenumber else True,
                or_(SysRole.role_id != query_object.role_id, SysRole.role_id.is_(None)),
                ~SysUser.user_id.in_(
                    select(SysUser.user_id)
                    .select_from(SysUser)
                    .join(
                        SysUserRole,
                        and_(SysUserRole.user_id == SysUser.user_id, SysUserRole.role_id == query_object.role_id),
                    )
                ),
                data_scope_sql,
            )
            .distinct()
        )
        unallocated_user_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return unallocated_user_list

    @classmethod
    async def add_user_role_dao(cls, db: AsyncSession, user_role: UserRoleModel) -> None:
        """
        新增用户角色关联信息数据库操作

        :param db: orm对象
        :param user_role: 用户角色关联对象
        :return:
        """
        db_user_role = SysUserRole(**user_role.model_dump())
        db.add(db_user_role)

    @classmethod
    async def delete_user_role_dao(cls, db: AsyncSession, user_role: UserRoleModel) -> None:
        """
        删除用户角色关联信息数据库操作

        :param db: orm对象
        :param user_role: 用户角色关联对象
        :return:
        """
        await db.execute(delete(SysUserRole).where(SysUserRole.user_id.in_([user_role.user_id])))

    @classmethod
    async def delete_user_role_by_user_and_role_dao(cls, db: AsyncSession, user_role: UserRoleModel) -> None:
        """
        根据用户id及角色id删除用户角色关联信息数据库操作

        :param db: orm对象
        :param user_role: 用户角色关联对象
        :return:
        """
        await db.execute(
            delete(SysUserRole).where(
                SysUserRole.user_id == user_role.user_id if user_role.user_id else True,
                SysUserRole.role_id == user_role.role_id if user_role.role_id else True,
            )
        )

    @classmethod
    async def get_user_ids_by_role_id(cls, db: AsyncSession, role_id: int) -> list[int]:
        """
        根据角色id获取关联的用户id列表数据库操作

        :param db: orm对象
        :param role_id: 角色id
        :return: 用户id列表
        """
        result = await db.execute(select(SysUserRole.user_id).where(SysUserRole.role_id == role_id))

        return [row[0] for row in result.all()]

    @classmethod
    async def get_user_role_detail(cls, db: AsyncSession, user_role: UserRoleModel) -> SysUserRole | None:
        """
        根据用户角色关联获取用户角色关联详细信息

        :param db: orm对象
        :param user_role: 用户角色关联对象
        :return: 用户角色关联信息
        """
        user_role_info = (
            (
                await db.execute(
                    select(SysUserRole)
                    .where(SysUserRole.user_id == user_role.user_id, SysUserRole.role_id == user_role.role_id)
                    .distinct()
                )
            )
            .scalars()
            .first()
        )

        return user_role_info

    @classmethod
    async def add_user_post_dao(cls, db: AsyncSession, user_post: UserPostModel) -> None:
        """
        新增用户岗位关联信息数据库操作

        :param db: orm对象
        :param user_post: 用户岗位关联对象
        :return:
        """
        db_user_post = SysUserPost(**user_post.model_dump())
        db.add(db_user_post)

    @classmethod
    async def delete_user_post_dao(cls, db: AsyncSession, user_post: UserPostModel) -> None:
        """
        删除用户岗位关联信息数据库操作

        :param db: orm对象
        :param user_post: 用户岗位关联对象
        :return:
        """
        await db.execute(delete(SysUserPost).where(SysUserPost.user_id.in_([user_post.user_id])))

    @classmethod
    async def get_leader_ids_by_dept_id(cls, db: AsyncSession, dept_id: int) -> str | None:
        """
        根据部门id获取部门负责人用户ID

        :param db: orm对象
        :param dept_id: 部门id
        :return: 部门负责人用户ID，多个用逗号分隔
        """
        result = await db.execute(
            select(SysDept.leader_id).where(
                SysDept.dept_id == dept_id, SysDept.status == '0', SysDept.del_flag == '0'
            )
        )
        return result.scalars().first()

    @classmethod
    async def get_user_dept_info(cls, db: AsyncSession, dept_id: int) -> SysDept | None:
        dept_basic_info = (
            (
                await db.execute(
                    select(SysDept).where(SysDept.dept_id == dept_id, SysDept.status == '0', SysDept.del_flag == '0')
                )
            )
            .scalars()
            .first()
        )
        return dept_basic_info

    @classmethod
    async def get_user_by_post_id(cls, db: AsyncSession, post_id: int) -> list[int]:
        query = select(SysUser.user_id).join(SysUserPost, SysUserPost.user_id == SysUser.user_id).where(SysUserPost.post_id == post_id)
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def get_user_name_by_user_id(cls, db: AsyncSession, user_ids: list[int]):
        """
        根据用户岗位关联获取用户岗位关联详细信息

        :param db: orm对象
        :param user_ids: 用户岗位关联对象
        :return: 用户岗位关联信息
        """
        user_ids = [int(user_id) for user_id in user_ids if str(user_id).strip()]
        query = select(SysUser.user_name).where(SysUser.user_id.in_(user_ids))
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def get_nick_name_by_user_id(cls, db: AsyncSession, user_ids: list[int]):
        """
        根据用户岗位关联获取用户岗位关联详细信息

        :param db: orm对象
        :param user_ids: 用户岗位关联对象
        :return: 用户岗位关联信息
        """
        query = select(SysUser.nick_name).where(SysUser.user_id.in_(user_ids))
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def get_user_name_id_avatar_by_user_id(cls, db: AsyncSession, user_ids: list[int]):
        """
        根据用户岗位关联获取用户岗位关联详细信息

        :param db: orm对象
        :param user_ids: 用户岗位关联对象
        :return: 用户岗位关联信息
        """
        query = select(SysUser.user_name,SysUser.nick_name, SysUser.user_id, SysUser.avatar).where(SysUser.user_id.in_(user_ids))
        result = await db.execute(query)
        return result.mappings().all()

    @classmethod
    async def get_user_id_by_dept_id(cls, db: AsyncSession, dept_id: int):
        """
        根据部门id获取用户id列表

        :param db: orm对象
        :param dept_id: 用户部门id
        :return: 用户岗位关联信息
        """
        query = select(SysUser.user_id).where(SysUser.dept_id == dept_id, SysUser.del_flag == '0')
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def get_user_id_by_post_id(cls, db: AsyncSession, post_id: int):
        """
        根据部门id获取用户id列表

        :param db: orm对象
        :param post_id: 用户部门id
        :return: 用户岗位关联信息
        """
        query = select(SysUserPost.user_id).where(SysUserPost.post_id == post_id)
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def get_all_user_id(cls, db: AsyncSession):
        """
        获取所有未删除用户id

        :param db: orm对象
        :return: 用户岗位关联信息
        """
        query = select(SysUser.user_id).where(SysUser.del_flag != 2)
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def get_user_ids_by_dept_ids(
        cls, db: AsyncSession, dept_ids: list[int], include_children: bool = True
    ) -> list[int]:
        """根据部门ID列表获取有效用户ID列表，可选择包含子部门。"""
        if not dept_ids:
            return []

        conditions = [
            SysUser.del_flag == '0',
            SysUser.status == '0',
            or_(SysUser.admin_status.is_(None), SysUser.admin_status == 1),
        ]
        dept_conditions = []
        for dept_id in dept_ids:
            if include_children:
                child_dept_ids = select(SysDept.dept_id).where(
                    find_in_set(str(dept_id), SysDept.ancestors)
                )
                dept_conditions.append(
                    or_(SysUser.dept_id == dept_id, SysUser.dept_id.in_(child_dept_ids))
                )
            else:
                dept_conditions.append(SysUser.dept_id == dept_id)

        query = (
            select(SysUser.user_id)
            .where(*conditions, or_(*dept_conditions))
            .distinct()
        )
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def get_birthday_users_by_month(cls, db: AsyncSession, month: int) -> list[dict[str, Any]]:
        """查询生日月份匹配的在职员工，具体月份解析由 service 层完成。"""
        query = (
            select(
                SysUser.user_id,
                SysUser.nick_name,
                SysUser.dept_id,
                SysUser.birthday,
                SysUser.job_number,
                SysUser.avatar,
                SysDept.dept_name,
            )
            .join(SysDept, SysUser.dept_id == SysDept.dept_id, isouter=True)
            .where(
                SysUser.del_flag == '0',
                SysUser.status == '0',
                or_(SysUser.admin_status.is_(None), SysUser.admin_status == 1),
                SysUser.birthday.isnot(None),
                func.trim(SysUser.birthday) != '',
            )
            .order_by(SysUser.user_id)
        )
        result = await db.execute(query)
        return [dict(row) for row in result.mappings().all()]

    @classmethod
    async def get_all_birthday_wall_users(cls, db: AsyncSession) -> list[dict[str, Any]]:
        """查询生日墙所需的全部在职员工，包含未维护生日的员工。"""
        query = (
            select(
                SysUser.user_id,
                SysUser.nick_name,
                SysUser.dept_id,
                SysUser.birthday,
                SysUser.job_number,
                SysUser.avatar,
                SysDept.dept_name,
            )
            .join(SysDept, SysUser.dept_id == SysDept.dept_id, isouter=True)
            .where(
                SysUser.del_flag == '0',
                SysUser.status == '0',
                or_(SysUser.admin_status.is_(None), SysUser.admin_status == 1),
            )
            .order_by(SysUser.user_id)
        )
        result = await db.execute(query)
        return [dict(row) for row in result.mappings().all()]