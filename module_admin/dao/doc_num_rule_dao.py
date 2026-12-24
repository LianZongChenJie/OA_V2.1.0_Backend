from typing import Any

from sqlalchemy import and_, delete, func, or_, select, update
from sqlalchemy.ext.asyncio import AsyncSession

from common.vo import PageModel
from module_admin.entity.do.doc_num_rule_do import OaDocNumRule, OaDocNumRuleNo
from module_admin.entity.do.user_do import SysUser
from module_admin.entity.vo.doc_num_rule_vo import (
    DocNumRuleModel,
    DocNumRuleNoModel,
    DocNumRuleNoPageQueryModel,
    DocNumRulePageQueryModel,
)
from utils.page_util import PageUtil


class DocNumRuleDao:
    """
    文号规则模块数据库操作层
    """

    @classmethod
    async def get_rule_detail_by_id(cls, db: AsyncSession, rule_id: int) -> OaDocNumRule | None:
        """
        根据文号规则 ID 获取详细信息

        :param db: orm 对象
        :param rule_id: 文号规则 ID
        :return: 文号规则信息对象
        """
        rule_info = (
            (await db.execute(select(OaDocNumRule).where(OaDocNumRule.id == rule_id))).scalars().first()
        )

        return rule_info

    @classmethod
    async def get_rule_detail_by_title(cls, db: AsyncSession, title: str) -> OaDocNumRule | None:
        """
        根据文号规则名称获取详细信息

        :param db: orm 对象
        :param title: 文号规则名称（唯一）
        :return: 文号规则信息对象
        """
        rule_info = (
            (await db.execute(select(OaDocNumRule).where(OaDocNumRule.title == title))).scalars().first()
        )

        return rule_info

    @classmethod
    async def get_rule_detail_by_info(cls, db: AsyncSession, rule: DocNumRuleModel) -> OaDocNumRule | None:
        """
        根据规则名称或规则前缀+编码获取文号规则信息

        :param db: orm 对象
        :param rule: 文号规则参数对象
        :return: 文号规则信息对象
        """
        conditions = []
        if rule.title:
            conditions.append(OaDocNumRule.title == rule.title)
        if rule.prefix and rule.code:
            conditions.append(and_(OaDocNumRule.prefix == rule.prefix,
                                   OaDocNumRule.code == rule.code))

        if not conditions:
            return None

        rule_info = (
            (await db.execute(select(OaDocNumRule).where(or_(*conditions)))).scalars().first()
        )

        return rule_info

    @classmethod
    async def get_rule_list(
            cls, db: AsyncSession, query_object: DocNumRulePageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取文号规则列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 文号规则列表信息对象
        """
        conditions = []

        # 添加名称模糊搜索
        if query_object.title:
            conditions.append(OaDocNumRule.title.like(f'%{query_object.title}%'))

        # 添加编码模糊搜索
        if query_object.code:
            conditions.append(OaDocNumRule.code.like(f'%{query_object.code}%'))

        # 添加规则类型过滤
        if query_object.cate is not None:
            conditions.append(OaDocNumRule.cate == query_object.cate)

        # 添加状态过滤
        if query_object.status is not None:
            conditions.append(OaDocNumRule.status == query_object.status)

        query = select(OaDocNumRule).where(*conditions).order_by(OaDocNumRule.id.asc())
        rule_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return rule_list

    @classmethod
    async def add_rule_dao(cls, db: AsyncSession, rule: DocNumRuleModel) -> OaDocNumRule:
        """
        新增文号规则数据库操作

        :param db: orm 对象
        :param rule: 文号规则对象
        :return: 新增的文号规则对象
        """
        db_rule = OaDocNumRule(**rule.model_dump(exclude={'cate_name'}))
        db.add(db_rule)
        await db.flush()

        return db_rule

    @classmethod
    async def edit_rule_dao(cls, db: AsyncSession, rule_id: int, rule: dict) -> None:
        """
        编辑文号规则数据库操作

        :param db: orm 对象
        :param rule_id: 文号规则 ID
        :param rule: 需要更新的文号规则字典
        :return:
        """
        await db.execute(update(OaDocNumRule).where(OaDocNumRule.id == rule_id).values(**rule))

    @classmethod
    async def delete_rule_dao(cls, db: AsyncSession, rule_id: int) -> None:
        """
        删除文号规则数据库操作

        :param db: orm 对象
        :param rule_id: 文号规则 ID
        :return:
        """
        await db.execute(delete(OaDocNumRule).where(OaDocNumRule.id == rule_id))

    @classmethod
    async def get_doc_num_list(
            cls, db: AsyncSession, query_object: DocNumRuleNoPageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        根据查询参数获取已生成的文号列表信息

        :param db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 已生成的文号列表信息对象
        """
        conditions = []

        # 添加文号规则过滤
        if query_object.rule_id is not None:
            conditions.append(OaDocNumRuleNo.rule_id == query_object.rule_id)

        # 添加所属年份过滤
        if query_object.doc_year is not None:
            conditions.append(OaDocNumRuleNo.doc_year == query_object.doc_year)

        # 添加文号名称模糊搜索
        if query_object.name:
            conditions.append(OaDocNumRuleNo.name.like(f'%{query_object.name}%'))

        conditions.append(OaDocNumRuleNo.business_id != 0)
        query = (
            select(
                OaDocNumRuleNo.id,
                OaDocNumRuleNo.rule_id,
                OaDocNumRuleNo.name,
                OaDocNumRuleNo.doc_year,
                OaDocNumRuleNo.serial,
                OaDocNumRuleNo.business_table,
                OaDocNumRuleNo.business_id,
                OaDocNumRuleNo.admin_id,
                func.coalesce(SysUser.nick_name, SysUser.user_name).label('admin_name'),
                OaDocNumRuleNo.create_time,
            )
            .outerjoin(SysUser, SysUser.user_id == OaDocNumRuleNo.admin_id)
            .where(*conditions)
            .order_by(OaDocNumRuleNo.id.desc())
        )
        doc_num_list: PageModel | list[dict[str, Any]] = await PageUtil.paginate(
            db, query, query_object.page_num, query_object.page_size, is_page
        )

        return doc_num_list

    @classmethod
    async def count_doc_num_by_rule_id(cls, db: AsyncSession, rule_id: int) -> int:
        """
        统计指定文号规则已生成的文号数量

        :param db: orm 对象
        :param rule_id: 文号规则 ID
        :return: 已生成的文号数量
        """
        doc_num_count = (
            await db.execute(select(func.count()).select_from(OaDocNumRuleNo).where(OaDocNumRuleNo.rule_id == rule_id))
        ).scalar()

        return doc_num_count or 0

    @classmethod
    async def get_max_doc_num_serial(cls, db: AsyncSession, rule_id: int, doc_num_pattern: str) -> int | None:
        """
        获取指定规则在当前时间周期文号格式下已生成的最大序号

        :param db: orm 对象
        :param rule_id: 文号规则 ID
        :param doc_num_pattern: 完整文号 LIKE 匹配模式，序号使用等宽下划线占位
        :return: 最大序号
        """
        max_serial = (
            await db.execute(
                select(func.max(OaDocNumRuleNo.serial)).where(
                    OaDocNumRuleNo.rule_id == rule_id,
                    OaDocNumRuleNo.name.like(doc_num_pattern, escape='\\'),
                )
            )
        ).scalar()

        return max_serial

    @classmethod
    async def get_doc_num_detail_by_business(
            cls,
            db: AsyncSession,
            business_table: str,
            business_id: int,
            rule_id: int | None = None,
            exclude_id: int | None = None,
    ) -> OaDocNumRuleNo | None:
        """
        根据业务表名和业务数据 ID 获取已关联的文号信息

        :param db: orm 对象
        :param business_table: 业务表名
        :param business_id: 业务数据 ID
        :param rule_id: 文号规则 ID，传入时按规则 + 业务表名 + 业务数据 ID 查询
        :param exclude_id: 需要排除的文号 ID，用于唯一性校验时排除自身
        :return: 已生成的文号对象
        """
        conditions = [
            OaDocNumRuleNo.business_table == business_table,
            OaDocNumRuleNo.business_id == business_id,
        ]
        if rule_id is not None:
            conditions.append(OaDocNumRuleNo.rule_id == rule_id)
        if exclude_id is not None:
            conditions.append(OaDocNumRuleNo.id != exclude_id)

        doc_num_info = (
            (
                await db.execute(
                    select(OaDocNumRuleNo).where(*conditions).order_by(OaDocNumRuleNo.id.desc())
                )
            )
            .scalars()
            .first()
        )

        return doc_num_info

    @classmethod
    async def get_doc_num_detail_by_name(cls, db: AsyncSession, name: str) -> OaDocNumRuleNo | None:
        """
        根据文号名称获取已生成的文号信息

        :param db: orm 对象
        :param name: 文号名称
        :return: 已生成的文号对象
        """
        doc_num_info = (
            (
                await db.execute(
                    select(OaDocNumRuleNo)
                    .where(OaDocNumRuleNo.name == name)
                    .order_by(OaDocNumRuleNo.id.desc())
                )
            )
            .scalars()
            .first()
        )

        return doc_num_info

    @classmethod
    async def edit_doc_num_dao(cls, db: AsyncSession, doc_num_id: int, doc_num: dict) -> None:
        """
        编辑已生成的文号数据库操作

        :param db: orm 对象
        :param doc_num_id: 文号 ID
        :param doc_num: 需要更新的文号字典
        :return:
        """
        await db.execute(update(OaDocNumRuleNo).where(OaDocNumRuleNo.id == doc_num_id).values(**doc_num))

    @classmethod
    async def add_doc_num_dao(cls, db: AsyncSession, doc_num: DocNumRuleNoModel) -> OaDocNumRuleNo:
        """
        新增已生成的文号数据库操作

        :param db: orm 对象
        :param doc_num: 已生成的文号对象
        :return: 新增的文号对象
        """
        db_doc_num = OaDocNumRuleNo(**doc_num.model_dump(exclude={'business_title', 'admin_name'}))
        db.add(db_doc_num)
        await db.flush()

        return db_doc_num
