from typing import Annotated

from fastapi import Path, Query, Request, Response
from pydantic_validation_decorator import ValidateFields
from sqlalchemy.ext.asyncio import AsyncSession

from common.annotation.log_annotation import Log
from common.aspect.db_seesion import DBSessionDependency
from common.aspect.interface_auth import UserInterfaceAuthDependency
from common.aspect.pre_auth import CurrentUserDependency, PreAuthDependency
from common.enums import BusinessType
from common.router import APIRouterPro
from common.vo import DataResponseModel, PageResponseModel, ResponseBaseModel
from module_admin.entity.vo.regulation_cate_vo import (
    AddRegulationCateModel,
    DeleteRegulationCateModel,
    EditRegulationCateModel,
    RegulationCateModel,
    RegulationCatePageQueryModel,
    RegulationCateTreeModel,
)
from module_admin.entity.vo.user_vo import CurrentUserModel
from module_admin.service.regulation_cate_service import RegulationCateService
from utils.log_util import logger
from utils.response_util import ResponseUtil

regulation_cate_controller = APIRouterPro(
    prefix='/system/regulationCate', order_num=34, tags=['系统管理 - 制度分类管理'], dependencies=[PreAuthDependency()]
)


@regulation_cate_controller.get(
    '/tree',
    summary='获取制度分类树接口',
    description='用于获取制度分类树形结构数据',
    response_model=DataResponseModel[list[RegulationCateTreeModel]],
    # dependencies=[UserInterfaceAuthDependency('system:regulationCate:list')],
)
async def get_system_regulation_cate_tree(
        request: Request,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        pid: Annotated[int | None, Query(description='父分类 ID，不传则返回根节点')] = None,
) -> Response:
    # 获取树形数据
    regulation_cate_tree_result = await RegulationCateService.get_regulation_cate_tree_services(query_db, pid)
    logger.info('获取成功')

    return ResponseUtil.success(data=regulation_cate_tree_result)


@regulation_cate_controller.get(
    '/list',
    summary='获取制度分类分页列表接口',
    description='用于获取制度分类分页列表',
    response_model=PageResponseModel[RegulationCateModel],
    # dependencies=[UserInterfaceAuthDependency('system:regulationCate:list')],
)
async def get_system_regulation_cate_list(
        request: Request,
        regulation_cate_page_query: Annotated[RegulationCatePageQueryModel, Query()],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    # 获取分页数据
    regulation_cate_page_query_result = await RegulationCateService.get_regulation_cate_list_services(
        query_db, regulation_cate_page_query, is_page=True
    )
    logger.info('获取成功')

    return ResponseUtil.success(model_content=regulation_cate_page_query_result)


@regulation_cate_controller.post(
    '',
    summary='新增制度分类接口',
    description='用于新增制度分类',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('system:regulationCate:add')],
)
@ValidateFields(validate_model='add_regulation_cate')
@Log(title='制度分类管理', business_type=BusinessType.INSERT)
async def add_system_regulation_cate(
        request: Request,
        add_regulation_cate: AddRegulationCateModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    add_regulation_cate.admin_id = current_user.user.user_id
    add_regulation_cate_result = await RegulationCateService.add_regulation_cate_services(
        request, query_db, add_regulation_cate
    )
    logger.info(add_regulation_cate_result.message)

    return ResponseUtil.success(msg=add_regulation_cate_result.message)


@regulation_cate_controller.put(
    '',
    summary='编辑制度分类接口',
    description='用于编辑制度分类',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('system:regulationCate:edit')],
)
@ValidateFields(validate_model='edit_regulation_cate')
@Log(title='制度分类管理', business_type=BusinessType.UPDATE)
async def edit_system_regulation_cate(
        request: Request,
        edit_regulation_cate: EditRegulationCateModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    edit_regulation_cate_result = await RegulationCateService.edit_regulation_cate_services(
        request, query_db, edit_regulation_cate
    )
    logger.info(edit_regulation_cate_result.message)

    return ResponseUtil.success(msg=edit_regulation_cate_result.message)


@regulation_cate_controller.delete(
    '/{id}',
    summary='删除制度分类接口',
    description='用于删除制度分类',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('system:regulationCate:remove')],
)
@Log(title='制度分类管理', business_type=BusinessType.DELETE)
async def delete_system_regulation_cate(
        request: Request,
        id: Annotated[int, Path(description='需要删除的分类 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    delete_regulation_cate = DeleteRegulationCateModel(id=id)
    delete_regulation_cate_result = await RegulationCateService.delete_regulation_cate_services(
        request, query_db, delete_regulation_cate
    )
    logger.info(delete_regulation_cate_result.message)

    return ResponseUtil.success(msg=delete_regulation_cate_result.message)


@regulation_cate_controller.put(
    '/set',
    summary='设置制度分类状态接口',
    description='用于设置制度分类状态（禁用/启用）',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('system:regulationCate:edit')],
)
@Log(title='制度分类管理', business_type=BusinessType.UPDATE)
async def set_system_regulation_cate_status(
        request: Request,
        set_regulation_cate: EditRegulationCateModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    set_regulation_cate_result = await RegulationCateService.set_regulation_cate_status_services(
        request, query_db, set_regulation_cate
    )
    logger.info(set_regulation_cate_result.message)

    return ResponseUtil.success(msg=set_regulation_cate_result.message)


@regulation_cate_controller.get(
    '/{id}',
    summary='获取制度分类详情接口',
    description='用于获取指定制度分类的详细信息',
    response_model=DataResponseModel[RegulationCateModel],
    dependencies=[UserInterfaceAuthDependency('system:regulationCate:query')],
)
async def query_detail_system_regulation_cate(
        request: Request,
        id: Annotated[int, Path(description='分类 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    detail_regulation_cate_result = await RegulationCateService.regulation_cate_detail_services(query_db, id)
    logger.info(f'获取 id 为{id}的信息成功')

    return ResponseUtil.success(data=detail_regulation_cate_result)
