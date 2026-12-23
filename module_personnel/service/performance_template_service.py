from datetime import datetime
from typing import Any

from fastapi import Request
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from common.constant import CommonConstant
from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_personnel.dao.performance_template_dao import PerformanceTemplateDao
from module_personnel.entity.do.performance_template_do import (
    OaPerformanceTemplateAdjust,
    OaPerformanceTemplateBehavior,
    OaPerformanceTemplateKpi,
)
from module_personnel.entity.vo.performance_template_vo import (
    AddPerformanceTemplateModel,
    DeletePerformanceTemplateModel,
    EditPerformanceTemplateModel,
    PerformanceTemplateModel,
    PerformanceTemplatePageQueryModel,
)
from utils.common_util import CamelCaseUtil


class PerformanceTemplateService:
    """
    绩效模板服务层
    """

    # 子表字段与实体类映射关系
    CHILD_MODEL_MAP = {
        'kpi_list': OaPerformanceTemplateKpi,
        'behavior_list': OaPerformanceTemplateBehavior,
        'adjust_list': OaPerformanceTemplateAdjust,
    }

    @classmethod
    async def get_template_list_services(
            cls, query_db: AsyncSession, query_object: PerformanceTemplatePageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        获取绩效模板列表信息 service

        :param query_db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 绩效模板列表信息对象
        """
        template_list_result = await PerformanceTemplateDao.get_template_list(query_db, query_object, is_page)

        return template_list_result

    @classmethod
    async def check_template_title_unique_services(
            cls, query_db: AsyncSession, page_object: PerformanceTemplateModel
    ) -> bool:
        """
        校验绩效模板名称是否唯一 service

        :param query_db: orm 对象
        :param page_object: 绩效模板对象
        :return: 校验结果
        """
        template_id = -1 if page_object.id is None else page_object.id
        template = await PerformanceTemplateDao.get_template_detail_by_info(query_db, page_object)
        if template and template.id != template_id:
            return CommonConstant.NOT_UNIQUE
        return CommonConstant.UNIQUE

    @classmethod
    async def add_template_services(
            cls, request: Request, query_db: AsyncSession, page_object: AddPerformanceTemplateModel,
            current_user_id: int = 0
    ) -> CrudResponseModel:
        """
        新增绩效模板 service（同时保存 KPI、行为态度、加减分项子表）

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 新增绩效模板对象
        :param current_user_id: 当前登录用户 ID
        :return: 新增绩效模板校验结果
        """
        if not await cls.check_template_title_unique_services(query_db, page_object):
            raise ServiceException(message=f'新增绩效模板{page_object.title}失败，模板名称已存在')

        try:
            current_time = int(datetime.now().timestamp())
            add_template = PerformanceTemplateModel(
                title=page_object.title,
                score=page_object.score if page_object.score is not None else 0,
                kpi_ratio=page_object.kpi_ratio if page_object.kpi_ratio is not None else 0,
                behavior_ratio=page_object.behavior_ratio if page_object.behavior_ratio is not None else 0,
                desc=page_object.desc,
                status=page_object.status if page_object.status is not None else 1,
                admin_id=current_user_id,
                create_time=current_time,
                update_time=current_time,
            )
            db_template = await PerformanceTemplateDao.add_template_dao(query_db, add_template)

            for field, child_model in cls.CHILD_MODEL_MAP.items():
                await cls._sync_child_list_services(
                    query_db, child_model, db_template.id, getattr(page_object, field), current_time
                )

            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功')
        except IntegrityError as e:
            await query_db.rollback()
            raise ServiceException(message=f'新增绩效模板{page_object.title}失败，模板名称已存在') from e
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def edit_template_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditPerformanceTemplateModel
    ) -> CrudResponseModel:
        """
        编辑绩效模板 service（同时同步 KPI、行为态度、加减分项子表）

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 编辑绩效模板对象
        :return: 编辑绩效模板校验结果
        """
        template_info = await cls.template_detail_services(query_db, page_object.id)

        if not template_info.id:
            raise ServiceException(message='绩效模板不存在')

        if not await cls.check_template_title_unique_services(query_db, page_object):
            raise ServiceException(message=f'修改绩效模板{page_object.title}失败，模板名称已存在')

        try:
            current_time = int(datetime.now().timestamp())
            edit_template = page_object.model_dump(
                exclude_unset=True, exclude={'kpi_list', 'behavior_list', 'adjust_list'}
            )
            edit_template['update_time'] = current_time
            await PerformanceTemplateDao.edit_template_dao(query_db, edit_template)

            for field, child_model in cls.CHILD_MODEL_MAP.items():
                child_list = getattr(page_object, field)
                # 未传递子表数据时保持原有子表数据不变
                if child_list is None:
                    continue
                await cls._sync_child_list_services(
                    query_db, child_model, page_object.id, child_list, current_time
                )

            await query_db.commit()
            return CrudResponseModel(is_success=True, message='更新成功')
        except IntegrityError as e:
            await query_db.rollback()
            raise ServiceException(message=f'修改绩效模板{page_object.title}失败，模板名称已存在') from e
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def delete_template_services(
            cls, request: Request, query_db: AsyncSession, page_object: DeletePerformanceTemplateModel
    ) -> CrudResponseModel:
        """
        删除绩效模板 service（同时删除子表数据）

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 删除绩效模板对象
        :return: 删除绩效模板校验结果
        """
        if not page_object.id:
            raise ServiceException(message='传入绩效模板 id 为空')

        try:
            template_info = await cls.template_detail_services(query_db, page_object.id)
            if not template_info.id:
                raise ServiceException(message='绩效模板不存在')

            await PerformanceTemplateDao.delete_template_dao(query_db, page_object.id)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='删除成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def set_template_status_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditPerformanceTemplateModel
    ) -> CrudResponseModel:
        """
        设置绩效模板状态 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 设置绩效模板状态对象
        :return: 设置绩效模板状态校验结果
        """
        template_info = await cls.template_detail_services(query_db, page_object.id)

        if not template_info.id:
            raise ServiceException(message='绩效模板不存在')

        try:
            update_time = int(datetime.now().timestamp())

            if page_object.status == 0:
                await PerformanceTemplateDao.disable_template_dao(
                    query_db,
                    PerformanceTemplateModel(id=page_object.id, update_time=update_time),
                )
            elif page_object.status == 1:
                await PerformanceTemplateDao.enable_template_dao(
                    query_db,
                    PerformanceTemplateModel(id=page_object.id, update_time=update_time),
                )

            await query_db.commit()
            return CrudResponseModel(is_success=True, message='操作成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def template_detail_services(
            cls, query_db: AsyncSession, template_id: int
    ) -> PerformanceTemplateModel:
        """
        获取绩效模板详细信息 service（包含 KPI、行为态度、加减分项子表）

        :param query_db: orm 对象
        :param template_id: 绩效模板 ID
        :return: 绩效模板 ID 对应的信息
        """
        result_data = await PerformanceTemplateDao.get_template_detail_by_id(query_db, template_id)

        if not result_data:
            return PerformanceTemplateModel()

        template_dict = CamelCaseUtil.transform_result(result_data['template'])
        template_dict['kpi_list'] = result_data['kpi_list']
        template_dict['behavior_list'] = result_data['behavior_list']
        template_dict['adjust_list'] = result_data['adjust_list']

        return PerformanceTemplateModel(**template_dict)

    @classmethod
    async def _sync_child_list_services(
            cls, query_db: AsyncSession, child_model: Any, template_id: int,
            child_list: list[Any] | None, current_time: int
    ) -> None:
        """
        同步子表数据 service（已存在则更新，不存在则新增，未提交的则删除）

        :param query_db: orm 对象
        :param child_model: 子表实体类
        :param template_id: 绩效模板 ID
        :param child_list: 提交的子表数据列表
        :param current_time: 当前时间
        :return:
        """
        existing_list = await PerformanceTemplateDao.get_child_list(query_db, child_model, template_id)
        existing_ids = {item['id'] for item in existing_list}
        incoming_ids = set()

        for index, child in enumerate(child_list or []):
            child_data = child.model_dump(exclude={'tid', 'create_time', 'update_time'}, exclude_none=True)
            child_data['sort'] = child.sort if child.sort is not None else index
            child_data['update_time'] = current_time

            if child.id and child.id in existing_ids:
                incoming_ids.add(child.id)
                await PerformanceTemplateDao.edit_child_dao(query_db, child_model, child_data)
            else:
                child_data.pop('id', None)
                child_data['create_time'] = current_time
                await PerformanceTemplateDao.add_child_dao(query_db, child_model, template_id, child_data)

        # 仅删除本次未提交的原子表数据，避免误删本次新增的记录
        await PerformanceTemplateDao.delete_child_dao(query_db, child_model, list(existing_ids - incoming_ids))
