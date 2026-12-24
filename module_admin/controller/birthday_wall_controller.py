from typing import Annotated, Any

from fastapi import Query, Request, Response
from sqlalchemy.ext.asyncio import AsyncSession

from common.annotation.log_annotation import Log
from common.aspect.db_seesion import DBSessionDependency
from common.aspect.interface_auth import UserInterfaceAuthDependency
from common.aspect.pre_auth import PreAuthDependency
from common.enums import BusinessType
from common.router import APIRouterPro
from common.vo import DataResponseModel
from module_admin.service.birthday_wall_service import BirthdayWallService
from utils.response_util import ResponseUtil

birthday_wall_controller = APIRouterPro(
    prefix='/system/birthdayWall',
    order_num=33,
    tags=['人事管理 - 员工生日墙'],
    dependencies=[PreAuthDependency()],
)


@birthday_wall_controller.get(
    '/list',
    summary='获取员工生日墙列表',
    description='按月份获取员工生日墙名单，默认当前月',
    response_model=DataResponseModel[list[dict[str, Any]]],
    # dependencies=[UserInterfaceAuthDependency('system:birthdayWall:list')],
)
@Log(title='员工生日墙', business_type=BusinessType.OTHER)
async def get_birthday_wall_list(
    request: Request,
    query_db: Annotated[AsyncSession, DBSessionDependency()],
    month: Annotated[str | None, Query(description='统计月份，格式 YYYY-MM')] = None,
) -> Response:
    result = await BirthdayWallService.get_birthday_wall_list(query_db, month)
    return ResponseUtil.success(data=result)
