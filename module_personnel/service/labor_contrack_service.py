import decimal

from sqlalchemy.ext.asyncio import AsyncSession
from typing import Any

from exceptions.exception import ServiceException
from module_personnel.dao.file_dao import FileDAO
from module_personnel.dao.labor_contract_dao import LaborContractDao
from sqlalchemy.sql import ColumnElement
from module_personnel.entity.vo.lable_contract_vo import OaLaborContractPageQueryModel, OaLaborContractBaseModel
from common.vo import PageModel, CrudResponseModel
from datetime import datetime

from utils.camel_converter import ModelConverter
from utils.timeformat import int_time


class LaborContractService:
    @classmethod
    async def get_page_list_service(cls, query_db: AsyncSession, query_object: OaLaborContractPageQueryModel,
                                    data_scope_sql: ColumnElement, is_page: bool = False) -> PageModel[
                                                                                                 OaLaborContractBaseModel] | \
                                                                                             list[dict[str, Any]]:
        query_list = await LaborContractDao.get_page_list(query_db, query_object, data_scope_sql, is_page)
        if is_page:
            row_list = []
            for row in query_list.rows:
                row = dict(row)
                row.update(row['OaLaborContract'].to_dict())
                row.pop('OaLaborContract')
                if row['cate'] == 1:
                    row['cate_name'] = '劳动合同'
                elif row['cate'] == 2:
                    row['cate_name'] = '劳务合同'
                elif row['cate'] == 3:
                    row['cate_name'] = '实习协议'
                elif row['cate'] == 4:
                    row['cate_name'] = '保密协议'
                if row['types'] == 1:
                    row['types_name'] = '新签合同'
                elif row['types'] == 2:
                    row['types_name'] = '续签合同'
                elif row['types'] == 3:
                    row['types_name'] = '变更合同'
                if row['status'] == 1:
                    row['status_name'] = '正常'
                elif row['status'] == 2:
                    row['status_name'] = '已到期'
                if row['renewal_pid'] == 0:
                    row['renewal_status'] = '未续签'
                else:
                    row['renewal_status'] = '已续签'
                if row['change_pid'] == 0:
                    row['change_status'] = '未变更'
                else:
                    row['change_status'] = '已变更'
                row_list.append(ModelConverter.convert_to_camel_case(row))
            query_list.rows = row_list
            result_list = query_list
        else:
            result_list = []
            if query_list:
                result_list = [{**row} for row in query_list]
        return result_list

    @classmethod
    async def add_service(cls, query_db: AsyncSession, model: OaLaborContractBaseModel) -> CrudResponseModel:
        try:
            model.create_time = int(datetime.now().timestamp())
            model.status = 1
            model.sign_time = int_time(model.sign_time)
            model.start_time = int_time(model.start_time)
            model.end_time = int_time(model.end_time)
            model.trial_end_time = int_time(model.trial_end_time)
            if model.trial_salary is None or model.trial_salary == '':
                model.trial_salary = decimal.Decimal(0)
            if model.worker_salary is None or model.worker_salary == '':
                model.worker_salary = decimal.Decimal(0)
            db_model = await LaborContractDao.add(query_db, model)
            contract_id = db_model.id  # commit 前取值，避免 expire_on_commit 后在异步上下文中触发惰性加载
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功', result={'id': contract_id})
        except Exception as e:
            await query_db.rollback()
            raise ServiceException(message=f"新增失败")
        pass

    @classmethod
    async def update_service(cls, query_db: AsyncSession, model: OaLaborContractBaseModel) -> CrudResponseModel:
        try:
            model.update_time = int(datetime.now().timestamp())
            model.sign_time = int_time(model.sign_time)
            model.start_time = int_time(model.start_time)
            model.end_time = int_time(model.end_time)
            model.trial_end_time = int_time(model.trial_end_time)
            if model.trial_salary is None or model.trial_salary == '':
                model.trial_salary = decimal.Decimal(0)
            if model.worker_salary is None or model.worker_salary == '':
                model.worker_salary = decimal.Decimal(0)
            await LaborContractDao.update(query_db, model)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='编辑成功')
        except Exception as e:
            await query_db.rollback()
            raise ServiceException(message=f"编辑失败")
        pass


    @classmethod
    async def get_info_service(cls, query_db: \
            AsyncSession, id: int) -> OaLaborContractBaseModel:
        try:
            info = await LaborContractDao.get_info_by_id(query_db, id)
            if not info:
                raise ServiceException(message="未找到该合同")
            info = dict(info)
            info.update(info['OaLaborContract'].to_dict())
            info.pop('OaLaborContract')
            if info['cate'] == 1:
                info['cate_name'] = '劳动合同'
            elif info['cate'] == 2:
                info['cate_name'] = '劳务合同'
            elif info['cate'] == 3:
                info['cate_name'] = '保密协议'
            if info['types'] == 1:
                info['types_name'] = '新签合同'
            elif info['types'] == 2:
                info['types_name'] = '续签合同'
            elif info['types'] == 3:
                info['types_name'] = '变更合同'
            if info['status'] == 1:
                info['status_name'] = '正常'
            elif info['status'] == 2:
                info['status_name'] = '已到期'
            if info['renewal_pid'] == 0:
                info['renewal_status'] = '未续签'
            else:
                info['renewal_status'] = '已续签'
            if info['change_pid'] == 0:
                info['change_status'] = '未变更'
            else:
                info['change_status'] = '已变更'
            result =  ModelConverter.convert_to_camel_case(info)
            if info['file_ids'] != '' and info['file_ids'] is not None:
                file_ids = info['file_ids'].split(',')
            else:
                file_ids = []
            attachments = await FileDAO.get_files(query_db, file_ids)
            file_list = []
            for attachment in attachments:
                file_list.append(ModelConverter.convert_to_camel_case(dict(attachment)))
            result['attachments'] = file_list
            return result
        except Exception as e:
            await query_db.rollback()
            raise e
        pass
    @classmethod
    async def del_by_id(cls, db: AsyncSession, id: int):
        try:
            await LaborContractDao.del_by_id(db, id)
            return CrudResponseModel(is_success=True, message='删除成功')
        except Exception as e:
            await db.rollback()
            raise ServiceException(message=f"删除失败")