from datetime import datetime
from typing import Any

from fastapi import Request
from sqlalchemy.ext.asyncio import AsyncSession

from common.constant import CommonConstant
from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_admin.dao.regulation_cate_dao import RegulationCateDao
from module_admin.entity.vo.regulation_cate_vo import (
    AddRegulationCateModel,
    DeleteRegulationCateModel,
    EditRegulationCateModel,
    RegulationCateModel,
    RegulationCatePageQueryModel,
    RegulationCateTreeModel,
)
from utils.common_util import CamelCaseUtil


class RegulationCateService:
    """
    制度分类管理服务层
    """

    @classmethod
    async def get_regulation_cate_list_services(
            cls, query_db: AsyncSession, query_object: RegulationCatePageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        获取制度分类列表信息 service

        :param query_db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 制度分类列表信息对象
        """
        regulation_cate_list_result = await RegulationCateDao.get_regulation_cate_list(query_db, query_object, is_page)

        return regulation_cate_list_result

    @classmethod
    async def get_regulation_cate_tree_services(
            cls, query_db: AsyncSession, pid: int | None = None
    ) -> list[dict[str, Any]]:
        """
        获取制度分类树信息 service

        :param query_db: orm 对象
        :param pid: 父分类 ID
                    - None: 返回完整树（所有根节点及其子树）
                    - 0: 返回所有根节点（pid=0）的完整子树
                    - 其他值: 返回指定 pid 下的完整子树（不包含 pid 以上的节点）
        :return: 制度分类树信息对象
        """
        # 获取所有分类数据
        all_categories = await RegulationCateDao.get_all_regulation_cate_list(query_db)

        if pid is None or pid == 0:
            # 返回完整树或根节点树
            tree_result = cls.list_to_tree(all_categories)
            return CamelCaseUtil.transform_result(tree_result)
        else:
            # 返回指定 pid 下的完整子树
            # 先获取该 pid 的所有子节点 ID（递归）
            all_child_ids = await cls.get_child_regulation_cate_ids(query_db, pid)

            # 过滤出只包含这些子节点的列表（不包括 pid 本身）
            filtered_categories = [item for item in all_categories if item['id'] in all_child_ids and item['id'] != pid]

            # 转换为树模型格式
            _regulation_cate_list = []
            for item in filtered_categories:
                cate_dict = item.copy()
                cate_dict['label'] = item.get('title')
                cate_dict['parentId'] = item.get('pid')
                _regulation_cate_list.append(RegulationCateTreeModel(**cate_dict))

            # 在这些节点中构建树形结构
            tree_result = cls.build_filtered_tree(_regulation_cate_list, pid)
            return CamelCaseUtil.transform_result(tree_result)

    @classmethod
    def list_to_tree(cls, regulation_cate_list: list[dict[str, Any]]) -> list[RegulationCateTreeModel]:
        """
        工具方法：根据分类列表信息生成树形嵌套数据

        :param regulation_cate_list: 分类列表信息
        :return: 分类树形嵌套数据
        """
        # 先创建基础模型列表，添加 label 和 parentId 字段用于构建树
        _regulation_cate_list = []
        for item in regulation_cate_list:
            cate_dict = item.copy()
            # 将 pid 转换为 parentId（驼峰命名）
            cate_dict['label'] = item.get('title')
            cate_dict['parentId'] = item.get('pid')
            _regulation_cate_list.append(RegulationCateTreeModel(**cate_dict))

        # 转成 id 为 key 的字典
        mapping: dict[int, RegulationCateTreeModel] = dict(
            zip([i.id for i in _regulation_cate_list], _regulation_cate_list, strict=False)
        )

        # 树容器
        container: list[RegulationCateTreeModel] = []

        for d in _regulation_cate_list:
            # 如果找不到父级项，则是根节点
            parent = mapping.get(d.parentId)
            if parent is None or d.parentId == 0:
                container.append(d)
            else:
                children: list[RegulationCateTreeModel] = parent.children
                if not children:
                    children = []
                children.append(d)
                parent.children = children

        return container

    @classmethod
    def build_filtered_tree(
            cls, node_list: list[RegulationCateTreeModel], root_pid: int
    ) -> list[RegulationCateTreeModel]:
        """
        工具方法：从过滤后的节点列表中构建树形结构

        :param node_list: 过滤后的节点列表
        :param root_pid: 根节点的 pid（用于确定哪些是顶层节点）
        :return: 树形结构列表
        """
        # 转成 id 为 key 的字典
        mapping: dict[int, RegulationCateTreeModel] = dict(
            zip([i.id for i in node_list], node_list, strict=False)
        )

        # 树容器
        container: list[RegulationCateTreeModel] = []

        for d in node_list:
            # 如果父节点不在当前列表中，或者父节点是 root_pid，则作为根节点
            parent = mapping.get(d.parentId) if d.parentId else None
            if parent is None or d.parentId == root_pid:
                container.append(d)
            else:
                children: list[RegulationCateTreeModel] = parent.children if parent.children else []
                if not children:
                    children = []
                children.append(d)
                parent.children = children

        return container

    @classmethod
    async def check_regulation_cate_title_unique_services(
            cls, query_db: AsyncSession, page_object: RegulationCateModel
    ) -> bool:
        """
        校验制度分类名称是否唯一 service（全局唯一）

        :param query_db: orm 对象
        :param page_object: 制度分类对象
        :return: 校验结果
        """
        # 只根据 title 查询，检测全局是否存在同名分类
        check_object = RegulationCateModel(title=page_object.title)
        regulation_cate = await RegulationCateDao.get_regulation_cate_detail_by_info(query_db, check_object)

        # 如果找到同名分类，且不是当前编辑的分类，则返回不唯一
        if regulation_cate:
            # 如果是新增操作（id 为空），直接返回不唯一
            if page_object.id is None:
                return CommonConstant.NOT_UNIQUE
            # 如果是编辑操作，检查找到的分类是否是当前编辑的分类
            if regulation_cate.id != page_object.id:
                return CommonConstant.NOT_UNIQUE

        return CommonConstant.UNIQUE

    @classmethod
    async def check_regulation_cate_parent_allowed(cls, query_db: AsyncSession, id: int, pid: int) -> bool:
        """
        检查父级分类是否允许设置（不能是本身或其子分类）

        :param query_db: orm 对象
        :param id: 当前分类 ID
        :param pid: 父分类 ID
        :return: 是否允许设置
        """
        if pid == 0:
            return True

        # 获取所有子分类 ID
        child_ids = await cls.get_child_regulation_cate_ids(query_db, id)
        if pid in child_ids or pid == id:
            return False
        return True

    @classmethod
    async def get_child_regulation_cate_ids(cls, query_db: AsyncSession, cate_id: int) -> list[int]:
        """
        递归获取所有子分类 ID

        :param query_db: orm 对象
        :param cate_id: 分类 ID
        :return: 子分类 ID 列表
        """
        child_ids = [cate_id]

        # 查询直接子分类
        all_categories = await RegulationCateDao.get_all_regulation_cate_list(query_db)
        direct_children = [item for item in all_categories if item.get('pid') == cate_id]

        for child in direct_children:
            child_id = child.get('id')
            if child_id and child_id not in child_ids:
                child_ids.append(child_id)
                # 递归获取子分类的子分类
                grandchild_ids = await cls.get_child_regulation_cate_ids(query_db, child_id)
                child_ids.extend(grandchild_ids)

        return child_ids

    @classmethod
    async def check_regulation_cate_parent_exists_services(cls, query_db: AsyncSession, pid: int) -> bool:
        """
        校验父级分类是否存在（pid 为 0 时表示根节点，直接通过）

        :param query_db: orm 对象
        :param pid: 父分类 ID
        :return: 父级分类是否存在
        """
        if not pid:
            return True

        parent = await RegulationCateDao.get_regulation_cate_detail_by_info(query_db, RegulationCateModel(id=pid))

        return parent is not None

    @classmethod
    async def add_regulation_cate_services(
            cls, request: Request, query_db: AsyncSession, page_object: AddRegulationCateModel
    ) -> CrudResponseModel:
        """
        新增制度分类信息 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 新增制度分类对象
        :return: 新增制度分类校验结果
        """
        # 去除标题前后空格
        if page_object.title:
            page_object.title = page_object.title.strip()

        if not await cls.check_regulation_cate_title_unique_services(query_db, page_object):
            raise ServiceException(message=f'新增分类{page_object.title}失败，分类名称已存在')

        if not await cls.check_regulation_cate_parent_exists_services(query_db, page_object.pid or 0):
            raise ServiceException(message=f'新增分类{page_object.title}失败，父级分类不存在')

        try:
            current_time = int(datetime.now().timestamp())
            add_regulation_cate = RegulationCateModel(
                title=page_object.title,
                pid=page_object.pid if page_object.pid is not None else 0,
                sort=page_object.sort if page_object.sort is not None else 0,
                desc=page_object.desc if page_object.desc is not None else '',
                status=page_object.status if page_object.status is not None else 1,
                admin_id=page_object.admin_id if page_object.admin_id is not None else 0,
                create_time=current_time,
                update_time=current_time
            )
            await RegulationCateDao.add_regulation_cate_dao(query_db, add_regulation_cate)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def edit_regulation_cate_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditRegulationCateModel
    ) -> CrudResponseModel:
        """
        编辑制度分类信息 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 编辑制度分类对象
        :return: 编辑制度分类校验结果
        """
        # 去除标题前后空格
        if page_object.title:
            page_object.title = page_object.title.strip()

        edit_regulation_cate = page_object.model_dump(exclude_unset=True)
        regulation_cate_info = await cls.regulation_cate_detail_services(query_db, page_object.id)

        if regulation_cate_info.id:
            if not await cls.check_regulation_cate_title_unique_services(query_db, page_object):
                raise ServiceException(message=f'修改分类{page_object.title}失败，分类名称已存在')

            # 检查父级分类是否存在
            if page_object.pid and not await cls.check_regulation_cate_parent_exists_services(
                query_db, page_object.pid
            ):
                raise ServiceException(message='父级分类不存在')

            # 检查父级分类是否合法
            if not await cls.check_regulation_cate_parent_allowed(query_db, page_object.id, page_object.pid or 0):
                raise ServiceException(message='父级分类不能是该分类本身或其子分类')

            try:
                edit_regulation_cate['update_time'] = int(datetime.now().timestamp())
                await RegulationCateDao.edit_regulation_cate_dao(query_db, edit_regulation_cate)
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='更新成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='分类不存在')

    @classmethod
    async def delete_regulation_cate_services(
            cls, request: Request, query_db: AsyncSession, page_object: DeleteRegulationCateModel
    ) -> CrudResponseModel:
        """
        删除制度分类信息 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 删除制度分类对象
        :return: 删除制度分类校验结果
        """
        if page_object.id:
            try:
                # 检查是否有子分类，存在时在提示中列出子分类名称
                child_list = await RegulationCateDao.get_regulation_cate_children_list(query_db, page_object.id)
                if child_list:
                    child_titles = '、'.join(child['title'] for child in child_list[:10])
                    if len(child_list) > 10:
                        child_titles = f'{child_titles} 等 {len(child_list)} 个'
                    raise ServiceException(message=f'该分类下还有子分类：{child_titles}，无法删除')

                regulation_cate = await cls.regulation_cate_detail_services(query_db, page_object.id)
                if not regulation_cate.id:
                    raise ServiceException(message='分类不存在')

                update_time = int(datetime.now().timestamp())
                await RegulationCateDao.delete_regulation_cate_dao(
                    query_db,
                    RegulationCateModel(id=page_object.id, update_time=update_time)
                )
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='删除成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='传入分类 id 为空')

    @classmethod
    async def set_regulation_cate_status_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditRegulationCateModel
    ) -> CrudResponseModel:
        """
        设置制度分类状态 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 设置制度分类状态对象
        :return: 设置制度分类状态校验结果
        """
        regulation_cate_info = await cls.regulation_cate_detail_services(query_db, page_object.id)

        if regulation_cate_info.id:
            try:
                update_time = int(datetime.now().timestamp())

                if page_object.status == 0:
                    await RegulationCateDao.disable_regulation_cate_dao(
                        query_db,
                        RegulationCateModel(id=page_object.id, update_time=update_time)
                    )
                elif page_object.status == 1:
                    await RegulationCateDao.enable_regulation_cate_dao(
                        query_db,
                        RegulationCateModel(id=page_object.id, update_time=update_time)
                    )

                await query_db.commit()
                return CrudResponseModel(is_success=True, message='操作成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='分类不存在')

    @classmethod
    async def regulation_cate_detail_services(cls, query_db: AsyncSession, regulation_cate_id: int) -> RegulationCateModel:
        """
        获取制度分类详细信息 service

        :param query_db: orm 对象
        :param regulation_cate_id: 分类 ID
        :return: 分类 ID 对应的信息
        """
        regulation_cate = await RegulationCateDao.get_regulation_cate_detail_by_id(query_db, regulation_cate_id)
        result = (
            RegulationCateModel(**CamelCaseUtil.transform_result(regulation_cate))
            if regulation_cate
            else RegulationCateModel()
        )

        return result
