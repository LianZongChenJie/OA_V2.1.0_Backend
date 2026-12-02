from datetime import datetime
from typing import Any

from fastapi import Request
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy import select

from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_administrative.dao.trips_dao import TripsDao
from module_admin.entity.do.user_do import SysUser
from module_admin.entity.do.dept_do import SysDept
from module_basicdata.entity.vo.public.flow_vo import OaFlowCheckBaseModel
from module_basicdata.service.public.check_service import CheckService
from module_administrative.entity.vo.trips_vo import (
    AddAndSubmitTripsModel,
    AddTripsModel,
    DeleteTripsModel,
    EditTripsModel,
    TripsModel,
    TripsPageQueryModel,
)
from module_personnel.dao.flow_record_dao import FlowRecordDao
from utils.common_util import CamelCaseUtil
from utils.log_util import logger
from utils.time_format_util import timestamp_to_datetime


class TripsService:
    """
    出差管理模块服务层
    """

    @classmethod
    async def get_trips_list_services(
            cls, query_db: AsyncSession, query_object: TripsPageQueryModel, user_id: int, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        获取出差列表信息 service

        :param query_db: orm 对象
        :param query_object: 分页查询参数对象
        :param user_id: 当前用户 ID
        :param is_page: 是否开启分页
        :return: 出差列表信息对象
        """
        trips_list_result = await TripsDao.get_trips_list(query_db, query_object, user_id, is_page)

        trips_list_result = CamelCaseUtil.transform_result(trips_list_result)

        if is_page and hasattr(trips_list_result, 'rows') and trips_list_result.rows:
            formatted_rows = await cls._format_trips_list(trips_list_result.rows, query_db)
            trips_list_result.rows = formatted_rows
        elif not is_page and trips_list_result:
            trips_list_result = await cls._format_trips_list(trips_list_result, query_db)

        return trips_list_result

    @classmethod
    async def _format_trips_list(cls, trips_list: list[dict[str, Any]], query_db: AsyncSession) -> list[dict[str, Any]]:
        """
        格式化出差列表数据
        """
        if not trips_list:
            return trips_list

        for item in trips_list:
            if not isinstance(item, dict):
                continue

            create_time = item.get('createTime')
            if create_time and isinstance(create_time, (int, float)) and create_time > 0:
                try:
                    if create_time > 1e12:
                        create_time_seconds = create_time / 1000
                    else:
                        create_time_seconds = create_time
                    item['createTime'] = datetime.fromtimestamp(create_time_seconds).strftime('%Y-%m-%d %H:%M:%S')
                except Exception as e:
                    logger.error(f"创建时间格式化失败: {e}")
                    item['createTime'] = ''
            else:
                item['createTime'] = ''

            start_date = item.get('startDate')
            if start_date and isinstance(start_date, (int, float)) and start_date > 0:
                try:
                    if start_date > 1e12:
                        start_date_seconds = start_date / 1000
                    else:
                        start_date_seconds = start_date
                    item['startDate'] = datetime.fromtimestamp(start_date_seconds).strftime('%Y-%m-%d %H:%M:%S')
                except Exception as e:
                    logger.error(f"开始时间格式化失败: {e}")
                    item['startDate'] = ''
            else:
                item['startDate'] = ''

            end_date = item.get('endDate')
            if end_date and isinstance(end_date, (int, float)) and end_date > 0:
                try:
                    if end_date > 1e12:
                        end_date_seconds = end_date / 1000
                    else:
                        end_date_seconds = end_date
                    item['endDate'] = datetime.fromtimestamp(end_date_seconds).strftime('%Y-%m-%d %H:%M:%S')
                except Exception as e:
                    logger.error(f"结束时间格式化失败: {e}")
                    item['endDate'] = ''
            else:
                item['endDate'] = ''

            admin_id = item.get('adminId')
            if admin_id and isinstance(admin_id, int) and admin_id > 0:
                try:
                    admin_user = await query_db.execute(
                        select(SysUser.nick_name, SysUser.user_name).where(SysUser.user_id == admin_id)
                    )
                    user_info = admin_user.first()
                    if user_info:
                        item['adminName'] = user_info.nick_name or user_info.user_name
                    else:
                        item['adminName'] = ''
                except Exception as e:
                    logger.error(f"查询创建人失败: {e}")
                    item['adminName'] = ''
            else:
                item['adminName'] = ''

            did = item.get('did')
            if did and isinstance(did, int) and did > 0:
                try:
                    dept = await query_db.execute(
                        select(SysDept.dept_name).where(SysDept.dept_id == did)
                    )
                    dept_info = dept.scalar_one_or_none()
                    item['deptName'] = dept_info if dept_info else ''
                except Exception as e:
                    logger.error(f"查询部门失败: {e}")
                    item['deptName'] = ''
            else:
                item['deptName'] = ''
            
            # 获取当前审批人姓名
            check_uids = item.get('checkUids')
            if check_uids and isinstance(check_uids, str) and check_uids.strip():
                try:
                    uid_list = [int(uid.strip()) for uid in check_uids.split(',') if uid.strip().isdigit()]
                    if uid_list:
                        users_result = await query_db.execute(
                            select(SysUser.nick_name, SysUser.user_name).where(SysUser.user_id.in_(uid_list))
                        )
                        users = users_result.all()
                        item['checkName'] = ','.join([u.nick_name or u.user_name for u in users])
                    else:
                        item['checkName'] = ''
                except Exception as e:
                    logger.error(f"查询审批人失败: {e}")
                    item['checkName'] = ''
            else:
                item['checkName'] = ''

        return trips_list

    @classmethod
    async def add_trips_services(
            cls, request: Request, query_db: AsyncSession, page_object: AddTripsModel, user_id: int, dept_id: int
    ) -> CrudResponseModel:
        """
        新增出差信息 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 新增出差对象
        :param user_id: 当前用户 ID
        :param dept_id: 当前用户部门 ID
        :return: 新增出差校验结果
        """
        if not user_id or user_id <= 0:
            raise ServiceException(message='当前用户信息异常，请重新登录')

        try:
            current_time = int(datetime.now().timestamp())
            
            # 处理 start_date
            start_date_value = page_object.start_date
            if isinstance(start_date_value, str) and ('-' in start_date_value or ':' in start_date_value):
                try:
                    dt = datetime.fromisoformat(start_date_value)
                    start_date_value = int(dt.timestamp())
                except ValueError:
                    start_date_value = 0
            elif not start_date_value:
                start_date_value = 0
            
            # 处理 end_date
            end_date_value = page_object.end_date
            if isinstance(end_date_value, str) and ('-' in end_date_value or ':' in end_date_value):
                try:
                    dt = datetime.fromisoformat(end_date_value)
                    end_date_value = int(dt.timestamp())
                except ValueError:
                    end_date_value = 0
            elif not end_date_value:
                end_date_value = 0

            trips_dict = {
                'start_date': start_date_value,
                'end_date': end_date_value,
                'start_span': page_object.start_span if page_object.start_span is not None else 0,
                'end_span': page_object.end_span if page_object.end_span is not None else 0,
                'duration': page_object.duration if page_object.duration is not None else 0.0,
                'reason': page_object.reason,
                'file_ids': page_object.file_ids if page_object.file_ids is not None else '',
                'admin_id': user_id,
                'did': dept_id if dept_id else 0,
                'create_time': current_time,
                'update_time': current_time,
                'delete_time': 0,
                'check_status': 0,
                'check_flow_id': 0,
                'check_step_sort': 0,
                'check_uids': '',
                'check_last_uid': '',
                'check_history_uids': '',
                'check_copy_uids': '',
                'check_time': 0
            }

            logger.info(f"准备插入出差数据: admin_id={trips_dict['admin_id']}, did={trips_dict['did']}, duration={trips_dict.get('duration')}, reason={trips_dict.get('reason')}")

            await TripsDao.add_trips_dao(query_db, trips_dict)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='操作成功')
        except Exception as e:
            await query_db.rollback()
            logger.error(f"新增出差失败: {str(e)}", exc_info=True)
            raise e

    @classmethod
    async def add_and_submit_services(
            cls, request: Request, query_db: AsyncSession, page_object: AddAndSubmitTripsModel,
            user_id: int, dept_id: int
    ) -> CrudResponseModel:
        """新增/编辑出差并直接提交审批（单接口），失败时补偿删除不留草稿"""
        if not user_id or user_id <= 0:
            raise ServiceException(message='当前用户信息异常，请重新登录')

        start_date_value = cls._parse_date(page_object.start_date)
        end_date_value = cls._parse_date(page_object.end_date)
        if start_date_value <= 0 or end_date_value <= 0:
            raise ServiceException(message='请选择正确的开始时间和结束时间')
        if end_date_value < start_date_value:
            raise ServiceException(message='结束时间不能早于开始时间')

        conflict = await TripsDao.check_date_conflict(
            query_db, user_id, start_date_value, end_date_value, page_object.id
        )
        if conflict:
            raise ServiceException(message='该时间段已有出差申请，请勿重复提交')

        new_trips_id = None
        is_new = not (page_object.id and page_object.id > 0)
        try:
            current_time = int(datetime.now().timestamp())
            trips_dict = {
                'start_date': start_date_value,
                'end_date': end_date_value,
                'start_span': page_object.start_span if page_object.start_span is not None else 0,
                'end_span': page_object.end_span if page_object.end_span is not None else 0,
                'duration': page_object.duration if page_object.duration is not None else 0.0,
                'reason': page_object.reason,
                'file_ids': page_object.file_ids if page_object.file_ids is not None else '',
                'admin_id': user_id,
                'did': dept_id if dept_id else 0,
                'create_time': current_time,
                'update_time': current_time,
                'delete_time': 0,
                'check_status': 0,
                'check_flow_id': 0,
                'check_step_sort': 0,
                'check_uids': '',
                'check_last_uid': '',
                'check_history_uids': '',
                'check_copy_uids': '',
                'check_time': 0
            }

            if not is_new:
                edit_dict = {k: v for k, v in trips_dict.items()
                             if k not in {'admin_id', 'did', 'create_time', 'delete_time', 'check_status'}}
                edit_dict['update_time'] = current_time
                await TripsDao.edit_trips_dao(query_db, page_object.id, edit_dict)
                await query_db.commit()
                new_trips_id = page_object.id
            else:
                db_trips = await TripsDao.add_trips_dao(query_db, trips_dict)
                new_trips_id = db_trips.id
                await query_db.commit()

            check_model = OaFlowCheckBaseModel(
                content='提交审批',
                actionId=new_trips_id,
                flowId=page_object.flow_id,
                checkFiles='',
                checkCopyUids=page_object.check_copy_uids or '',
            )
            await CheckService.submit_check(query_db, check_model, user_id)

            return CrudResponseModel(is_success=True, message='提交审批成功', result={'id': new_trips_id})
        except Exception as e:
            if is_new and new_trips_id:
                try:
                    await TripsDao.hard_delete_trips(query_db, new_trips_id)
                except Exception as delete_error:
                    logger.error(f"补偿删除出差记录失败: id={new_trips_id}, {str(delete_error)}", exc_info=True)
            logger.error(f"新增并提交出差失败: {str(e)}", exc_info=True)
            raise e

    @staticmethod
    def _parse_date(value) -> int:
        if isinstance(value, str) and ('-' in value or ':' in value):
            try:
                return int(datetime.fromisoformat(value).timestamp())
            except ValueError:
                return 0
        return int(value) if value else 0

    @classmethod
    async def edit_trips_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditTripsModel
    ) -> CrudResponseModel:
        """
        编辑出差信息 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 编辑出差对象
        :return: 编辑出差校验结果
        """
        if page_object.id:
            try:
                edit_trips = page_object.model_dump(
                    exclude_unset=True,
                    exclude={'id', 'admin_name', 'dept_name', 'create_time', 'delete_time'}
                )
                
                # 处理 start_date
                start_date_value = edit_trips.get('start_date')
                if isinstance(start_date_value, str) and ('-' in start_date_value or ':' in start_date_value):
                    try:
                        dt = datetime.fromisoformat(start_date_value)
                        edit_trips['start_date'] = int(dt.timestamp())
                    except ValueError:
                        edit_trips['start_date'] = 0
                elif not start_date_value:
                    edit_trips['start_date'] = 0
                
                # 处理 end_date
                end_date_value = edit_trips.get('end_date')
                if isinstance(end_date_value, str) and ('-' in end_date_value or ':' in end_date_value):
                    try:
                        dt = datetime.fromisoformat(end_date_value)
                        edit_trips['end_date'] = int(dt.timestamp())
                    except ValueError:
                        edit_trips['end_date'] = 0
                elif not end_date_value:
                    edit_trips['end_date'] = 0
                
                edit_trips['update_time'] = int(datetime.now().timestamp())
                await TripsDao.edit_trips_dao(query_db, page_object.id, edit_trips)
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='更新成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='出差不存在')

    @classmethod
    async def delete_trips_services(
            cls, request: Request, query_db: AsyncSession, page_object: DeleteTripsModel
    ) -> CrudResponseModel:
        """
        删除出差信息 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 删除出差对象
        :return: 删除出差校验结果
        """
        if page_object.id:
            try:
                trips = await TripsDao.get_trips_detail_by_id(query_db, page_object.id)
                if not trips:
                    raise ServiceException(message='出差不存在')

                update_time = int(datetime.now().timestamp())
                await TripsDao.delete_trips_dao(
                    query_db,
                    TripsModel(id=page_object.id, update_time=update_time)
                )
                await query_db.commit()
                return CrudResponseModel(is_success=True, message='删除成功')
            except Exception as e:
                await query_db.rollback()
                raise e
        else:
            raise ServiceException(message='传入出差 id 为空')

    @classmethod
    async def trips_detail_services(cls, query_db: AsyncSession, trips_id: int) -> TripsModel:
        """
        获取出差详细信息 service

        :param query_db: orm 对象
        :param trips_id: 出差 id
        :return: 出差 id 对应的信息
        """
        trips = await TripsDao.get_trips_detail_by_id(query_db, trips_id)
        if not trips:
            return TripsModel()
        
        result_dict = CamelCaseUtil.transform_result(trips)
        
        create_time = result_dict.get('createTime')
        if create_time and isinstance(create_time, (int, float)) and create_time > 0:
            if create_time > 1e12:
                create_time_seconds = create_time / 1000
            else:
                create_time_seconds = create_time
            result_dict['createTime'] = datetime.fromtimestamp(create_time_seconds).strftime('%Y-%m-%d %H:%M:%S')
        else:
            result_dict['createTime'] = ''
        
        start_date = result_dict.get('startDate')
        if start_date and isinstance(start_date, (int, float)) and start_date > 0:
            if start_date > 1e12:
                start_date_seconds = start_date / 1000
            else:
                start_date_seconds = start_date
            result_dict['startDate'] = datetime.fromtimestamp(start_date_seconds).strftime('%Y-%m-%d %H:%M:%S')
        else:
            result_dict['startDate'] = ''
        
        end_date = result_dict.get('endDate')
        if end_date and isinstance(end_date, (int, float)) and end_date > 0:
            if end_date > 1e12:
                end_date_seconds = end_date / 1000
            else:
                end_date_seconds = end_date
            result_dict['endDate'] = datetime.fromtimestamp(end_date_seconds).strftime('%Y-%m-%d %H:%M:%S')
        else:
            result_dict['endDate'] = ''
        
        admin_id = result_dict.get('adminId')
        if admin_id and isinstance(admin_id, int) and admin_id > 0:
            try:
                admin_user = await query_db.execute(
                    select(SysUser.nick_name, SysUser.user_name).where(SysUser.user_id == admin_id)
                )
                user_info = admin_user.first()
                if user_info:
                    result_dict['adminName'] = user_info.nick_name or user_info.user_name
                else:
                    result_dict['adminName'] = ''
            except Exception as e:
                logger.error(f"查询创建人失败: {e}")
                result_dict['adminName'] = ''
        else:
            result_dict['adminName'] = ''
        
        did = result_dict.get('did')
        if did and isinstance(did, int) and did > 0:
            try:
                dept = await query_db.execute(
                    select(SysDept.dept_name).where(SysDept.dept_id == did)
                )
                dept_info = dept.scalar_one_or_none()
                result_dict['deptName'] = dept_info if dept_info else ''
            except Exception as e:
                logger.error(f"查询部门失败: {e}")
                result_dict['deptName'] = ''
        else:
            result_dict['deptName'] = ''
        
        # 获取当前审批人姓名
        check_uids = result_dict.get('checkUids')
        if check_uids and isinstance(check_uids, str) and check_uids.strip():
            try:
                uid_list = [int(uid.strip()) for uid in check_uids.split(',') if uid.strip().isdigit()]
                if uid_list:
                    users_result = await query_db.execute(
                        select(SysUser.nick_name, SysUser.user_name).where(SysUser.user_id.in_(uid_list))
                    )
                    users = users_result.all()
                    result_dict['checkName'] = ','.join([u.nick_name or u.user_name for u in users])
                else:
                    result_dict['checkName'] = ''
            except Exception as e:
                logger.error(f"查询审批人失败: {e}")
                result_dict['checkName'] = ''
        else:
            result_dict['checkName'] = ''
        
        # 格式化更新时间
        update_time = result_dict.get('updateTime')
        if update_time and isinstance(update_time, (int, float)) and update_time > 0:
            if update_time > 1e12:
                update_time_seconds = update_time / 1000
            else:
                update_time_seconds = update_time
            result_dict['updateTime'] = datetime.fromtimestamp(update_time_seconds).strftime('%Y-%m-%d %H:%M:%S')
        else:
            result_dict['updateTime'] = ''
        
        # 格式化删除时间
        delete_time = result_dict.get('deleteTime')
        if delete_time and isinstance(delete_time, (int, float)) and delete_time > 0:
            if delete_time > 1e12:
                delete_time_seconds = delete_time / 1000
            else:
                delete_time_seconds = delete_time
            result_dict['deleteTime'] = datetime.fromtimestamp(delete_time_seconds).strftime('%Y-%m-%d %H:%M:%S')
        else:
            result_dict['deleteTime'] = ''
        
        # 获取审批记录
        flow_id = result_dict.get('checkFlowId')
        if flow_id and isinstance(flow_id, int) and flow_id > 0:
            try:
                records = await FlowRecordDao.get_records_dict(db=query_db, action_id=trips_id, flow_id=flow_id)
                # 将字段名转换为驼峰格式
                if records:
                    records = CamelCaseUtil.transform_result(records)
                result_dict['records'] = records if records else []
            except Exception as e:
                logger.error(f"查询审批记录失败: {e}")
                result_dict['records'] = []
        else:
            result_dict['records'] = []
        
        result = TripsModel(**result_dict)
        return result