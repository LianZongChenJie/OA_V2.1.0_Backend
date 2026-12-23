"""
菜单权限 SQL 生成工具

扫描以 module_ 开头的业务模块目录下所有 Python 代码，收集接口中通过 UserInterfaceAuthDependency 声明的权限标识，
与 DB_CONFIG 指定的数据库 sys_menu 表中已存在的菜单（菜单/目录的 component 值、perms 值）比对，
把缺失的权限以 SQL 形式输出，不执行任何入库操作。
"""

import ast
from collections import OrderedDict
from datetime import datetime
from pathlib import Path
from typing import Any

import psycopg2
from loguru import logger
from psycopg2.extras import RealDictCursor

# 数据库连接配置（固定使用本地开发库，不读取环境配置）
# ============ 配置区 ============
# DB_CONFIG = {
#     "host": "211.149.169.81",
#     "port": 15432,
#     "dbname": "oa20_dev",
#     "user": "oa20_dev",
#     "password": "coqwfji32nvg82",
# }

# DB_CONFIG = {
#     "host": "211.149.169.81",
#     "port": 5432,
#     "dbname": "oa20",
#     "user": "oa20",
#     "password": "Jc6nD7e7hBsC3MyY",
# }

DB_CONFIG = {
    "host": "127.0.0.1",
    "port": 5432,
    "dbname": "oa20_dev",
    "user": "postgres",
    "password": "root",
}

# 创建时间、更新时间表达式（取当前时间并截断到秒，不含毫秒）
TIME_SQL = 'NOW()::timestamp(0)'

# sys_menu 插入语句使用的字段顺序（menu_id 为 bigserial 自增，不指定）
MENU_COLUMNS = (
    'menu_name',
    'parent_id',
    'order_num',
    'path',
    'component',
    'query',
    'route_name',
    'is_frame',
    'is_cache',
    'menu_type',
    'visible',
    'status',
    'perms',
    'icon',
    'create_by',
    'create_time',
    'update_by',
    'update_time',
    'remark',
)


class MenuPermissionUtil:
    """
    菜单权限工具类
    """

    # 项目根目录
    PROJECT_ROOT = Path(__file__).resolve().parent.parent

    # FastAPI 路由装饰器方法
    ROUTE_METHODS = frozenset({'get', 'post', 'put', 'delete', 'patch', 'head', 'options'})

    # 匹配已有菜单时权限分组最少保留的分段数量
    MIN_GROUP_SEGMENTS = 2

    # 权限标识最后一段（动作）对应的按钮名称
    ACTION_NAME_MAP = {
        'list': '列表',
        'query': '查询',
        'tree': '树列表',
        'detail': '详情',
        'add': '新增',
        'create': '新增',
        'edit': '修改',
        'update': '修改',
        'set': '设置',
        'remove': '删除',
        'del': '删除',
        'delete': '删除',
        'import': '导入',
        'export': '导出',
        'upload': '上传',
        'download': '下载',
        'rename': '重命名',
        'send': '发送',
        'read': '阅读',
        'restore': '恢复',
        'clear': '清空',
        'pay': '打款',
        'back': '归还',
        'return': '归还',
        'view': '查看',
        'audit': '审核',
        'approve': '审批',
        'submit': '提交',
        'cancel': '取消',
        'print': '打印',
        'copy': '复制',
        'move': '移动',
        'share': '分享',
        'save': '保存',
        'rush': '抢客',
        'to-trash': '移入垃圾箱',
        'mylist': '我的列表',
        'checklist': '待审列表',
        'copylist': '抄送列表',
        'changeStatus': '变更状态',
        'release': '发布',
        'interview': '面试',
        'entry': '入职',
        'recommend': '推荐',
    }

    @classmethod
    def collect_interface_perms(
        cls, project_root: str | Path | None = None, module_prefix: str = 'module_'
    ) -> list[dict[str, Any]]:
        """
        收集所有以 module_ 开头目录下代码中声明的接口权限标识

        :param project_root: 项目根目录，默认取当前工程根目录
        :param module_prefix: 业务模块目录名前缀
        :return: 接口权限记录列表，包含权限标识、模块、路由前缀、路由地址等信息
        """
        root = Path(project_root) if project_root else cls.PROJECT_ROOT
        records: list[dict[str, Any]] = []
        module_dirs = sorted(item for item in root.iterdir() if item.is_dir() and item.name.startswith(module_prefix))
        for module_dir in module_dirs:
            for file_path in sorted(module_dir.rglob('*.py')):
                try:
                    source = file_path.read_text(encoding='utf-8')
                    tree = ast.parse(source)
                except (SyntaxError, UnicodeDecodeError):
                    logger.warning(f'跳过无法解析的文件：{file_path}')
                    continue
                routers = cls._parse_router_info(tree)
                for node in ast.walk(tree):
                    if not isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)):
                        continue
                    for decorator in node.decorator_list:
                        records.extend(cls._parse_route_decorator(decorator, routers, module_dir.name, file_path, root))
        return records

    @classmethod
    def get_existing_menus(cls) -> list[dict[str, Any]]:
        """
        只读查询 sys_menu 表已存在的菜单数据

        :return: 菜单数据列表
        """
        sql = 'select menu_id, menu_name, parent_id, path, component, menu_type, perms from sys_menu order by menu_id'
        connection = psycopg2.connect(**DB_CONFIG, connect_timeout=10)
        try:
            with connection.cursor(cursor_factory=RealDictCursor) as cursor:
                cursor.execute(sql)
                return [dict(row) for row in cursor.fetchall()]
        finally:
            connection.close()

    @classmethod
    def generate_menu_sql(
        cls,
        existing_menus: list[dict[str, Any]] | None = None,
        project_root: str | Path | None = None,
    ) -> str:
        """
        生成已有菜单下缺失按钮权限的 SQL

        处理规则：
        1. 权限标识已存在于 sys_menu.perms，视为已配置，不再生成；
        2. 仅处理已有菜单：权限分组能匹配到 sys_menu 中已存在的菜单（按 perms 或 component）时，
           才生成菜单类型为按钮（F）的 SQL，按钮挂在该已有菜单下；
        3. 权限分组没有对应菜单的，不处理（不新增菜单）。
        menu_id 由 bigserial 自增生成，SQL 中不指定 menu_id。

        :param existing_menus: 已存在的菜单数据，未传时只读查询 sys_menu 表
        :param project_root: 项目根目录，默认取当前工程根目录
        :return: 生成的 SQL 语句
        """
        records = cls.collect_interface_perms(project_root)
        menus = existing_menus if existing_menus is not None else cls.get_existing_menus()

        existing_perms = {str(menu.get('perms') or '').strip() for menu in menus}
        menu_nodes = [menu for menu in menus if str(menu.get('menu_type') or '').upper() in {'M', 'C'}]

        groups: OrderedDict[str, list[dict[str, Any]]] = OrderedDict()
        for record in records:
            groups.setdefault(record['group'], []).append(record)

        blocks: list[dict[str, Any]] = []
        block_index: dict[str, dict[str, Any]] = {}
        generated_perms: list[str] = []
        for group, group_records in groups.items():
            perms = list(dict.fromkeys(record['perm'] for record in group_records))
            missing_perms = [perm for perm in perms if perm not in existing_perms]
            if not missing_perms:
                continue

            menu_row = cls._find_group_menu(group, perms, group_records, menu_nodes)
            # 不处理没有对应菜单的分组，只处理已有菜单下的按钮缺失
            if menu_row is None:
                continue
            key = f'menu-{menu_row["menu_id"]}'
            block = block_index.get(key)
            if block is None:
                block = {
                    'menu_row': menu_row,
                    'record': group_records[0],
                    'groups': [],
                    'button_rows': [],
                }
                block_index[key] = block
                blocks.append(block)
            block['groups'].append(group)

            summaries = {record['perm']: record['summary'] for record in group_records if record['summary']}
            parent_id = block['menu_row'].get('menu_id')
            for perm in missing_perms:
                if perm == block['menu_row'].get('perms'):
                    continue
                order_num = len(block['button_rows']) + 1
                block['button_rows'].append(cls._build_button_row(perm, parent_id, order_num, summaries.get(perm, '')))
                generated_perms.append(perm)
            existing_perms.update(perms)

        rendered = [cls._format_group_block(block) for block in blocks]
        header = cls._build_header(generated_perms, len(rendered))
        return '\n\n'.join([header, *rendered]) if rendered else f'{header}\n\n-- 未发现缺失的菜单权限'

    @classmethod
    def _parse_router_info(cls, tree: ast.Module) -> dict[str, dict[str, Any]]:
        """
        解析文件中定义的路由对象信息

        :param tree: 抽象语法树
        :return: 路由变量名与其前缀、标签的映射
        """
        routers: dict[str, dict[str, Any]] = {}
        for node in tree.body:
            if not isinstance(node, ast.Assign) or not isinstance(node.value, ast.Call):
                continue
            call = node.value
            func = call.func
            func_name = func.id if isinstance(func, ast.Name) else getattr(func, 'attr', '')
            if not func_name.endswith(('APIRouterPro', 'APIRouter')):
                continue
            info: dict[str, Any] = {'prefix': '', 'tags': []}
            for keyword in call.keywords:
                if keyword.arg == 'prefix' and isinstance(keyword.value, ast.Constant):
                    info['prefix'] = keyword.value.value or ''
                elif keyword.arg == 'tags' and isinstance(keyword.value, (ast.List, ast.Tuple)):
                    info['tags'] = [
                        item.value for item in keyword.value.elts if isinstance(item, ast.Constant) and item.value
                    ]
            for target in node.targets:
                if isinstance(target, ast.Name):
                    routers[target.id] = info
        return routers

    @classmethod
    def _parse_route_decorator(
        cls,
        decorator: ast.AST,
        routers: dict[str, dict[str, Any]],
        module_name: str,
        file_path: Path,
        root: Path,
    ) -> list[dict[str, Any]]:
        """
        解析路由装饰器中声明的接口权限

        :param decorator: 装饰器节点
        :param routers: 路由对象信息
        :param module_name: 模块目录名
        :param file_path: 文件路径
        :param root: 项目根目录
        :return: 接口权限记录列表
        """
        if not isinstance(decorator, ast.Call) or not isinstance(decorator.func, ast.Attribute):
            return []
        if decorator.func.attr not in cls.ROUTE_METHODS:
            return []
        router_info = cls._get_router_info(decorator.func.value, routers)
        prefix = router_info['prefix'].rstrip('/')
        summary = ''
        for keyword in decorator.keywords:
            if keyword.arg == 'summary' and isinstance(keyword.value, ast.Constant) and keyword.value.value:
                summary = str(keyword.value.value).strip()
        records: list[dict[str, Any]] = []
        for keyword in decorator.keywords:
            if keyword.arg != 'dependencies' or not isinstance(keyword.value, (ast.List, ast.Tuple)):
                continue
            for item in keyword.value.elts:
                if not isinstance(item, ast.Call):
                    continue
                item_func = item.func
                item_name = item_func.id if isinstance(item_func, ast.Name) else getattr(item_func, 'attr', '')
                if not item_name.endswith('UserInterfaceAuthDependency') or not item.args:
                    continue
                records.extend(
                    {
                        'perm': perm,
                        'group': cls.get_perm_group(perm),
                        'module': module_name,
                        'file': str(file_path.relative_to(root)),
                        'router_prefix': prefix,
                        'tags': router_info['tags'],
                        'tag_path': cls._split_tag_path(router_info['tags']),
                        'summary': summary,
                    }
                    for perm in cls._extract_perms(item.args[0])
                )
        return records

    @classmethod
    def _get_router_info(cls, node: ast.AST, routers: dict[str, dict[str, Any]]) -> dict[str, Any]:
        """
        获取装饰器所属的路由对象信息

        :param node: 装饰器调用的对象节点
        :param routers: 路由对象信息
        :return: 路由对象信息
        """
        if isinstance(node, ast.Name) and node.id in routers:
            return routers[node.id]
        return next(iter(routers.values()), {'prefix': '', 'tags': []})

    @classmethod
    def _extract_perms(cls, node: ast.AST) -> list[str]:
        """
        提取权限标识

        :param node: 权限标识节点，支持字符串或字符串列表
        :return: 权限标识列表
        """
        if isinstance(node, ast.Constant) and isinstance(node.value, str):
            return [node.value]
        if isinstance(node, (ast.List, ast.Tuple, ast.Set)):
            return [item.value for item in node.elts if isinstance(item, ast.Constant) and isinstance(item.value, str)]
        return []

    @classmethod
    def get_perm_group(cls, perm: str) -> str:
        """
        获取权限标识所属分组（去掉最后一段动作）

        :param perm: 权限标识
        :return: 权限分组
        """
        group, _, _action = perm.rpartition(':')
        return group or perm

    @classmethod
    def _find_group_menu(
        cls,
        group: str,
        perms: list[str],
        group_records: list[dict[str, Any]],
        menu_nodes: list[dict[str, Any]],
    ) -> dict[str, Any] | None:
        """
        查找权限分组对应的已有菜单

        :param group: 权限分组
        :param perms: 分组内的权限标识
        :param group_records: 分组内的权限记录
        :param menu_nodes: 已有的目录、菜单数据
        :return: 匹配到的菜单数据，未匹配到返回 None
        """
        segments = group.split(':')
        while len(segments) >= cls.MIN_GROUP_SEGMENTS:
            current_group = ':'.join(segments)
            list_perm = f'{current_group}:list'
            for menu in menu_nodes:
                if str(menu.get('perms') or '').strip() == list_perm:
                    return menu
            for menu in menu_nodes:
                if str(menu.get('perms') or '').strip() in perms:
                    return menu
            for menu in menu_nodes:
                menu_perm = str(menu.get('perms') or '').strip()
                if menu_perm.startswith(f'{current_group}:'):
                    return menu
            segments.pop()
        return cls._find_menu_by_tag_name(group_records, menu_nodes) or cls._find_menu_by_component(
            group_records, menu_nodes
        )

    @classmethod
    def _find_menu_by_tag_name(
        cls, group_records: list[dict[str, Any]], menu_nodes: list[dict[str, Any]]
    ) -> dict[str, Any] | None:
        """
        按 tags 层级最末一级的菜单名称匹配已有菜单

        :param group_records: 分组内的权限记录
        :param menu_nodes: 已有的目录、菜单数据
        :return: 匹配到的菜单数据，未匹配到返回 None
        """
        menu_name = ''.join(cls._get_menu_name(group_records[0]).split())
        if not menu_name:
            return None
        for menu in menu_nodes:
            if ''.join(str(menu.get('menu_name') or '').split()) == menu_name:
                return menu
        return None

    @classmethod
    def _find_menu_by_component(
        cls, group_records: list[dict[str, Any]], menu_nodes: list[dict[str, Any]]
    ) -> dict[str, Any] | None:
        """
        按路由前缀匹配已有菜单的组件路径

        :param group_records: 分组内的权限记录
        :param menu_nodes: 已有的目录、菜单数据
        :return: 匹配到的菜单数据，未匹配到返回 None
        """
        for record in group_records:
            route = record['router_prefix'].strip('/')
            if route.count('/') < 1:
                continue
            for menu in menu_nodes:
                component = str(menu.get('component') or '').strip()
                if component == f'{route}/index' or component.startswith(f'{route}/'):
                    return menu
        return None

    @classmethod
    def _build_button_row(cls, perm: str, parent_id: int | None, order_num: int, summary: str) -> dict[str, Any]:
        """
        构建新增按钮（F）的数据行

        :param perm: 权限标识
        :param parent_id: 父级菜单ID
        :param order_num: 显示顺序
        :param summary: 接口摘要，作为按钮名称
        :return: 按钮数据行
        """
        action = perm.rsplit(':', 1)[-1]
        return {
            'menu_name': summary or cls.ACTION_NAME_MAP.get(action.lower(), action),
            'parent_id': parent_id,
            'order_num': order_num,
            'path': '',
            'component': '',
            'query': '',
            'route_name': '',
            'is_frame': 1,
            'is_cache': 0,
            'menu_type': 'F',
            'visible': '0',
            'status': '0',
            'perms': perm,
            'icon': '#',
            'create_by': 'admin',
            'create_time': TIME_SQL,
            'update_by': 'admin',
            'update_time': TIME_SQL,
            'remark': '',
        }

    @classmethod
    def _split_tag_path(cls, tags: list[str]) -> list[str]:
        """
        拆分路由标签，标签以 - 分隔表示菜单层级

        :param tags: 路由标签
        :return: 按层级拆分的菜单名称，已移除所有空格
        """
        if not tags:
            return []
        text = ''.join(str(tags[0]).split())
        return [segment for segment in text.split('-') if segment]

    @classmethod
    def _get_menu_name(cls, record: dict[str, Any]) -> str:
        """
        根据路由标签获取菜单名称（取标签层级的最末一级）

        :param record: 权限记录
        :return: 菜单名称
        """
        tag_path = record.get('tag_path') or []
        if tag_path:
            return tag_path[-1].removesuffix('模块') or tag_path[-1]
        return record['router_prefix'].strip('/').split('/')[-1] or record['perm']

    @classmethod
    def _format_group_block(cls, block: dict[str, Any]) -> str:
        """
        按已有菜单格式化按钮插入语句

        :param block: 菜单块数据，包含已有菜单数据行、按钮数据行
        :return: SQL 语句
        """
        menu_row = block['menu_row']
        button_rows = block['button_rows']
        record = block['record']
        groups = '、'.join(block['groups'])
        header = f'-- ===== {record["module"]} / {groups}（{record["file"]}） ====='
        columns = ', '.join(MENU_COLUMNS)
        return '\n'.join(
            [
                header,
                f'-- 父级菜单：{menu_row["menu_name"]}（menu_id={menu_row["menu_id"]}）',
                f'INSERT INTO sys_menu ({columns})',
                'VALUES',
                ',\n'.join(cls._values_sql(row) for row in button_rows) + ';',
            ]
        )

    @classmethod
    def _values_sql(cls, row: dict[str, Any]) -> str:
        """
        格式化单行 VALUES 内容

        :param row: 数据行
        :return: VALUES 内容
        """
        return '(' + ', '.join(cls._sql_value(row.get(column)) for column in MENU_COLUMNS) + ')'

    @classmethod
    def _build_header(cls, perms: list[str], group_count: int) -> str:
        """
        构建 SQL 文件头注释

        :param perms: 生成按钮的权限标识
        :param group_count: 生成的菜单分组数量
        :return: 头部注释
        """
        lines = [
            f'-- 生成时间：{datetime.now().strftime("%Y-%m-%d %H:%M:%S")}',
            f'-- 缺失菜单或按钮的权限分组数量：{group_count}',
            f'-- 缺失按钮权限数量：{len(perms)}',
        ]
        lines.extend(f'-- {perm}' for perm in perms)
        return '\n'.join(lines)

    @classmethod
    def _sql_value(cls, value: Any) -> str:
        """
        SQL 值格式化

        :param value: 原始值
        :return: SQL 值文本
        """
        if value is None:
            return 'NULL'
        if isinstance(value, (int, float)):
            return str(value)
        if value == TIME_SQL:
            return value
        return "'" + str(value).replace("'", "''") + "'"


if __name__ == '__main__':
    print(MenuPermissionUtil.generate_menu_sql())
