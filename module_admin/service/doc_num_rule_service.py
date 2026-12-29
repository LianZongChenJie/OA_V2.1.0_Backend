import re
from datetime import datetime
from typing import Any

from fastapi import Request
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError
from sqlalchemy.ext.asyncio import AsyncSession

from common.constant import CommonConstant
from common.vo import CrudResponseModel, PageModel
from exceptions.exception import ServiceException
from module_admin.dao.doc_num_rule_dao import DocNumRuleDao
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
from utils.common_util import CamelCaseUtil
from utils.time_format_util import (
    DOC_NUM_RULE_FORMAT_ERROR_MESSAGE,
    TIME_FORMAT_ERROR_MESSAGE,
    build_strftime_format,
    normalize_doc_num_rule_format,
    render_doc_num_rule_format,
    timestamp_to_datetime,
)


class DocNumRuleService:
    """
    文号规则服务层
    """

    # 文号规则类型：1 发文 2 收文
    CATE_NAME_MAP = {1: '发文', 2: '收文'}

    # 业务表名白名单：仅允许字母、数字、下划线，避免拼接 SQL 造成注入
    BUSINESS_TABLE_PATTERN = re.compile(r'^[A-Za-z0-9_]+$')

    # 文号序号默认位数，未配置起始序号时按 4 位补零（最大可生成 9999 个）
    DEFAULT_SERIAL_WIDTH = 4

    @classmethod
    def normalize_start_no(cls, start_no: str | None) -> str:
        """
        校验并规范化文号起始序号 service，保留前导零以确定序号位数

        :param start_no: 文号起始序号，如 0001、00001
        :return: 数字字符串形式的起始序号
        """
        normalized_start_no = str(start_no if start_no is not None else '').strip()
        if not normalized_start_no:
            return '0' * cls.DEFAULT_SERIAL_WIDTH
        if not normalized_start_no.isdigit():
            raise ServiceException(message='文号起始序号只能由数字组成')

        return normalized_start_no

    @classmethod
    def get_serial_width(cls, start_no: str | None) -> int:
        """
        获取文号序号位数 service，如 0001 为 4 位、00001 为 5 位

        :param start_no: 文号起始序号
        :return: 序号位数
        """
        return len(cls.normalize_start_no(start_no))

    @classmethod
    def normalize_rule_code(cls, code: str | None) -> str:
        """
        校验并保存文号规则编码为时间格式化编码 service

        :param code: 文号规则编码
        :return: 统一的文号规则编码
        """
        normalized_code = (code or '').strip()
        try:
            build_strftime_format(normalized_code)
        except ValueError as e:
            raise ServiceException(message=TIME_FORMAT_ERROR_MESSAGE) from e

        return normalized_code

    @classmethod
    def format_rule_code(cls, code: str | None, moment: datetime | None = None) -> str:
        """
        将文号规则编码中的时间占位符替换为实际时间，如 YYYYMMDD -> 20261222

        :param code: 文号规则编码
        :param moment: 格式化的时间，默认当前时间
        :return: 格式化后的编码
        """
        moment = moment or datetime.now()
        try:
            strftime_format = build_strftime_format(code)
        except ValueError as e:
            raise ServiceException(message=TIME_FORMAT_ERROR_MESSAGE) from e

        return moment.strftime(strftime_format)

    @classmethod
    def normalize_rule_format(cls, rule_format: str | None) -> str:
        """
        校验并规范化文号规则格式 service

        :param rule_format: 文号规则格式
        :return: 规范化后的文号规则格式
        """
        try:
            return normalize_doc_num_rule_format(rule_format)
        except ValueError as e:
            raise ServiceException(message=DOC_NUM_RULE_FORMAT_ERROR_MESSAGE) from e

    @classmethod
    def build_rule_text(
            cls, prefix: str, code: str, start_no: str | None = None, rule_format: str | None = None
    ) -> str:
        """
        构建文号规则文本，形如 JZ+YYYYMMDD+0000 或 123+JZ+YYYYMMDD+0000

        :param prefix: 文号规则前缀
        :param code: 文号规则编码（时间格式化，如 YYYYMMDD）
        :param start_no: 文号起始序号，决定序号位数
        :param rule_format: 文号规则格式，默认 prefix+code+start_no
        :return: 文号规则文本
        """
        return render_doc_num_rule_format(
            rule_format, prefix, code, cls.normalize_start_no(start_no), separator='+'
        )

    @classmethod
    def build_doc_num_name(cls, rule_info: DocNumRuleModel, serial: int, moment: datetime | None = None) -> str:
        """
        根据文号规则格式生成文号名称，形如 JZ202612220001 或 123JZ202612220001

        :param rule_info: 文号规则信息
        :param serial: 时间周期内序号
        :param moment: 格式化的时间，默认当前时间
        :return: 文号名称
        """
        serial_width = cls.get_serial_width(rule_info.start_no)

        return render_doc_num_rule_format(
            rule_info.rule_format,
            rule_info.prefix,
            cls.format_rule_code(rule_info.code, moment),
            f'{serial:0{serial_width}d}',
        )

    @classmethod
    def build_doc_num_period_pattern(cls, rule_info: DocNumRuleModel, moment: datetime | None = None) -> str:
        """
        构建当前时间周期的文号 LIKE 匹配模式，序号使用等宽下划线占位

        :param rule_info: 文号规则信息
        :param moment: 格式化的时间，默认当前时间
        :return: 转义固定内容后的文号匹配模式
        """
        rule_parts = cls.normalize_rule_format(rule_info.rule_format).split('+')
        dynamic_values = {
            'prefix': rule_info.prefix or '',
            'code': cls.format_rule_code(rule_info.code, moment),
        }
        serial_width = cls.get_serial_width(rule_info.start_no)
        pattern_parts = []
        for part in rule_parts:
            if part == 'start_no':
                pattern_parts.append('_' * serial_width)
                continue
            value = dynamic_values.get(part, part)
            pattern_parts.append(value.replace('\\', '\\\\').replace('%', '\\%').replace('_', '\\_'))

        return ''.join(pattern_parts)

    @classmethod
    async def get_rule_list_services(
            cls, query_db: AsyncSession, query_object: DocNumRulePageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        获取文号规则列表信息 service

        :param query_db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 文号规则列表信息对象
        """
        rule_list_result = await DocNumRuleDao.get_rule_list(query_db, query_object, is_page)

        rows = rule_list_result.rows if is_page and hasattr(rule_list_result, 'rows') else rule_list_result
        for row in rows or []:
            if isinstance(row, dict):
                row['cateName'] = cls.CATE_NAME_MAP.get(row.get('cate'), '')

        return rule_list_result

    @classmethod
    async def check_rule_unique_services(cls, query_db: AsyncSession, page_object: DocNumRuleModel) -> bool:
        """
        校验文号规则名称和编码是否唯一 service

        :param query_db: orm 对象
        :param page_object: 文号规则对象
        :return: 校验结果
        """
        rule_id = -1 if page_object.id is None else page_object.id
        rule_info = await DocNumRuleDao.get_rule_detail_by_info(query_db, page_object)
        if rule_info and rule_info.id != rule_id:
            return CommonConstant.NOT_UNIQUE

        return CommonConstant.UNIQUE

    @classmethod
    async def add_rule_services(
            cls, request: Request, query_db: AsyncSession, page_object: AddDocNumRuleModel, current_user_id: int = 0
    ) -> CrudResponseModel:
        """
        新增文号规则 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 新增文号规则对象
        :param current_user_id: 当前登录用户 ID
        :return: 新增文号规则校验结果
        """
        code = cls.normalize_rule_code(page_object.code)
        page_object.code = code
        rule_format = cls.normalize_rule_format(page_object.rule_format)
        page_object.rule_format = rule_format

        if not await cls.check_rule_unique_services(query_db, page_object):
            raise ServiceException(message=f'新增文号规则{page_object.title}失败，规则名称或编码已存在')

        try:
            current_time = int(datetime.now().timestamp())
            start_no = cls.normalize_start_no(page_object.start_no)
            add_rule = DocNumRuleModel(
                title=page_object.title,
                cate=page_object.cate if page_object.cate is not None else 1,
                prefix=page_object.prefix,
                code=code,
                rule_format=rule_format,
                business_table=page_object.business_table or '',
                start_no=start_no,
                rule=cls.build_rule_text(page_object.prefix, code, start_no, rule_format),
                status=page_object.status if page_object.status is not None else 1,
                admin_id=current_user_id,
                create_time=current_time,
                update_time=current_time,
            )
            await DocNumRuleDao.add_rule_dao(query_db, add_rule)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='新增成功')
        except IntegrityError as e:
            await query_db.rollback()
            raise ServiceException(message=f'新增文号规则{page_object.title}失败，规则名称或编码已存在') from e
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def edit_rule_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditDocNumRuleModel
    ) -> CrudResponseModel:
        """
        编辑文号规则 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 编辑文号规则对象
        :return: 编辑文号规则校验结果
        """
        rule_info = await cls.rule_detail_services(query_db, page_object.id)

        if not rule_info.id:
            raise ServiceException(message='文号规则不存在')

        page_object.code = cls.normalize_rule_code(page_object.code)
        if page_object.rule_format is not None:
            page_object.rule_format = cls.normalize_rule_format(page_object.rule_format)

        if not await cls.check_rule_unique_services(query_db, page_object):
            raise ServiceException(message=f'修改文号规则{page_object.title}失败，规则名称或编码已存在')

        try:
            edit_rule = page_object.model_dump(exclude_unset=True, exclude={'cate_name', 'id'})

            if 'start_no' in edit_rule:
                edit_rule['start_no'] = cls.normalize_start_no(edit_rule['start_no'])

            # 前缀、编码、起始序号或规则格式变更时同步刷新文号规则文本
            if any(field in edit_rule for field in ('prefix', 'code', 'start_no', 'rule_format')):
                edit_rule['rule'] = cls.build_rule_text(
                    edit_rule.get('prefix', rule_info.prefix),
                    edit_rule.get('code', rule_info.code),
                    edit_rule.get('start_no', rule_info.start_no),
                    edit_rule.get('rule_format', rule_info.rule_format),
                )

            edit_rule['update_time'] = int(datetime.now().timestamp())
            await DocNumRuleDao.edit_rule_dao(query_db, page_object.id, edit_rule)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='更新成功')
        except IntegrityError as e:
            await query_db.rollback()
            raise ServiceException(message=f'修改文号规则{page_object.title}失败，规则名称或编码已存在') from e
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def delete_rule_services(
            cls, request: Request, query_db: AsyncSession, page_object: DeleteDocNumRuleModel
    ) -> CrudResponseModel:
        """
        删除文号规则 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 删除文号规则对象
        :return: 删除文号规则校验结果
        """
        if not page_object.id:
            raise ServiceException(message='传入文号规则 id 为空')

        rule_info = await cls.rule_detail_services(query_db, page_object.id)
        if not rule_info.id:
            raise ServiceException(message='文号规则不存在')

        # 已生成文号的规则不允许删除，避免已生成的文号失去来源
        if await DocNumRuleDao.count_doc_num_by_rule_id(query_db, page_object.id):
            raise ServiceException(message=f'文号规则{rule_info.title}已生成文号，不允许删除')

        try:
            await DocNumRuleDao.delete_rule_dao(query_db, page_object.id)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='删除成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def set_rule_status_services(
            cls, request: Request, query_db: AsyncSession, page_object: EditDocNumRuleModel
    ) -> CrudResponseModel:
        """
        设置文号规则状态 service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 设置文号规则状态对象
        :return: 设置文号规则状态校验结果
        """
        rule_info = await cls.rule_detail_services(query_db, page_object.id)

        if not rule_info.id:
            raise ServiceException(message='文号规则不存在')

        if page_object.status is None:
            raise ServiceException(message='传入状态为空')

        try:
            await DocNumRuleDao.edit_rule_dao(
                query_db,
                page_object.id,
                {'status': page_object.status, 'update_time': int(datetime.now().timestamp())},
            )
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='操作成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def rule_detail_services(cls, query_db: AsyncSession, rule_id: int) -> DocNumRuleModel:
        """
        获取文号规则详细信息 service

        :param query_db: orm 对象
        :param rule_id: 文号规则 ID
        :return: 文号规则 ID 对应的信息
        """
        rule_info = await DocNumRuleDao.get_rule_detail_by_id(query_db, rule_id)
        result = DocNumRuleModel(**CamelCaseUtil.transform_result(rule_info)) if rule_info else DocNumRuleModel()
        result.cate_name = cls.CATE_NAME_MAP.get(result.cate, '')

        return result

    @classmethod
    async def get_rule_by_id_or_title_services(
            cls, query_db: AsyncSession, rule_id: int | None = None, title: str | None = None
    ) -> DocNumRuleModel:
        """
        按文号规则 ID 或文号规则名称（唯一）获取文号规则信息 service

        :param query_db: orm 对象
        :param rule_id: 文号规则 ID
        :param title: 文号规则名称
        :return: 文号规则信息
        """
        rule_title = (title or '').strip()
        if rule_id:
            rule_info = await cls.rule_detail_services(query_db, rule_id)
            if not rule_info.id:
                raise ServiceException(message='文号规则不存在')

            return rule_info
        if not rule_title:
            raise ServiceException(message='传入文号规则 ID 或文号规则名称为空')

        rule_do = await DocNumRuleDao.get_rule_detail_by_title(query_db, rule_title)
        if not rule_do:
            raise ServiceException(message=f'文号规则{rule_title}不存在')

        rule_info = DocNumRuleModel(**CamelCaseUtil.transform_result(rule_do))
        rule_info.cate_name = cls.CATE_NAME_MAP.get(rule_info.cate, '')

        return rule_info

    @classmethod
    async def create_doc_num_services(
            cls,
            query_db: AsyncSession,
            rule_id: int | None = None,
            doc_year: int | None = None,
            admin_id: int = 0,
            title: str | None = None,
            moment: datetime | None = None,
    ) -> DocNumRuleNoModel:
        """
        按文号规则生成新单号（不提交事务，供各业务新增/编辑等场景复用）service

        :param query_db: orm 对象
        :param rule_id: 文号规则 ID，与文号规则名称二选一
        :param doc_year: 所属年份，不传默认当前年份
        :param admin_id: 生成人员 ID
        :param title: 文号规则名称（唯一），与文号规则 ID 二选一
        :param moment: 指定生成时间，不传默认当前时间
        :return: 已生成的文号信息
        """
        rule_info = await cls.get_rule_by_id_or_title_services(query_db, rule_id, title)
        if rule_info.status == 0:
            raise ServiceException(message=f'文号规则{rule_info.title}已禁用，无法生成文号')

        # 兼容历史数据，生成前校验编码为时间格式，规则格式缺省时使用原拼接顺序
        rule_info.code = cls.normalize_rule_code(rule_info.code)
        rule_info.rule_format = cls.normalize_rule_format(rule_info.rule_format)

        now = moment or datetime.now()
        doc_year = doc_year or now.year
        # 序号按编码的时间周期重置，使用完整格式匹配，支持序号处于任意位置
        doc_num_pattern = cls.build_doc_num_period_pattern(rule_info, now)
        # 起始序号为数字字符串，位数决定序号补零位数与最大生成数量，如 0001 最多生成 9999 个
        start_no = cls.normalize_start_no(rule_info.start_no)
        max_serial = 10 ** len(start_no) - 1
        db_max_serial = await DocNumRuleDao.get_max_doc_num_serial(query_db, rule_info.id, doc_num_pattern)
        # 起始序号本身作为首个可用序号，如起始序号 0001 时首个文号为 0001
        serial = max((db_max_serial or 0) + 1, int(start_no))
        if serial > max_serial:
            raise ServiceException(
                message=f'文号规则{rule_info.title}起始序号为{start_no}，最多生成{max_serial}个文号，已超出上限'
            )

        doc_num = DocNumRuleNoModel(
            rule_id=rule_info.id,
            name=cls.build_doc_num_name(rule_info, serial, now),
            doc_year=doc_year,
            serial=serial,
            # 关联业务表名取自文号规则配置，生成时直接记录到已生成文号表
            business_table=rule_info.business_table or '',
            business_id=0,
            admin_id=admin_id or 0,
            create_time=int(now.timestamp()),
        )
        await DocNumRuleDao.add_doc_num_dao(query_db, doc_num)

        return doc_num

    @classmethod
    async def generate_doc_num_services(
            cls, request: Request, query_db: AsyncSession, page_object: GenerateDocNumRuleModel, admin_id: int = 0
    ) -> CrudResponseModel:
        """
        按文号规则生成新单号（第一步）service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 生成文号对象
        :param admin_id: 生成人员 ID
        :return: 生成文号校验结果
        """
        try:
            doc_num = await cls.create_doc_num_services(
                query_db,
                page_object.rule_id,
                page_object.doc_year,
                admin_id,
                page_object.title,
                page_object.datetime,
            )
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='生成成功', result=doc_num.name)
        except ServiceException:
            await query_db.rollback()
            raise
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def update_doc_num_services(
            cls, request: Request, query_db: AsyncSession, page_object: UpdateDocNumRuleNoModel
    ) -> CrudResponseModel:
        """
        根据单号更新已生成文号的关联业务名、业务数据 ID 等字段（第二步）service

        :param request: Request 对象
        :param query_db: orm 对象
        :param page_object: 更新已生成文号对象
        :return: 更新已生成文号校验结果
        """
        doc_num_name = (page_object.name or '').strip()
        if not doc_num_name:
            raise ServiceException(message='传入文号为空')

        doc_num_business_name = (page_object.business_name or '').strip()
        if not doc_num_business_name:
            raise ServiceException(message='传入关联业务名为空')

        doc_num_info = await DocNumRuleDao.get_doc_num_detail_by_name(query_db, doc_num_name)
        if not doc_num_info:
            raise ServiceException(message=f'文号{doc_num_name}不存在')

        update_values = page_object.model_dump(exclude_unset=True, exclude={'name'})
        update_values = {key: value for key, value in update_values.items() if value is not None}
        # 关联业务名按去除首尾空格后的值更新到已生成文号表
        update_values['business_name'] = doc_num_business_name
        if len(update_values) == 1:
            raise ServiceException(message='未传入需要更新的字段')

        # 同一文号规则、业务表名下不允许重复关联同一业务数据，未关联业务数据（business_id 为 0）时不校验
        business_id = update_values.get('business_id', doc_num_info.business_id)
        if business_id:
            duplicate_doc_num = await DocNumRuleDao.get_doc_num_detail_by_business(
                query_db,
                doc_num_info.business_table,
                business_id,
                doc_num_info.rule_id,
                doc_num_info.id,
            )
            if duplicate_doc_num:
                raise ServiceException(
                    message=f'业务表{doc_num_info.business_table}中业务数据{business_id}已关联文号'
                    f'{duplicate_doc_num.name}，不允许重复关联'
                )

        try:
            await DocNumRuleDao.edit_doc_num_dao(query_db, doc_num_info.id, update_values)
            await query_db.commit()
            return CrudResponseModel(is_success=True, message='更新成功')
        except Exception as e:
            await query_db.rollback()
            raise e

    @classmethod
    async def get_doc_num_list_services(
            cls, query_db: AsyncSession, query_object: DocNumRuleNoPageQueryModel, is_page: bool = False
    ) -> PageModel | list[dict[str, Any]]:
        """
        获取已生成的文号列表信息 service

        :param query_db: orm 对象
        :param query_object: 查询参数对象
        :param is_page: 是否开启分页
        :return: 已生成的文号列表信息对象
        """
        doc_num_list_result = await DocNumRuleDao.get_doc_num_list(query_db, query_object, is_page)

        rows = doc_num_list_result.rows if is_page and hasattr(doc_num_list_result, 'rows') else doc_num_list_result
        for row in rows or []:
            if isinstance(row, dict):
                row['businessTitle'] = await cls.get_business_title_services(
                    query_db, row.get('businessTable'), row.get('businessId')
                )
                row['adminName'] = row.get('adminName') or ''
                row['createTime'] = timestamp_to_datetime(row.get('createTime'))

        return doc_num_list_result

    @classmethod
    async def get_business_title_services(
            cls, query_db: AsyncSession, business_table: str | None, business_id: int | None
    ) -> str:
        """
        按业务表名和业务数据 ID 获取业务主题 service

        :param query_db: orm 对象
        :param business_table: 业务表名（完整表名，如 oa_official_docs）
        :param business_id: 业务数据 ID
        :return: 业务主题，表或数据不存在时返回空字符串
        """
        if not business_table or not business_id or not cls.BUSINESS_TABLE_PATTERN.match(business_table):
            return ''

        try:
            # 使用保存点，避免业务表不存在或缺少 title 字段时中断当前事务
            async with query_db.begin_nested():
                business_title = (
                    await query_db.execute(
                        text(f'select title from {business_table} where id = :business_id'),
                        {'business_id': business_id},
                    )
                ).scalar()
        except Exception:  # noqa: BLE001
            return ''

        return business_title or ''
