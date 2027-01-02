from collections import defaultdict
from datetime import datetime

from sqlalchemy import insert, select, text
from sqlalchemy.ext.asyncio import AsyncSession

from module_admin.entity.do.dept_do import SysDept
from module_admin.entity.do.menu_do import SysMenu
from module_admin.entity.do.oa_admin_do import OaAdmin
from module_admin.entity.do.oa_admin_group_do import OaAdminGroup
from module_admin.entity.do.oa_admin_rule_do import OaAdminRule
from module_admin.entity.do.oa_position_group_do import OaPositionGroup
from module_admin.entity.do.role_do import SysRole, SysRoleMenu
from module_admin.entity.do.user_do import SysUser, SysUserRole
from utils.log_util import logger
from utils.pwd_util import PwdUtil

# ============ 数据库配置区（迁移脚本直接使用该配置，不读取 .env） ============
DB_CONFIG = {
    "host": "211.149.169.81",
    "port": 5432,
    "dbname": "oa20",
    "user": "oa20",
    "password": "Jc6nD7e7hBsC3MyY",
}

# DB_CONFIG = {
#     'host': '127.0.0.1',
#     'port': 5432,
#     # 'dbname': 'oa20_dev',
#     'dbname': 'oa20_dev_2711',
#     'user': 'postgres',
#     'password': 'root',
# }
# 是否输出 SQL 日志
DB_ECHO = False
# ================================


class AdminMigrateUtil:
    """
    旧系统数据（oa_admin 员工、oa_admin_group 权限组、oa_admin_rule 权限规则）迁移到当前系统
    （sys_user 用户、sys_role 角色、sys_role_menu 角色菜单、sys_user_role 用户角色）的工具类
    """

    DEFAULT_PASSWORD = '123456'
    ROLE_KEY_PREFIX = 'group_'
    # 旧菜单名与新菜单名不一致的别名映射
    MENU_NAME_ALIAS = {
        '企业员工': '员工管理',
        '部门架构': '部门管理',
        '岗位职称': '岗位管理',
        '消息模板': '消息模版',
        '招投标信息管理': '招投标管理',
        '中止合同': '终止合同',
    }
    # 旧操作节点标题 -> 新按钮名称关键词
    BUTTON_KEYWORDS = (
        (('新建/编辑', '新增/编辑', '新建', '新增', '添加编辑', '提交保存', '招投标信息增加和修改'), ('新增', '添加', '编辑')),
        (('删除', '删除附件', '删除附件分组', '删除备份数据'), ('删除',)),
        (('查看', '详情', '员工信息'), ('查看', '详情', '查询')),
        (('设置', '编辑', '编辑附件'), ('编辑', '设置')),
        (('重设密码',), ('重置密码', '密码')),
        (('导入', '模板导入'), ('导入',)),
        (('导出',), ('导出',)),
        (('模板下载', '下载备份数据'), ('下载',)),
        (('恢复', '还原'), ('恢复', '还原')),
    )

    @classmethod
    async def migrate_oa_admin_to_sys_user(
        cls, query_db: AsyncSession, default_password: str = DEFAULT_PASSWORD
    ) -> dict:
        """
        将旧系统员工表 oa_admin 的数据迁移到当前系统用户表 sys_user。

        迁移规则：
            - 以登录账号（oa_admin.username -> sys_user.user_name）判断是否已迁移，已存在的直接跳过；
            - 尽量沿用旧主键 id 作为 user_id（保持审批流等模块中的人员 id 引用不变），
              若该 id 已被其他账号占用则改用自增主键；
            - 旧系统密码为 md5 摘要，无法通过当前系统的 bcrypt 校验，统一重置为默认密码，
              且不写入 pwd_update_date，使登录后被提示修改初始密码；
            - 部门编码在 sys_dept 中存在时才写入 dept_id，避免出现无效部门引用。

        :param query_db: orm对象
        :param default_password: 迁移后使用的默认登录密码
        :return: 迁移结果统计
        """
        admins = (await query_db.execute(select(OaAdmin).order_by(OaAdmin.id))).scalars().all()
        exist_user_ids = set((await query_db.execute(select(SysUser.user_id))).scalars().all())
        exist_user_names = set((await query_db.execute(select(SysUser.user_name))).scalars().all())
        exist_dept_ids = set((await query_db.execute(select(SysDept.dept_id))).scalars().all())

        result = {
            'total': len(admins),
            'inserted': 0,
            'skipped': 0,
            'id_conflict': [],
            'failed': [],
        }
        password = PwdUtil.get_password_hash(default_password)
        for admin in admins:
            user_name = (admin.username or '').strip()
            if not user_name:
                result['failed'].append({'id': admin.id, 'reason': '登录账号为空'})
                continue
            if user_name in exist_user_names:
                result['skipped'] += 1
                continue
            keep_id = admin.id not in exist_user_ids
            user_data = cls._build_user_data(admin, user_name, password, exist_dept_ids, keep_id)
            try:
                async with query_db.begin_nested():
                    query_db.add(SysUser(**user_data))
            except Exception as e:
                result['failed'].append({'id': admin.id, 'user_name': user_name, 'reason': str(e)})
                logger.warning(f'oa_admin 迁移失败，id={admin.id}，账号={user_name}，原因：{e}')
                continue
            result['inserted'] += 1
            exist_user_names.add(user_name)
            if keep_id:
                exist_user_ids.add(admin.id)
            else:
                result['id_conflict'].append({'id': admin.id, 'user_name': user_name})
        await query_db.commit()
        await cls._sync_user_id_sequence(query_db)
        logger.info(
            f'oa_admin 迁移完成，总数：{result["total"]}，新增：{result["inserted"]}，'
            f'跳过：{result["skipped"]}，主键冲突改自增：{len(result["id_conflict"])}，失败：{len(result["failed"])}'
        )

        return result

    @classmethod
    def _build_user_data(
        cls,
        admin: OaAdmin,
        user_name: str,
        password: str,
        exist_dept_ids: set[int],
        keep_id: bool,
    ) -> dict:
        """
        将 oa_admin 记录转换为 sys_user 的字段字典

        :param admin: oa_admin 记录
        :param user_name: 登录账号
        :param password: 加密后的默认密码
        :param exist_dept_ids: 已存在的部门id集合
        :param keep_id: 是否沿用旧主键作为 user_id
        :return: sys_user 字段字典
        """
        user_data = {
            'dept_id': admin.did if admin.did in exist_dept_ids else None,
            'did': admin.did,
            'pid': admin.pid,
            'position_id': admin.position_id,
            'position_name': admin.position_name,
            'position_rank': admin.position_rank,
            'user_name': user_name,
            'nick_name': admin.name or admin.nickname or user_name,
            'user_type': cls._map_user_type(admin.type),
            'is_staff': admin.is_staff,
            'email': admin.email,
            'phonenumber': str(admin.mobile) if admin.mobile else '',
            'job_number': admin.job_number,
            'birthday': admin.birthday,
            'age': admin.age,
            'work_date': admin.work_date,
            'work_location': admin.work_location,
            'native_place': admin.native_place,
            'nation': admin.nation,
            'home_address': admin.home_address,
            'current_address': admin.current_address,
            'contact': admin.contact,
            'contact_mobile': admin.contact_mobile,
            'resident_type': admin.resident_type,
            'resident_place': admin.resident_place,
            'graduate_school': admin.graduate_school,
            'graduate_day': admin.graduate_day,
            'political': admin.political,
            'marital_status': admin.marital_status,
            'idcard': admin.idcard,
            'education': admin.education,
            'speciality': admin.speciality,
            'social_account': admin.social_account,
            'medical_account': admin.medical_account,
            'provident_account': admin.provident_account,
            'bank_account': admin.bank_account,
            'bank_info': admin.bank_info,
            'sex': cls._map_sex(admin.sex),
            'avatar': admin.thumb or '',
            'file_ids': admin.file_ids,
            'user_desc': admin.desc,
            'is_hide': admin.is_hide,
            'entry_time': admin.entry_time,
            'delete_time': admin.delete_time,
            'password': password,
            'status': '0' if admin.status == 1 else '1',
            'del_flag': '2' if (admin.delete_time or 0) > 0 else '0',
            'login_ip': admin.last_login_ip or '',
            'login_num': admin.login_num or 0,
            'is_lock': admin.is_lock or 0,
            'login_date': cls._to_datetime(admin.last_login_time),
            'create_by': 'oa_admin迁移',
            'create_time': cls._to_datetime(admin.create_time) or datetime.now(),
            'update_time': cls._to_datetime(admin.update_time) or datetime.now(),
            'auth_did': admin.auth_did,
            'auth_dids': admin.auth_dids,
            'son_dids': admin.son_dids,
            'admin_status': admin.status,
        }
        if keep_id:
            user_data['user_id'] = admin.id

        return user_data

    @classmethod
    def _map_user_type(cls, admin_type: int | None) -> str:
        """
        员工类型转换：oa_admin.type(0未设置,1正式,2试用,3实习) -> sys_user.user_type(字符串两位)

        :param admin_type: oa_admin 员工类型
        :return: sys_user 用户类型
        """
        return f'0{admin_type if admin_type is not None else 0}'

    @classmethod
    def _map_sex(cls, sex: int | None) -> str:
        """
        性别转换：oa_admin.sex(1男,2女) -> sys_user.sex(0男,1女,2未知)

        :param sex: oa_admin 性别
        :return: sys_user 性别
        """
        return {1: '0', 2: '1'}.get(sex, '2')

    @classmethod
    def _to_datetime(cls, timestamp: int | None) -> datetime | None:
        """
        秒级时间戳转换为 datetime

        :param timestamp: 秒级时间戳
        :return: datetime对象
        """
        if not timestamp or timestamp <= 0:
            return None

        return datetime.fromtimestamp(timestamp)

    @classmethod
    async def _sync_user_id_sequence(cls, query_db: AsyncSession) -> None:
        """
        PostgreSQL 下手动写入主键后同步 sys_user 序列，避免后续自增主键冲突

        :param query_db: orm对象
        :return: None
        """
        try:
            await query_db.execute(
                text(
                    "SELECT setval(pg_get_serial_sequence('sys_user', 'user_id'), "
                    'COALESCE((SELECT MAX(user_id) FROM sys_user), 1))'
                )
            )
            await query_db.commit()
        except Exception as e:
            await query_db.rollback()
            logger.warning(f'同步 sys_user 主键序列失败：{e}')

    @classmethod
    async def migrate_all(cls, query_db: AsyncSession, default_password: str = DEFAULT_PASSWORD) -> dict:
        """
        依次迁移用户、角色、角色菜单权限、用户角色关联

        :param query_db: orm对象
        :param default_password: 迁移后使用的默认登录密码
        :return: 各步骤迁移结果统计
        """
        user_result = await cls.migrate_oa_admin_to_sys_user(query_db, default_password)
        role_result = await cls.migrate_oa_admin_group_to_sys_role(query_db)
        role_menu_result = await cls.migrate_group_rules_to_role_menu(query_db)
        user_role_result = await cls.migrate_position_group_to_user_role(query_db)

        return {
            'user': user_result,
            'role': role_result,
            'role_menu': role_menu_result,
            'user_role': user_role_result,
        }

    @classmethod
    async def migrate_oa_admin_group_to_sys_role(cls, query_db: AsyncSession) -> dict:
        """
        将旧系统权限组 oa_admin_group 迁移到角色表 sys_role。

        迁移规则：
            - role_key 统一使用 group_{旧权限组id}，与已迁移角色保持一致的命名约定；
            - 已存在相同 role_key 的角色时跳过，避免重复创建。

        :param query_db: orm对象
        :return: 迁移结果统计
        """
        groups = (await query_db.execute(select(OaAdminGroup).order_by(OaAdminGroup.id))).scalars().all()
        roles = (await query_db.execute(select(SysRole))).scalars().all()
        role_by_key = cls._index_role_by_key(roles)

        result = {'total': len(groups), 'inserted': 0, 'restored': 0, 'existing': 0, 'failed': []}
        for group in groups:
            role_key = f'{cls.ROLE_KEY_PREFIX}{group.id}'
            exist_role = role_by_key.get(role_key)
            if exist_role is not None:
                result['existing'] += 1
                if exist_role.del_flag != '0':
                    # 复用被逻辑删除的角色，保证迁移后权限组可用
                    exist_role.del_flag = '0'
                    exist_role.update_by = 'oa_admin迁移'
                    exist_role.update_time = datetime.now()
                    result['restored'] += 1
                continue
            role_data = {
                'role_name': (group.title or '')[:30],
                'role_key': role_key,
                'role_sort': int(group.id),
                'data_scope': '1',
                'menu_check_strictly': 1,
                'dept_check_strictly': 1,
                'status': '0' if group.status == 1 else '1',
                'del_flag': '0',
                'create_by': 'oa_admin迁移',
                'create_time': cls._to_datetime(group.create_time) or datetime.now(),
                'update_by': 'oa_admin迁移',
                'update_time': cls._to_datetime(group.update_time) or datetime.now(),
                'remark': (group.desc or '')[:500],
            }
            try:
                async with query_db.begin_nested():
                    role = SysRole(**role_data)
                    query_db.add(role)
                role_by_key[role_key] = role
                result['inserted'] += 1
            except Exception as e:
                result['failed'].append({'id': group.id, 'title': group.title, 'reason': str(e)})
                logger.warning(f'oa_admin_group 迁移失败，id={group.id}，名称={group.title}，原因：{e}')
        await query_db.commit()
        logger.info(
            f'角色迁移完成，总数：{result["total"]}，新增：{result["inserted"]}，'
            f'已存在：{result["existing"]}（其中恢复：{result["restored"]}），失败：{len(result["failed"])}'
        )

        return result

    @classmethod
    async def migrate_group_rules_to_role_menu(cls, query_db: AsyncSession) -> dict:
        """
        将旧系统权限组的规则节点（oa_admin_group.rules）迁移到角色菜单表 sys_role_menu。

        迁移规则：
            - 旧规则中的菜单节点（menu=1）按名称与 sys_menu 的目录/菜单逐级匹配，菜单名有差异时走别名与包含匹配；
            - 旧规则中的操作节点（menu=2）在其所属菜单下按关键字匹配新系统的按钮权限；
            - 匹配到的菜单会补齐其所有上级菜单，保证迁移后菜单树可正常显示；
            - 已存在的角色菜单关联不重复写入，未匹配的规则统一在结果中返回。

        :param query_db: orm对象
        :return: 迁移结果统计
        """
        groups = (await query_db.execute(select(OaAdminGroup).order_by(OaAdminGroup.id))).scalars().all()
        old_rules = (await query_db.execute(select(OaAdminRule))).scalars().all()
        new_menus = (await query_db.execute(select(SysMenu))).scalars().all()
        roles = (await query_db.execute(select(SysRole))).scalars().all()
        role_by_key = cls._index_role_by_key(roles)
        menu_by_id = {menu.menu_id: menu for menu in new_menus}
        rule_menu_mapping, unmatched_rules = cls._build_rule_menu_mapping(old_rules, new_menus)
        exist_pairs = set((await query_db.execute(select(SysRoleMenu.role_id, SysRoleMenu.menu_id))).all())

        result = {
            'roles': 0,
            'inserted': 0,
            'not_migrated_roles': [],
            'failed': [],
            'unmatched_rules': unmatched_rules,
        }
        for group in groups:
            role = role_by_key.get(f'{cls.ROLE_KEY_PREFIX}{group.id}')
            if role is None:
                result['not_migrated_roles'].append({'id': group.id, 'title': group.title})
                continue
            rule_ids = [int(item) for item in (group.rules or '').split(',') if item.strip().isdigit()]
            menu_ids = cls._collect_role_menu_ids(rule_ids, rule_menu_mapping, menu_by_id)
            menu_rows = [
                {'role_id': role.role_id, 'menu_id': menu_id}
                for menu_id in sorted(menu_ids)
                if (role.role_id, menu_id) not in exist_pairs
            ]
            if not menu_rows:
                result['roles'] += 1
                continue
            try:
                async with query_db.begin_nested():
                    await query_db.execute(insert(SysRoleMenu), menu_rows)
                exist_pairs.update((row['role_id'], row['menu_id']) for row in menu_rows)
                result['inserted'] += len(menu_rows)
                result['roles'] += 1
            except Exception as e:
                result['failed'].append({'id': group.id, 'title': group.title, 'reason': str(e)})
                logger.warning(f'角色菜单迁移失败，权限组id={group.id}，名称={group.title}，原因：{e}')
        await query_db.commit()
        logger.info(
            f'角色菜单迁移完成，处理角色：{result["roles"]}，新增关联：{result["inserted"]}，'
            f'失败：{len(result["failed"])}，未匹配规则：{len(unmatched_rules)}'
        )

        return result

    @classmethod
    async def migrate_position_group_to_user_role(cls, query_db: AsyncSession) -> dict:
        """
        按旧系统"岗位 -> 权限组"的关系（oa_position_group）迁移用户角色关联 sys_user_role。

        迁移规则：
            - 员工通过 oa_admin.position_id 找到所属权限组，再按 role_key=group_{权限组id} 对应到新角色；
            - 用户按登录账号匹配 sys_user.user_name（兼容迁移时主键被改为自增的情况）；
            - 已存在的用户角色关联不重复写入。

        :param query_db: orm对象
        :return: 迁移结果统计
        """
        admins = (await query_db.execute(select(OaAdmin.id, OaAdmin.username, OaAdmin.position_id))).all()
        position_groups = (await query_db.execute(select(OaPositionGroup))).scalars().all()
        users = (await query_db.execute(select(SysUser.user_id, SysUser.user_name))).all()
        roles = (await query_db.execute(select(SysRole))).scalars().all()
        role_by_key = cls._index_role_by_key(roles)
        user_by_name = {row.user_name: row.user_id for row in users}
        group_ids_by_position = defaultdict(set)
        for item in position_groups:
            if item.pid and item.group_id:
                group_ids_by_position[item.pid].add(item.group_id)
        exist_pairs = set((await query_db.execute(select(SysUserRole.user_id, SysUserRole.role_id))).all())

        result = {
            'total': len(admins),
            'assigned': 0,
            'existing': 0,
            'skipped_no_position': [],
            'skipped_no_user': [],
            'skipped_no_role': [],
            'failed': [],
        }
        for admin in admins:
            group_ids = group_ids_by_position.get(admin.position_id)
            if not group_ids:
                result['skipped_no_position'].append({'id': admin.id, 'username': admin.username})
                continue
            user_id = user_by_name.get((admin.username or '').strip())
            if not user_id:
                result['skipped_no_user'].append({'id': admin.id, 'username': admin.username})
                continue
            role_ids = {
                role_by_key[f'{cls.ROLE_KEY_PREFIX}{group_id}'].role_id
                for group_id in group_ids
                if f'{cls.ROLE_KEY_PREFIX}{group_id}' in role_by_key
            }
            if not role_ids:
                result['skipped_no_role'].append({'id': admin.id, 'username': admin.username})
                continue
            user_role_rows = [
                {'user_id': user_id, 'role_id': role_id}
                for role_id in sorted(role_ids)
                if (user_id, role_id) not in exist_pairs
            ]
            if not user_role_rows:
                result['existing'] += 1
                continue
            try:
                async with query_db.begin_nested():
                    await query_db.execute(insert(SysUserRole), user_role_rows)
                exist_pairs.update((row['user_id'], row['role_id']) for row in user_role_rows)
                result['assigned'] += 1
            except Exception as e:
                result['failed'].append({'id': admin.id, 'username': admin.username, 'reason': str(e)})
                logger.warning(f'用户角色迁移失败，员工id={admin.id}，账号={admin.username}，原因：{e}')
        await query_db.commit()
        logger.info(
            f'用户角色迁移完成，员工总数：{result["total"]}，已分配：{result["assigned"]}，'
            f'已存在：{result["existing"]}，无岗位权限组：{len(result["skipped_no_position"])}，'
            f'无对应用户：{len(result["skipped_no_user"])}，失败：{len(result["failed"])}'
        )

        return result

    @classmethod
    def _index_role_by_key(cls, roles: list[SysRole]) -> dict[str, SysRole]:
        """
        按 role_key 建立角色索引，同一 role_key 存在多条记录时优先取未删除的角色

        :param roles: 角色列表
        :return: role_key 到角色的映射
        """
        role_by_key = {}
        for role in sorted(roles, key=lambda item: (item.del_flag != '0', item.role_id)):
            role_by_key.setdefault(role.role_key, role)

        return role_by_key

    @classmethod
    def _normalize_name(cls, name: str | None) -> str:
        """
        归一化名称：去除空格，便于旧规则与新菜单的名称比对

        :param name: 原始名称
        :return: 归一化后的名称
        """
        return (name or '').replace(' ', '').strip()

    @classmethod
    def _build_rule_menu_mapping(
        cls, old_rules: list[OaAdminRule], new_menus: list[SysMenu]
    ) -> tuple[dict[int, set[int]], list[dict]]:
        """
        构建旧规则节点与新菜单的映射关系

        :param old_rules: 旧系统权限规则列表
        :param new_menus: 新系统菜单列表
        :return: (旧规则id到新菜单id集合的映射, 未匹配的规则列表)
        """
        name_to_menu_id = {}
        buttons_by_parent = defaultdict(list)
        for menu in sorted(
            new_menus, key=lambda item: (item.menu_type not in ('M', 'C'), item.status != '0', item.menu_id)
        ):
            if menu.menu_type in ('M', 'C'):
                name_to_menu_id.setdefault(cls._normalize_name(menu.menu_name), menu.menu_id)
            elif menu.menu_type == 'F':
                buttons_by_parent[menu.parent_id].append(menu)

        rule_by_id = {rule.id: rule for rule in old_rules}
        rule_menu_mapping = {}
        unmatched_rules = []
        for rule in sorted(old_rules, key=lambda item: cls._rule_depth(item, rule_by_id)):
            title = cls._normalize_name(rule.title) or cls._normalize_name(rule.name)
            if rule.menu == 1:
                menu_id = cls._match_menu_id(title, name_to_menu_id)
                if menu_id is None:
                    unmatched_rules.append(
                        {'rule_id': rule.id, 'title': rule.title, 'node_type': '菜单', 'reason': '新系统无对应菜单'}
                    )
                    continue
                rule_menu_mapping[rule.id] = {menu_id}
                continue
            parent_menu_ids = rule_menu_mapping.get(rule.pid) or set()
            if not parent_menu_ids:
                unmatched_rules.append(
                    {'rule_id': rule.id, 'title': rule.title, 'node_type': '操作', 'reason': '所属菜单未匹配'}
                )
                continue
            keywords = cls._button_keywords(title)
            matched_menu_ids = {
                button.menu_id
                for parent_menu_id in parent_menu_ids
                for button in buttons_by_parent.get(parent_menu_id, ())
                if cls._is_button_matched(cls._normalize_name(button.menu_name), title, keywords)
            }
            if not matched_menu_ids:
                unmatched_rules.append(
                    {'rule_id': rule.id, 'title': rule.title, 'node_type': '操作', 'reason': '菜单下无对应按钮'}
                )
                continue
            rule_menu_mapping[rule.id] = matched_menu_ids

        return rule_menu_mapping, unmatched_rules

    @classmethod
    def _rule_depth(cls, rule: OaAdminRule, rule_by_id: dict[int, OaAdminRule]) -> int:
        """
        计算旧规则节点的层级，保证先处理父级再处理子级

        :param rule: 旧规则节点
        :param rule_by_id: 旧规则索引
        :return: 层级深度
        """
        depth = 0
        visited = {rule.id}
        current = rule
        while current.pid in rule_by_id and current.pid not in visited:
            visited.add(current.pid)
            current = rule_by_id[current.pid]
            depth += 1

        return depth

    @classmethod
    def _match_menu_id(cls, name: str, name_to_menu_id: dict[str, int]) -> int | None:
        """
        按名称匹配新菜单，支持别名与唯一的包含匹配

        :param name: 旧规则归一化后的名称
        :param name_to_menu_id: 新菜单名称到菜单id的映射
        :return: 匹配到的菜单id，未匹配返回None
        """
        if not name:
            return None
        alias_name = cls.MENU_NAME_ALIAS.get(name, name)
        if alias_name in name_to_menu_id:
            return name_to_menu_id[alias_name]
        candidates = {
            menu_id for menu_name, menu_id in name_to_menu_id.items() if name in menu_name or menu_name in name
        }

        return candidates.pop() if len(candidates) == 1 else None

    @classmethod
    def _button_keywords(cls, title: str) -> tuple[str, ...]:
        """
        取旧操作节点标题对应的新按钮名称关键词

        :param title: 旧操作节点归一化后的标题
        :return: 按钮名称关键词
        """
        for titles, keywords in cls.BUTTON_KEYWORDS:
            if title in titles:
                return keywords

        return ()

    @classmethod
    def _is_button_matched(cls, button_name: str, title: str, keywords: tuple[str, ...]) -> bool:
        """
        判断新按钮是否与旧操作节点匹配

        :param button_name: 新按钮归一化后的名称
        :param title: 旧操作节点归一化后的标题
        :param keywords: 按钮名称关键词
        :return: 是否匹配
        """
        if keywords:
            return any(keyword in button_name for keyword in keywords)

        return bool(title) and title in button_name

    @classmethod
    def _collect_role_menu_ids(
        cls, rule_ids: list[int], rule_menu_mapping: dict[int, set[int]], menu_by_id: dict[int, SysMenu]
    ) -> set[int]:
        """
        汇总权限组所授权限对应的菜单id，并补齐所有上级菜单

        :param rule_ids: 权限组规则id列表
        :param rule_menu_mapping: 旧规则id到新菜单id集合的映射
        :param menu_by_id: 新菜单索引
        :return: 菜单id集合
        """
        menu_ids = set()
        for rule_id in rule_ids:
            for menu_id in rule_menu_mapping.get(rule_id, ()):
                menu_ids.add(menu_id)
                parent_menu = menu_by_id.get(menu_id)
                while parent_menu is not None and parent_menu.parent_id and parent_menu.parent_id not in menu_ids:
                    menu_ids.add(parent_menu.parent_id)
                    parent_menu = menu_by_id.get(parent_menu.parent_id)

        return menu_ids


if __name__ == '__main__':
    import asyncio

    from sqlalchemy.ext.asyncio import async_sessionmaker, create_async_engine

    async def _run() -> None:
        engine = create_async_engine(
            f"postgresql+asyncpg://{DB_CONFIG['user']}:{DB_CONFIG['password']}@"
            f"{DB_CONFIG['host']}:{DB_CONFIG['port']}/{DB_CONFIG['dbname']}",
            echo=DB_ECHO,
        )
        async_session_local = async_sessionmaker(bind=engine, autocommit=False, autoflush=False)
        try:
            async with async_session_local() as session:
                migration_result = await AdminMigrateUtil.migrate_all(session)
                print(migration_result)
        finally:
            await engine.dispose()

    asyncio.run(_run())
