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
from module_admin.entity.vo.doc_num_rule_vo import (
    AddDocNumRuleModel,
    DeleteDocNumRuleModel,
    DocNumRuleModel,
    DocNumRuleNoModel,
    DocNumRuleNoPageQueryModel,
    DocNumRulePageQueryModel,
    EditDocNumRuleModel,
    GenerateDocNumRuleModel,
    UpdateDocNumRuleNoModel,
)
from module_admin.entity.vo.user_vo import CurrentUserModel
from module_admin.service.doc_num_rule_service import DocNumRuleService
from utils.log_util import logger
from utils.response_util import ResponseUtil

doc_num_rule_controller = APIRouterPro(
    prefix='/system/docNumRule',
    order_num=36,
    tags=['基础数据-公共模块-行政模块-文号配置'],
    dependencies=[PreAuthDependency()],
)


@doc_num_rule_controller.get(
    '/list',
    summary='获取文号规则分页列表接口',
    description='用于获取文号规则分页列表',
    response_model=PageResponseModel[DocNumRuleModel],
    # dependencies=[UserInterfaceAuthDependency('system:docNumRule:list')],
)
async def get_doc_num_rule_list(
        request: Request,
        rule_page_query: Annotated[DocNumRulePageQueryModel, Query()],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    # 获取分页数据
    rule_page_query_result = await DocNumRuleService.get_rule_list_services(query_db, rule_page_query, is_page=True)
    logger.info('获取成功')

    return ResponseUtil.success(model_content=rule_page_query_result)


@doc_num_rule_controller.get(
    '/no/list',
    summary='获取已生成的文号分页列表接口',
    description='用于获取指定文号规则已生成的文号分页列表，支持展示关联业务表名与业务数据主题',
    response_model=PageResponseModel[DocNumRuleNoModel],
    dependencies=[UserInterfaceAuthDependency('system:docNumRule:query')],
)
async def get_doc_num_rule_no_list(
        request: Request,
        doc_num_page_query: Annotated[DocNumRuleNoPageQueryModel, Query()],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    # 获取分页数据
    doc_num_page_query_result = await DocNumRuleService.get_doc_num_list_services(
        query_db, doc_num_page_query, is_page=True
    )
    logger.info('获取成功')

    return ResponseUtil.success(model_content=doc_num_page_query_result)


@doc_num_rule_controller.post(
    '/generate',
    summary='生成新单号接口（第一步）',
    description='用于按文号规则 ID 或文号规则名称（唯一）生成一个新单号并返回，文号按 ruleFormat 格式生成，仅 prefix、code、start_no 为动态段，其余 + 分隔内容为固定值；未配置时按规则前缀 + 时间编码格式化结果 + 序号组成；关联业务表名取自文号规则配置一并记录，业务数据 ID、业务名、所属年份等其他字段通过更新单号接口补充',
    response_model=ResponseBaseModel,
    # dependencies=[UserInterfaceAuthDependency('system:docNumRule:add')],
)
@Log(title='文号规则', business_type=BusinessType.INSERT)
async def generate_doc_num(
        request: Request,
        generate_doc_num_info: GenerateDocNumRuleModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id if current_user.user and current_user.user.user_id else 0
    generate_doc_num_result = await DocNumRuleService.generate_doc_num_services(
        request, query_db, generate_doc_num_info, user_id
    )
    logger.info(generate_doc_num_result.message)

    return ResponseUtil.success(msg=generate_doc_num_result.message, data=generate_doc_num_result.result)


@doc_num_rule_controller.put(
    '/no',
    summary='更新已生成单号接口（第二步）',
    description='用于根据单号更新已生成文号记录的业务数据 ID、关联业务名、所属年份等其他字段，关联业务表名已按文号规则记录',
    response_model=ResponseBaseModel,
    # dependencies=[UserInterfaceAuthDependency('system:docNumRule:edit')],
)
@Log(title='文号规则', business_type=BusinessType.UPDATE)
async def update_doc_num(
        request: Request,
        update_doc_num_info: UpdateDocNumRuleNoModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    update_doc_num_result = await DocNumRuleService.update_doc_num_services(request, query_db, update_doc_num_info)
    logger.info(update_doc_num_result.message)

    return ResponseUtil.success(msg=update_doc_num_result.message)


@doc_num_rule_controller.post(
    '',
    summary='新增文号规则接口',
    description='用于新增文号规则，编码支持 YYYY、YY、MM、DD、HH、mm、ss 等时间占位符；ruleFormat 支持调整 prefix、code、start_no 的顺序并穿插固定内容，默认 prefix+code+start_no；businessTable 配置规则对应的业务表名，生成文号时可直接使用',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('system:docNumRule:add')],
)
@ValidateFields(validate_model='add_rule')
@Log(title='文号规则', business_type=BusinessType.INSERT)
async def add_doc_num_rule(
        request: Request,
        add_rule: AddDocNumRuleModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
        current_user: Annotated[CurrentUserModel, CurrentUserDependency()],
) -> Response:
    user_id = current_user.user.user_id if current_user.user and current_user.user.user_id else 0
    add_rule_result = await DocNumRuleService.add_rule_services(request, query_db, add_rule, user_id)
    logger.info(add_rule_result.message)

    return ResponseUtil.success(msg=add_rule_result.message)


@doc_num_rule_controller.put(
    '',
    summary='编辑文号规则接口',
    description='用于编辑文号规则，编码支持 YYYY、YY、MM、DD、HH、mm、ss 等时间占位符；ruleFormat 支持调整 prefix、code、start_no 的顺序并穿插固定内容，默认 prefix+code+start_no；businessTable 配置规则对应的业务表名',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('system:docNumRule:edit')],
)
@ValidateFields(validate_model='edit_rule')
@Log(title='文号规则', business_type=BusinessType.UPDATE)
async def edit_doc_num_rule(
        request: Request,
        edit_rule: EditDocNumRuleModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    edit_rule_result = await DocNumRuleService.edit_rule_services(request, query_db, edit_rule)
    logger.info(edit_rule_result.message)

    return ResponseUtil.success(msg=edit_rule_result.message)


@doc_num_rule_controller.put(
    '/set',
    summary='设置文号规则状态接口',
    description='用于设置文号规则状态（禁用/启用）',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('system:docNumRule:edit')],
)
@Log(title='文号规则', business_type=BusinessType.UPDATE)
async def set_doc_num_rule_status(
        request: Request,
        set_rule: EditDocNumRuleModel,
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    set_rule_result = await DocNumRuleService.set_rule_status_services(request, query_db, set_rule)
    logger.info(set_rule_result.message)

    return ResponseUtil.success(msg=set_rule_result.message)


@doc_num_rule_controller.delete(
    '/{id}',
    summary='删除文号规则接口',
    description='用于删除文号规则',
    response_model=ResponseBaseModel,
    dependencies=[UserInterfaceAuthDependency('system:docNumRule:remove')],
)
@Log(title='文号规则', business_type=BusinessType.DELETE)
async def delete_doc_num_rule(
        request: Request,
        id: Annotated[int, Path(description='需要删除的文号规则 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    delete_rule = DeleteDocNumRuleModel(id=id)
    delete_rule_result = await DocNumRuleService.delete_rule_services(request, query_db, delete_rule)
    logger.info(delete_rule_result.message)

    return ResponseUtil.success(msg=delete_rule_result.message)


@doc_num_rule_controller.get(
    '/{id}',
    summary='获取文号规则详情接口',
    description='用于获取指定文号规则的详细信息',
    response_model=DataResponseModel[DocNumRuleModel],
    dependencies=[UserInterfaceAuthDependency('system:docNumRule:query')],
)
async def query_detail_doc_num_rule(
        request: Request,
        id: Annotated[int, Path(description='文号规则 ID')],
        query_db: Annotated[AsyncSession, DBSessionDependency()],
) -> Response:
    detail_rule_result = await DocNumRuleService.rule_detail_services(query_db, id)
    logger.info(f'获取 id 为{id}的文号规则信息成功')

    return ResponseUtil.success(data=detail_rule_result)
