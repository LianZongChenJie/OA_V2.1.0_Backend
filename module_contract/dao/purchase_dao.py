from typing import Any

from sqlalchemy import and_, delete as sa_delete, func, or_, select
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_contract.entity.do.purchase_do import OaPurchase
from module_contract.entity.vo.purchase_vo import PurchasePageQueryModel
from utils.page_util import PageUtil
from utils.log_util import logger
from utils.sql_util import find_in_set, like_text


class PurchaseDao:
    """
    采购合同管理模块数据库操作层
    """

    @classmethod
    async def get_purchase_list(
            cls, db: AsyncSession, query_object: PurchasePageQueryModel, user_id: int,
            auth_dids: str = '', son_dids: str = '', is_admin: bool = False, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取采购合同列表信息（优化版）

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param user_id: 当前用户 ID
        :param auth_dids: 可见部门数据
        :param son_dids: 可见子部门数据
        :param is_admin: 是否为管理员
        :param is_page: 是否开启分页
        :return: 采购合同列表信息对象
        """
        from sqlalchemy import or_

        # 基础条件：未删除
        conditions = [OaPurchase.delete_time == 0]

        # 根据状态标志设置不同的查询条件
        if hasattr(query_object, 'archive_status') and query_object.archive_status == 1:
            # 已归档合同
            conditions.append(OaPurchase.archive_time > 0)
        elif hasattr(query_object, 'stop_status') and query_object.stop_status == 1:
            # 已中止合同
            conditions.append(OaPurchase.stop_time > 0)
        elif hasattr(query_object, 'void_status') and query_object.void_status == 1:
            # 已作废合同
            conditions.append(OaPurchase.void_time > 0)
        else:
            # 正常合同：未归档、未中止、未作废
            conditions.append(OaPurchase.archive_time == 0)
            conditions.append(OaPurchase.stop_time == 0)
            conditions.append(OaPurchase.void_time == 0)

        # 关键词搜索优化：避免前导 % 影响索引
        if query_object.keywords:
            conditions.append(
                or_(
                    like_text(OaPurchase.id, query_object.keywords),
                    OaPurchase.name.like(f'%{query_object.keywords}%'),
                    OaPurchase.code.like(f'%{query_object.keywords}%')
                )
            )

        if query_object.types is not None:
            conditions.append(OaPurchase.types == query_object.types)

        if query_object.cate_id is not None:
            conditions.append(OaPurchase.cate_id == query_object.cate_id)

        if query_object.check_status is not None:
            conditions.append(OaPurchase.check_status == query_object.check_status)

        if query_object.sign_time_start is not None:
            conditions.append(OaPurchase.sign_time >= query_object.sign_time_start)
        if query_object.sign_time_end is not None:
            conditions.append(OaPurchase.sign_time <= query_object.sign_time_end)

        if query_object.end_time_start is not None:
            conditions.append(OaPurchase.end_time >= query_object.end_time_start)
        if query_object.end_time_end is not None:
            conditions.append(OaPurchase.end_time <= query_object.end_time_end)

        # 支持 startTime 和 endTime 参数（查询结束时间在查询范围内的合同，与首页统计保持一致）
        if query_object.start_time is not None:
            conditions.append(OaPurchase.end_time >= query_object.start_time)
        if query_object.end_time is not None:
            # 结束时间需要包含当天全天，设置为 23:59:59
            from datetime import datetime, timedelta
            end_date = datetime.fromtimestamp(query_object.end_time)
            end_of_day = end_date.replace(hour=23, minute=59, second=59)
            conditions.append(OaPurchase.end_time <= int(end_of_day.timestamp()))

        # 支持 startTime 和 endTime 参数（与首页快到期采购合同查询逻辑一致）
        # 逻辑：end_time between startTime and endTime（结束时间在查询范围内）
        if query_object.start_time is not None and query_object.end_time is not None:
            logger.info(f"采购合同时间范围查询 - startTime: {query_object.start_time}, endTime: {query_object.end_time}")
            conditions.append(OaPurchase.end_time.between(query_object.start_time, query_object.end_time))

        # 只在全部（tab 0）时判断是否为超级管理员：超级管理员查看全部，其他用户按归属人过滤
        # 待我审核/我已审核（tab 1/2）的可见性由审批人字段决定，不能再按超级管理员放开
        if query_object.tab in (None, 0):
            if query_object.tab == 0 and query_object.sign_uid is not None:
                conditions.append(OaPurchase.sign_uid == query_object.sign_uid)
            if not is_admin:
                # 全部：各页签条件的并集（我创建/我签约/分享给我 OR 待我审核 OR 我已审核）
                conditions.append(
                    or_(
                        OaPurchase.admin_id == user_id,
                        OaPurchase.sign_uid == user_id,
                        find_in_set(str(user_id), OaPurchase.share_ids),
                        find_in_set(str(user_id), OaPurchase.check_uids),
                        find_in_set(str(user_id), OaPurchase.check_history_uids)
                    )
                )
        elif query_object.tab == 1:
            # 待我审核
            conditions.append(find_in_set(str(user_id), OaPurchase.check_uids))
        elif query_object.tab == 2:
            # 我已审核
            conditions.append(find_in_set(str(user_id), OaPurchase.check_history_uids))

        # 不进行权限过滤，权限控制由菜单是否显示来处理

        # 关联查询分类名称，避免 N+1 查询
        from module_admin.entity.do.contract_cate_do import OaContractCate
        query = (
            select(
                OaPurchase,
                OaContractCate.title.label('cate_name')
            )
            .outerjoin(OaContractCate, OaPurchase.cate_id == OaContractCate.id)
            .where(*conditions)
            .order_by(OaPurchase.create_time.desc())
        )

        purchase_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        # 批量处理扩展字段，减少数据库查询
        if isinstance(purchase_list, PageModel) and hasattr(purchase_list, 'rows'):
            purchase_list.rows = await cls._batch_process_purchase_rows(db, purchase_list.rows)
        elif isinstance(purchase_list, list):
            purchase_list = await cls._batch_process_purchase_rows(db, purchase_list)

        return purchase_list

    @classmethod
    async def _batch_process_purchase_rows(cls, db: AsyncSession, rows: list) -> list[dict[str, Any]]:
        """
        批量处理采购合同行数据，使用批量查询减少数据库交互

        :param db: orm 对象
        :param rows: 采购合同行数据列表
        :return: 处理后的字典数据列表
        """
        from utils.camel_converter import ModelConverter
        from utils.time_format_util import timestamp_to_datetime
        
        processed_rows = []
        
        # 收集需要查询的用户ID和部门ID
        user_ids = set()
        dept_ids = set()
        
        for row in rows:
            if isinstance(row, (list, tuple)):
                purchase_obj = row[0]
            else:
                purchase_obj = row
            
            if hasattr(purchase_obj, '__table__'):
                row_dict = ModelConverter.to_dict(purchase_obj, by_alias=True)
            elif isinstance(purchase_obj, dict):
                row_dict = purchase_obj
            else:
                continue
            
            # 收集用户ID（包含归档人、作废人、终止人）- 优先检查驼峰格式（PageUtil.paginate 返回驼峰格式）
            for field in ['adminId', 'preparedUid', 'signUid', 'keeperUid', 'archiveUid', 'voidUid', 'stopUid']:
                val = row_dict.get(field)
                if val and int(val) > 0:
                    user_ids.add(int(val))
            
            # 收集部门ID
            did = row_dict.get('did')
            if did and int(did) > 0:
                dept_ids.add(int(did))
            
            processed_rows.append(row_dict)
        
        # 批量查询用户信息
        user_map = await cls._batch_get_users(db, user_ids)
        
        # 批量查询部门信息
        dept_map = await cls._batch_get_depts(db, dept_ids)
        
        # 填充扩展字段
        for i, row in enumerate(processed_rows):
            # 获取分类名称（从 JOIN 查询结果）
            if len(rows[i]) > 1:
                row['cateName'] = rows[i][1] or None
            else:
                row['cateName'] = None
            
            # 填充用户名称
            admin_id = row.get('adminId')
            row['adminName'] = user_map.get(int(admin_id)) if admin_id else None
            
            prepared_uid = row.get('preparedUid')
            row['preparedName'] = user_map.get(int(prepared_uid)) if prepared_uid else None
            
            sign_uid = row.get('signUid')
            row['signName'] = user_map.get(int(sign_uid)) if sign_uid else None
            
            keeper_uid = row.get('keeperUid')
            row['keeperName'] = user_map.get(int(keeper_uid)) if keeper_uid else None
            
            # 填充归档人名称
            archive_uid = row.get('archiveUid')
            row['archiveUidName'] = user_map.get(int(archive_uid)) if archive_uid else None
            
            # 填作废人名称
            void_uid = row.get('voidUid')
            row['voidUidName'] = user_map.get(int(void_uid)) if void_uid else None
            
            # 填充终止人名称
            stop_uid = row.get('stopUid')
            row['stopUidName'] = user_map.get(int(stop_uid)) if stop_uid else None
            
            # 填充部门名称
            did = row.get('did')
            row['deptName'] = dept_map.get(int(did)) if did else None
            
            # 添加客户字段别名（与普通合同保持一致）
            row['customerId'] = row.get('supplierId')
            row['customer'] = row.get('supplier')
            
            # 格式化时间字段
            for time_field in ['startTime', 'endTime', 'signTime']:
                val = row.get(time_field)
                if val and int(val) > 0:
                    row[f'{time_field}Str'] = timestamp_to_datetime(int(val), '%Y-%m-%d')
                else:
                    row[f'{time_field}Str'] = None
            
            for time_field in ['createTime', 'updateTime', 'archiveTime', 'stopTime', 'voidTime']:
                val = row.get(time_field)
                if val and int(val) > 0:
                    row[f'{time_field}Str'] = timestamp_to_datetime(int(val), '%Y-%m-%d %H:%M:%S')
                else:
                    row[f'{time_field}Str'] = None
        
        return processed_rows

    @classmethod
    async def _batch_get_users(cls, db: AsyncSession, user_ids: set) -> dict:
        """
        批量获取用户名称（不限制用户状态，用于显示历史操作人）

        :param db: orm 对象
        :param user_ids: 用户ID集合
        :return: 用户ID到名称的映射
        """
        if not user_ids:
            return {}
        
        from module_admin.entity.do.user_do import SysUser
        from sqlalchemy import select
        
        user_map = {}
        
        for user_id in user_ids:
            try:
                # 直接查询用户，不限制状态（用于显示归档人等历史操作人）
                user_info = (
                    (await db.execute(select(SysUser).where(SysUser.user_id == user_id)))
                    .scalars()
                    .first()
                )
                if user_info:
                    user_map[user_id] = user_info.nick_name or user_info.user_name
            except Exception as e:
                logger.error(f'批量查询用户失败: user_id={user_id}, error={e}')
        
        return user_map

    @classmethod
    async def _batch_get_depts(cls, db: AsyncSession, dept_ids: set) -> dict:
        """
        批量获取部门名称

        :param db: orm 对象
        :param dept_ids: 部门ID集合
        :return: 部门ID到名称的映射
        """
        if not dept_ids:
            return {}
        
        from module_admin.dao.dept_dao import DeptDao
        dept_map = {}
        
        for dept_id in dept_ids:
            try:
                dept_info = await DeptDao.get_dept_detail_by_id(db, dept_id)
                if dept_info:
                    dept_map[dept_id] = dept_info.dept_name
            except Exception as e:
                logger.error(f'批量查询部门失败: dept_id={dept_id}, error={e}')
        
        return dept_map

    @classmethod
    async def _process_purchase_row(cls, db: AsyncSession, row: Any) -> dict[str, Any]:
        """
        处理采购合同行数据，添加扩展字段

        :param db: orm 对象
        :param row: 采购合同行数据
        :return: 处理后的字典数据
        """
        from utils.camel_converter import ModelConverter
        from utils.time_format_util import timestamp_to_datetime
        
        if not isinstance(row, dict):
            if hasattr(row, '__table__'):
                row = ModelConverter.to_dict(row, by_alias=True)
            else:
                return row

        row_id = row.get('id')
        cate_id = row.get('cateId')
        prepared_uid = row.get('preparedUid')
        admin_id = row.get('adminId')
        did = row.get('did')
        sign_uid = row.get('signUid')
        keeper_uid = row.get('keeperUid')
        start_time = row.get('startTime')
        end_time = row.get('endTime')
        sign_time = row.get('signTime')
        create_time = row.get('createTime')
        update_time = row.get('updateTime')
        
        result = row.copy()

        result['cateName'] = None
        result['adminName'] = None
        result['preparedName'] = None
        result['deptName'] = None
        result['signName'] = None
        result['keeperName'] = None
        result['startTimeStr'] = None
        result['endTimeStr'] = None
        result['signTimeStr'] = None
        result['createTimeStr'] = None
        result['updateTimeStr'] = None

        if cate_id and int(cate_id) > 0:
            from module_admin.dao.contract_cate_dao import ContractCateDao
            try:
                cate_info = await ContractCateDao.get_contract_cate_detail_by_id(db, int(cate_id))
                if cate_info:
                    result['cateName'] = cate_info.title
                else:
                    logger.warning(f'采购列表 - 未找到合同分类 ID: {cate_id}')
            except Exception as e:
                logger.error(f'采购列表 - 查询合同分类名称失败: {e}, cate_id: {cate_id}')

        if admin_id and int(admin_id) > 0:
            from module_admin.dao.user_dao import UserDao
            admin_result = await UserDao.get_user_by_id(db, int(admin_id))
            if admin_result and admin_result.get('user_basic_info'):
                admin_info = admin_result['user_basic_info']
                result['adminName'] = admin_info.nick_name or admin_info.user_name

        if prepared_uid and int(prepared_uid) > 0:
            from module_admin.dao.user_dao import UserDao
            prepared_result = await UserDao.get_user_by_id(db, int(prepared_uid))
            if prepared_result and prepared_result.get('user_basic_info'):
                prepared_info = prepared_result['user_basic_info']
                result['preparedName'] = prepared_info.nick_name or prepared_info.user_name

        if did and int(did) > 0:
            from module_admin.dao.dept_dao import DeptDao
            dept_info = await DeptDao.get_dept_detail_by_id(db, int(did))
            if dept_info:
                result['deptName'] = dept_info.dept_name

        if sign_uid and int(sign_uid) > 0:
            from module_admin.dao.user_dao import UserDao
            sign_result = await UserDao.get_user_by_id(db, int(sign_uid))
            if sign_result and sign_result.get('user_basic_info'):
                sign_info = sign_result['user_basic_info']
                result['signName'] = sign_info.nick_name or sign_info.user_name

        if keeper_uid and int(keeper_uid) > 0:
            from module_admin.dao.user_dao import UserDao
            keeper_result = await UserDao.get_user_by_id(db, int(keeper_uid))
            if keeper_result and keeper_result.get('user_basic_info'):
                keeper_info = keeper_result['user_basic_info']
                result['keeperName'] = keeper_info.nick_name or keeper_info.user_name

        if start_time and int(start_time) > 0:
            result['startTimeStr'] = timestamp_to_datetime(int(start_time), '%Y-%m-%d')

        if end_time and int(end_time) > 0:
            result['endTimeStr'] = timestamp_to_datetime(int(end_time), '%Y-%m-%d')

        if sign_time and int(sign_time) > 0:
            result['signTimeStr'] = timestamp_to_datetime(int(sign_time), '%Y-%m-%d')

        if create_time and int(create_time) > 0:
            result['createTimeStr'] = timestamp_to_datetime(int(create_time), '%Y-%m-%d %H:%M:%S')

        if update_time and int(update_time) > 0:
            result['updateTimeStr'] = timestamp_to_datetime(int(update_time), '%Y-%m-%d %H:%M:%S')

        return result

    @classmethod
    async def add(cls, db: AsyncSession, model: dict[str, Any]):
        """
        新增采购合同

        :param db: orm 对象
        :param model: 采购合同模型字典
        :return:
        """
        db_model = OaPurchase(**model)
        db.add(db_model)
        await db.commit()
        await db.refresh(db_model)
        return db_model

    @classmethod
    async def update(cls, db: AsyncSession, model: dict[str, Any]):
        """
        更新采购合同

        :param db: orm 对象
        :param model: 采购合同模型字典
        :return:
        """
        from sqlalchemy import update
        result = await db.execute(
            update(OaPurchase)
            .values(**model)
            .where(OaPurchase.id == model.get('id'))
        )
        return result.rowcount

    @classmethod
    async def delete(cls, db: AsyncSession, purchase_id: int, update_time: int):
        """
        删除采购合同（逻辑删除）

        :param db: orm 对象
        :param purchase_id: 采购合同 ID
        :param update_time: 更新时间
        :return:
        """
        from sqlalchemy import update
        result = await db.execute(
            update(OaPurchase)
            .values(delete_time=update_time, update_time=update_time)
            .where(OaPurchase.id == purchase_id)
        )
        await db.commit()
        return result.rowcount

    @classmethod
    async def hard_delete_purchase(cls, db: AsyncSession, purchase_id: int) -> None:
        """
        物理删除采购合同（一步提交失败补偿删除用）

        :param db: orm 对象
        :param purchase_id: 采购合同 ID
        :return:
        """
        await db.execute(sa_delete(OaPurchase).where(OaPurchase.id == purchase_id))
        await db.commit()


    @classmethod
    async def get_by_id(cls, db: AsyncSession, purchase_id: int) -> OaPurchase | None:
        """
        根据 ID 获取采购合同详情

        :param db: orm 对象
        :param purchase_id: 采购合同 ID
        :return: 采购合同对象
        """
        query = select(OaPurchase).where(
            OaPurchase.id == purchase_id,
            OaPurchase.delete_time == 0
        )
        result = await db.execute(query)
        return result.scalar_one_or_none()

    @classmethod
    async def get_by_name(cls, db: AsyncSession, purchase_data: dict) -> OaPurchase | None:
        """
        根据名称获取采购合同（用于验重）

        :param db: orm 对象
        :param purchase_data: 采购合同数据
        :return: 采购合同对象
        """
        query = select(OaPurchase).where(
            OaPurchase.name == purchase_data.get('name'),
            OaPurchase.delete_time == 0
        )
        result = await db.execute(query)
        return result.scalar_one_or_none()

    @classmethod
    async def archive_purchase(cls, db: AsyncSession, purchase_id: int, archive_uid: int, archive_time: int) -> int:
        """
        归档采购合同

        :param db: orm 对象
        :param purchase_id: 采购合同 ID
        :param archive_uid: 归档人 ID
        :param archive_time: 归档时间
        :return: 影响行数
        """
        from sqlalchemy import update
        result = await db.execute(
            update(OaPurchase)
            .values(
                archive_uid=archive_uid,
                archive_time=archive_time,
                update_time=archive_time
            )
            .where(OaPurchase.id == purchase_id)
        )
        await db.commit()
        return result.rowcount


# -----------------------首页统计功能------------------------
    @classmethod
    async def get_purchase_count(cls, db: AsyncSession, user_id:int, is_admin: bool = False):
        """
        获取用户采购合同统计信息

        :param user_id: 用户ID
        :param is_admin: 是否为超级管理员
        :param db: orm 对象
        :return: 采购合同数量
        """
        from sqlalchemy import or_
        
        query = select(func.count()).select_from(OaPurchase).where(
            OaPurchase.delete_time == 0, 
            OaPurchase.archive_time == 0,  # 排除归档的
            OaPurchase.check_status != 3  # 排除审核不通过的
        )
        
        # 如果不是超级管理员，添加用户权限过滤条件
        if not is_admin:
            query = query.where(
                or_(
                    OaPurchase.admin_id == user_id,  # 我创建的
                    OaPurchase.sign_uid == user_id,  # 我是签订人的
                    find_in_set(str(user_id), OaPurchase.share_ids)  # 共享给我的
                )
            )
        
        result = await db.execute(query)
        count = result.scalar()
        return count

    @classmethod
    async def get_wait_check_count(cls, db: AsyncSession, user_id: int):
        """
        获取待审采购合同数量

        :param db: orm 对象
        :param user_id: 用户 ID
        :return: 待审采购合同数量
        """
        query = select(func.count()).select_from(OaPurchase).where(
            OaPurchase.delete_time == 0,
            OaPurchase.check_status == 1,
            find_in_set(str(user_id), OaPurchase.check_uids),
        )
        result = await db.execute(query)
        count = result.scalar()
        return count