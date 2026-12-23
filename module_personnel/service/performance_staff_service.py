from datetime import datetime
from typing import Any

from fastapi import Request
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.sql import ColumnElement

from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_personnel.dao.performance_staff_dao import PerformanceStaffDao
from module_personnel.entity.vo.performance_staff_vo import (
    AddPerformanceStaffModel,
    DeletePerformanceStaffModel,
    EditPerformanceStaffModel,
    PerformanceStaffModel,
    PerformanceStaffPageQueryModel,
    PerformanceStaffTemplateOptionModel,
    PerformanceStaffUserOptionModel,
)
from module_personnel.service.performance_template_service import PerformanceTemplateService


class PerformanceStaffService:
    """
    绩效人员服务层
    """

    # 各环节负责人字段与提示名称映射：id 字段 -> (姓名快照字段, 提示名称)
    HANDLER_FIELDS = {
        'kpi_collector_id': ('kpi_collector_name', 'KPI 收集人'),
        'behavior_evaluator_id': ('behavior_evaluator_name', '行为态度评价人'),
        'adjust_collector_id': ('adjust_collector_name', '加减分项收集人'),
        'admin_auditor_id': ('admin_auditor_name', '行政审核人'),
    }

    @classmethod
    async def get_staff_list_services(
            cls,
            query_db: AsyncSession,
            query_object: PerformanceStaffPageQueryModel,
            data_scope_sql: ColumnElement | None = None,
            is_page: bool = False,
    ) -> PageModel[PerformanceStaffModel] | list[PerformanceStaffModel]:
        """
        获取绩效人员列表信息 service

        :param query_db: orm 对象
        :param query_object: 查询参数对象
        :param data_scope_sql: 数据权限对应的查询 sql 语句
        :param is_page: 是否开启分页
        :return: 绩效人员列表信息对象
        """
        staff_list_result = await PerformanceStaffDao.get_staff_list(query_db, query_object, data_scope_sql, is_page)

        if is_page:
            return PageModel[PerformanceStaffModel](
                rows=[PerformanceStaffModel(**row) for row in staff_list_result.rows],
                pageNum=staff_list_result.page_num,
                pageSize=staff_list_result.page_size,
                total=staff_list_result.total,
                hasNext=staff_list_result.has_next,
            )

        return [PerformanceStaffModel(**row) for row in staff_list_result]

    @classmethod
    async def staff_detail_services(
            cls, query_db: AsyncSession, staff_id: int
    ) -> PerformanceStaffModel:
        """
        获取绩效人员详细信息 service（含员工信息、关联绩效模板及其考核子表）

        :param query_db: orm 对象
        :param staff_id: 绩效人员 ID
        :return: 绩效人员详细信息
        """
        staff_info = await PerformanceStaffDao.get_staff_detail_by_id(query_db, staff_id)

        if not staff_info:
            return PerformanceStaffModel()

        template_info = await PerformanceTemplateService.template_detail_services(
            query_db, staff_info.get('tid') or 0
        )
        staff_info['kpi_list'] = template_info.kpi_list
        staff_info['behavior_list'] = template_info.behavior_list
        staff_info['adjust_list'] = template_info.adjust_list

        return PerformanceStaffModel(**staff_info)

    @classmethod
    async def add_staff_services(
            cls,
            request: Request,
            query_db: AsyncSession,
            page_object: AddPerformanceStaffModel,
            current_user_id: int = 0,
    ) -> CrudResponseModel:
        """
        新增绩效人员 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 新增绩效人员对象
        :param current_user_id: 当前登录用户 ID
        :return: 新增绩效人员校验结果
        """
        staff_data = page_object.model_dump(exclude_none=True)
        handler_names = await cls._check_staff_services(query_db, staff_data)

        current_time = int(datetime.now().timestamp())
        add_staff = {
            **staff_data,
            **handler_names,
            'create_by': current_user_id,
            'create_time': current_time,
            'update_time': current_time,
        }

        try:
            await PerformanceStaffDao.add_staff_dao(query_db, add_staff)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def edit_staff_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditPerformanceStaffModel
    ) -> CrudResponseModel:
        """
        编辑绩效人员 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 编辑绩效人员对象
        :return: 编辑绩效人员校验结果
        """
        staff_info_id = await PerformanceStaffDao.get_staff_id_by_id(query_db, page_object.id)

        if not staff_info_id:
            raise ServiceException(message='绩效人员配置不存在')

        staff_data = page_object.model_dump(exclude_none=True)
        handler_names = await cls._check_staff_services(query_db, staff_data, page_object.id)
        staff_data.update(handler_names)
        staff_data['update_time'] = int(datetime.now().timestamp())

        try:
            await PerformanceStaffDao.edit_staff_dao(query_db, staff_data)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='更新成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def delete_staff_services(
            cls, request: Request, query_db: AsyncSession, page_object: DeletePerformanceStaffModel
    ) -> CrudResponseModel:
        """
        删除绩效人员 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 删除绩效人员对象
        :return: 删除绩效人员校验结果
        """
        try:
            staff_ids = [int(item) for item in page_object.ids.split(',') if item.strip()]
        except ValueError as e:
            raise ServiceException(message='传入绩效人员 id 格式错误') from e

        if not staff_ids:
            raise ServiceException(message='传入绩效人员 id 为空')

        try:
            await PerformanceStaffDao.delete_staff_dao(query_db, staff_ids)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='删除成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def template_options_services(cls, query_db: AsyncSession) -> list[PerformanceStaffTemplateOptionModel]:
        """
        获取可关联的绩效模板选项 service（仅启用状态）

        :param query_db: orm 对象
        :return: 绩效模板选项列表
        """
        template_options = await PerformanceStaffDao.get_template_options(query_db)

        return [PerformanceStaffTemplateOptionModel(**row) for row in template_options]

    @classmethod
    async def user_options_services(
            cls,
            query_db: AsyncSession,
            keywords: str | None = None,
            exclude_configured: bool = False,
    ) -> list[PerformanceStaffUserOptionModel]:
        """
        获取人员选项 service（绩效员工及各环节负责人下拉数据）

        :param query_db: orm 对象
        :param keywords: 关键字（姓名/账号/员工编号）
        :param exclude_configured: 是否排除已配置绩效的员工
        :return: 人员选项列表
        """
        user_options = await PerformanceStaffDao.get_user_options(query_db, keywords, exclude_configured)

        return [PerformanceStaffUserOptionModel(**row) for row in user_options]

    @classmethod
    async def _check_staff_services(
            cls, query_db: AsyncSession, staff_data: dict[str, Any], staff_id: int | None = None
    ) -> dict[str, str]:
        """
        校验绩效人员配置并返回各环节负责人姓名快照 service

        :param query_db: orm 对象
        :param staff_data: 绩效人员数据字典
        :param staff_id: 编辑时的绩效人员 ID
        :return: 各环节负责人姓名映射
        """
        admin_id = staff_data.get('admin_id')
        handler_ids = {field: staff_data.get(field) for field in cls.HANDLER_FIELDS}
        user_ids = [user_id for user_id in [admin_id, *handler_ids.values()] if user_id]
        user_name_map = await PerformanceStaffDao.get_user_nick_name_map(query_db, user_ids)

        if admin_id not in user_name_map:
            raise ServiceException(message='选择的绩效员工不存在')
        for field, value in handler_ids.items():
            if value not in user_name_map:
                raise ServiceException(message=f'{cls.HANDLER_FIELDS[field][1]}不存在')

        template_info = await PerformanceStaffDao.get_template_info(query_db, staff_data.get('tid') or 0)
        if not template_info:
            raise ServiceException(message='关联的绩效模板不存在')
        if template_info[1] != 1:
            raise ServiceException(message='关联的绩效模板已禁用，请选择已启用的绩效模板')

        existing_staff_id = await PerformanceStaffDao.get_staff_id_by_admin_id(query_db, admin_id)
        if existing_staff_id and existing_staff_id != (staff_id or -1):
            raise ServiceException(message='该员工已配置绩效模板，请勿重复添加')

        return {
            name_field: user_name_map[handler_ids[field]]
            for field, (name_field, _) in cls.HANDLER_FIELDS.items()
        }
