from datetime import datetime
from typing import Any

from sqlalchemy import and_, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_admin.entity.do.supplier_do import OaSupplier
from module_admin.entity.do.supplier_contact_do import OaSupplierContact
from module_admin.entity.vo.supplier_vo import SupplierModel, SupplierPageQueryModel
from module_admin.entity.vo.supplier_contact_vo import AddSupplierContactModel
from utils.log_util import logger
from utils.page_util import PageUtil
from utils.sql_util import like_text


class SupplierDao:
    """
    供应商管理模块数据库操作层
    """

    @classmethod
    async def get_supplier_detail_by_id(cls, db: AsyncSession, supplier_id: int) -> dict[str, Any] | None:
        """
        根据供应商 id 获取供应商详细信息（包含联系人列表）

        :param db: orm 对象
        :param supplier_id: 供应商 id
        :return: 供应商信息对象（包含联系人列表）
        """
        # 查询供应商主表信息
        supplier_info = (
            (await db.execute(select(OaSupplier).where(OaSupplier.id == supplier_id)))
            .scalars()
            .first()
        )

        if not supplier_info:
            return None

        # 查询联系人列表
        contact_list = (
            (await db.execute(
                select(OaSupplierContact)
                .where(
                    OaSupplierContact.sid == supplier_id,
                    OaSupplierContact.delete_time == 0
                )
                .order_by(OaSupplierContact.is_default.desc(), OaSupplierContact.create_time.asc())
            ))
            .scalars()
            .all()
        )

        # 转换为字典列表
        contacts = []
        for contact in contact_list:
            contact_dict = {
                'id': contact.id,
                'sid': contact.sid,
                'is_default': contact.is_default,
                'name': contact.name,
                'sex': contact.sex,
                'mobile': contact.mobile,
                'qq': contact.qq,
                'wechat': contact.wechat,
                'email': contact.email,
                'nickname': contact.nickname,
                'department': contact.department,
                'position': contact.position,
                'admin_id': contact.admin_id,
                'create_time': contact.create_time,
                'update_time': contact.update_time,
                'delete_time': contact.delete_time,
            }
            contacts.append(contact_dict)

        return {
            'supplier': supplier_info,
            'contact_list': contacts
        }

    @classmethod
    async def get_supplier_detail_by_info(cls, db: AsyncSession, supplier: SupplierModel) -> OaSupplier | None:
        """
        根据供应商参数获取供应商信息

        :param db: orm 对象
        :param supplier: 供应商参数对象
        :return: 供应商信息对象
        """
        query_conditions = []
        if supplier.title:
            query_conditions.append(OaSupplier.title == supplier.title)

        if query_conditions:
            supplier_info = (
                (await db.execute(select(OaSupplier).where(and_(*query_conditions))))
                .scalars()
                .first()
            )
        else:
            supplier_info = None

        return supplier_info

    @classmethod
    async def get_supplier_list(
            cls, db: AsyncSession, query_object: SupplierPageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取供应商列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 供应商列表信息对象
        """
        query = (
            select(OaSupplier)
            .where(
                OaSupplier.delete_time == 0,
                (like_text(OaSupplier.id, query_object.keywords) |
                 OaSupplier.title.like(f'%{query_object.keywords}%')) if query_object.keywords else True,
                OaSupplier.status == query_object.status if query_object.status is not None else True,
                )
            .order_by(OaSupplier.sort.asc(), OaSupplier.create_time.desc())
            .distinct()
        )
        supplier_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return supplier_list

    @classmethod
    async def add_supplier_dao(cls, db: AsyncSession, supplier: SupplierModel) -> OaSupplier:
        """
        新增供应商数据库操作

        :param db: orm 对象
        :param supplier: 供应商对象
        :return:
        """
        supplier_dict = supplier.model_dump(by_alias=False, exclude={'contact_list'})
        db_supplier = OaSupplier(**supplier_dict)
        db.add(db_supplier)
        await db.flush()

        return db_supplier

    @classmethod
    async def edit_supplier_dao(cls, db: AsyncSession, supplier: dict) -> None:
        """
        编辑供应商数据库操作

        :param db: orm 对象
        :param supplier: 需要更新的供应商字典
        :return:
        """
        await db.execute(update(OaSupplier), [supplier])

    @classmethod
    async def delete_supplier_dao(cls, db: AsyncSession, supplier: SupplierModel, del_type: int = 0) -> None:
        """
        删除供应商数据库操作（逻辑删除）

        :param db: orm 对象
        :param supplier: 供应商对象
        :param del_type: 删除类型
        :return:
        """
        update_time = supplier.update_time if supplier.update_time is not None else int(datetime.now().timestamp())
        delete_time = update_time
        await db.execute(
            update(OaSupplier)
            .where(OaSupplier.id.in_([supplier.id]))
            .values(status=-1, update_time=update_time, delete_time=delete_time)
        )

    @classmethod
    async def disable_supplier_dao(cls, db: AsyncSession, supplier: SupplierModel) -> None:
        """
        禁用供应商数据库操作

        :param db: orm 对象
        :param supplier: 供应商对象
        :return:
        """
        update_time = supplier.update_time if supplier.update_time is not None else int(datetime.now().timestamp())
        await db.execute(
            update(OaSupplier)
            .where(OaSupplier.id == supplier.id)
            .values(status=0, update_time=update_time)
        )

    @classmethod
    async def enable_supplier_dao(cls, db: AsyncSession, supplier: SupplierModel) -> None:
        """
        启用供应商数据库操作

        :param db: orm 对象
        :param supplier: 供应商对象
        :return:
        """
        update_time = supplier.update_time if supplier.update_time is not None else int(datetime.now().timestamp())
        await db.execute(
            update(OaSupplier)
            .where(OaSupplier.id == supplier.id)
            .values(status=1, update_time=update_time)
        )

    @classmethod
    async def add_supplier_contact_dao(cls, db: AsyncSession, contact: AddSupplierContactModel) -> OaSupplierContact:
        """
        新增供应商联系人数据库操作

        :param db: orm 对象
        :param contact: 联系人对象
        :return:
        """
        current_time = int(datetime.now().timestamp())
        
        # 构建联系数字典，使用 model_dump 获取所有字段
        contact_dict = contact.model_dump(by_alias=False)
        
        # 确保所有必填字段有正确的默认值
        db_contact_data = {
            'sid': contact_dict.get('sid') or 0,
            'is_default': contact_dict.get('is_default') or 0,
            'name': contact_dict.get('name') or '',
            'sex': contact_dict.get('sex') or 0,
            'mobile': contact_dict.get('mobile') or '',
            'qq': contact_dict.get('qq') or '',
            'wechat': contact_dict.get('wechat') or '',
            'email': contact_dict.get('email') or '',
            'nickname': contact_dict.get('nickname') or '',
            'department': contact_dict.get('department') or '',
            'position': contact_dict.get('position') or '',
            'admin_id': contact_dict.get('admin_id') or 0,
            'create_time': contact_dict.get('create_time') or current_time,
            'update_time': contact_dict.get('update_time') or current_time,
            'delete_time': contact_dict.get('delete_time') or 0,
        }
        
        logger.info(f'插入联系人数据：{db_contact_data}')
        
        db_contact = OaSupplierContact(**db_contact_data)
        db.add(db_contact)
        await db.flush()

        return db_contact

    @classmethod
    async def get_supplier_contacts_by_sid(cls, db: AsyncSession, sid: int) -> list[dict[str, Any]]:
        """
        根据供应商 ID 获取联系人列表

        :param db: orm 对象
        :param sid: 供应商 ID
        :return: 联系人列表
        """
        contact_list = (
            (await db.execute(
                select(OaSupplierContact)
                .where(
                    OaSupplierContact.sid == sid,
                    OaSupplierContact.delete_time == 0
                )
                .order_by(OaSupplierContact.is_default.desc(), OaSupplierContact.create_time.asc())
            ))
            .scalars()
            .all()
        )

        contacts = []
        for contact in contact_list:
            contact_dict = {
                'id': contact.id,
                'sid': contact.sid,
                'is_default': contact.is_default,
                'name': contact.name,
                'sex': contact.sex,
                'mobile': contact.mobile,
                'qq': contact.qq,
                'wechat': contact.wechat,
                'email': contact.email,
                'nickname': contact.nickname,
                'department': contact.department,
                'position': contact.position,
                'admin_id': contact.admin_id,
                'create_time': contact.create_time,
                'update_time': contact.update_time,
                'delete_time': contact.delete_time,
            }
            contacts.append(contact_dict)

        return contacts

    @classmethod
    async def edit_supplier_contact_dao(cls, db: AsyncSession, contact: AddSupplierContactModel) -> None:
        """
        编辑供应商联系人数据库操作

        :param db: orm 对象
        :param contact: 联系人对象
        :return:
        """
        contact_dict = contact.model_dump(by_alias=False, exclude_none=True)
        contact_id = contact_dict.pop('id', None)
        
        if contact_id:
            await db.execute(
                update(OaSupplierContact)
                .where(OaSupplierContact.id == contact_id)
                .values(**contact_dict)
            )

    @classmethod
    async def delete_supplier_contact_dao(cls, db: AsyncSession, contact_id: int, update_time: int) -> None:
        """
        删除供应商联系人数据库操作（软删除）

        :param db: orm 对象
        :param contact_id: 联系人 ID
        :param update_time: 更新时间
        :return:
        """
        await db.execute(
            update(OaSupplierContact)
            .where(OaSupplierContact.id == contact_id)
            .values(delete_time=update_time, update_time=update_time)
        )
