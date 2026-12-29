from datetime import datetime as DateTime
from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator, model_validator
from pydantic.alias_generators import to_camel
from pydantic_validation_decorator import NotBlank, Size, Xss

from utils.time_format_util import (
    DOC_NUM_RULE_FORMAT_ERROR_MESSAGE,
    TIME_FORMAT_ERROR_MESSAGE,
    build_strftime_format,
    normalize_doc_num_rule_format,
)


def normalize_business_table(value: str | None) -> str | None:
    """
    校验业务表名，按传入值原样保存，仅去除首尾空格

    :param value: 业务表名（完整的业务表名，如 oa_official_docs）
    :return: 业务表名
    """
    if not value:
        return value
    business_table = str(value).strip()
    if not all(char.isascii() and (char.isalnum() or char == '_') for char in business_table):
        raise ValueError('业务表名只能包含字母、数字、下划线')

    return business_table


class DocNumRuleModel(BaseModel):
    """
    文号规则表对应 pydantic 模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    id: int | None = Field(default=None, description='文号规则 ID')
    title: str | None = Field(default=None, description='文号规则名称')
    cate: Literal[1, 2] | None = Field(default=None, description='文号规则类型：1 发文 2 收文')
    prefix: str | None = Field(default=None, description='文号规则前缀')
    code: str | None = Field(
        default=None, description='文号规则编码（时间格式化，支持 YYYY、YY、MM、DD、HH、mm、ss，如 YYYYMMDD、YYYYMMDDHHmmss）'
    )
    rule_format: str | None = Field(
        default=None,
        description='文号规则格式，使用 + 分隔，prefix、code、start_no 为动态段，其余为固定值，默认 prefix+code+start_no',
    )
    business_table: str | None = Field(default=None, description='关联业务表名，供后续生成文号时关联业务数据')
    start_no: str | None = Field(
        default=None,
        description='文号起始序号（数字字符串，如 0001、00001，位数决定文号序号的补零位数与最大生成数量）',
    )
    rule: str | None = Field(default=None, description='文号规则文本，如 JZ+YYYYMMDD+0000')
    status: Literal[0, 1] | None = Field(default=None, description='状态：0 禁用 1 启用')
    admin_id: int | None = Field(default=None, description='创建人')
    create_time: int | None = Field(default=None, description='创建时间')
    update_time: int | None = Field(default=None, description='更新时间')

    # 扩展字段，用于列表和详情展示
    cate_name: str | None = Field(default=None, description='文号规则类型名称')

    @field_validator('cate', mode='before')
    @classmethod
    def validate_cate(cls, v):
        """将字符串类型的 cate 转换为整数"""
        if v is None or v == '':
            return None
        if isinstance(v, str):
            try:
                return int(v)
            except (ValueError, TypeError):
                return None
        return v

    @field_validator('status', mode='before')
    @classmethod
    def validate_status(cls, v):
        """将字符串类型的 status 转换为整数"""
        if v is None or v == '':
            return None
        if isinstance(v, str):
            try:
                return int(v)
            except (ValueError, TypeError):
                return None
        return v

    @field_validator('start_no', mode='before')
    @classmethod
    def validate_start_no(cls, v):
        """将起始序号统一为保留前导零的数字字符串，如 0001、00001"""
        if v is None or v == '':
            return None
        if isinstance(v, bool):
            raise ValueError('文号起始序号只能由数字组成')
        # 数字类型无法保留前导零，按默认 4 位补零，如 1 -> 0001
        if isinstance(v, int | float):
            return str(int(v)).zfill(4)
        start_no = str(v).strip()
        if not start_no.isdigit():
            raise ValueError('文号起始序号只能由数字组成')

        return start_no

    @Xss(field_name='title', message='文号规则名称不能包含脚本字符')
    @NotBlank(field_name='title', message='文号规则名称不能为空')
    @Size(field_name='title', min_length=0, max_length=100, message='文号规则名称长度不能超过 100 个字符')
    def get_title(self) -> str | None:
        return self.title

    @Xss(field_name='prefix', message='文号规则前缀不能包含脚本字符')
    @NotBlank(field_name='prefix', message='文号规则前缀不能为空')
    @Size(field_name='prefix', min_length=0, max_length=50, message='文号规则前缀长度不能超过 50 个字符')
    def get_prefix(self) -> str | None:
        return self.prefix

    @Xss(field_name='code', message='文号规则编码不能包含脚本字符')
    @NotBlank(field_name='code', message='文号规则编码不能为空')
    @Size(field_name='code', min_length=0, max_length=50, message='文号规则编码长度不能超过 50 个字符')
    def get_code(self) -> str | None:
        return self.code

    @Xss(field_name='rule_format', message='文号规则格式不能包含脚本字符')
    @Size(field_name='rule_format', min_length=0, max_length=255, message='文号规则格式长度不能超过 255 个字符')
    def get_rule_format(self) -> str | None:
        return self.rule_format

    @Size(field_name='start_no', min_length=0, max_length=10, message='文号起始序号长度不能超过 10 位')
    def get_start_no(self) -> str | None:
        return self.start_no

    def validate_fields(self) -> None:
        self.get_title()
        self.get_prefix()
        self.get_code()
        self.get_rule_format()
        self.get_start_no()


class DocNumRuleQueryModel(DocNumRuleModel):
    """
    文号规则不分页查询模型
    """

    pass


class DocNumRulePageQueryModel(DocNumRuleQueryModel):
    """
    文号规则分页查询模型
    """

    page_num: int = Field(default=1, description='当前页码')
    page_size: int = Field(default=10, description='每页记录数')


class AddDocNumRuleModel(DocNumRuleModel):
    """
    新增文号规则模型
    """

    @field_validator('code', mode='after')
    @classmethod
    def validate_code_format(cls, v: str | None) -> str | None:
        """文号规则编码必须为通用时间格式化编码，如 YYYYMMDD、YYYYMMDDHHmmss"""
        if not v:
            return v
        try:
            build_strftime_format(v)
        except ValueError as e:
            raise ValueError(TIME_FORMAT_ERROR_MESSAGE) from e

        return v.strip()

    @field_validator('rule_format', mode='after')
    @classmethod
    def validate_rule_format(cls, v: str | None) -> str | None:
        """文号规则格式按 + 分段，三个动态字段必须各出现一次"""
        try:
            return normalize_doc_num_rule_format(v)
        except ValueError as e:
            raise ValueError(DOC_NUM_RULE_FORMAT_ERROR_MESSAGE) from e

    @field_validator('business_table', mode='after')
    @classmethod
    def validate_business_table(cls, v: str | None) -> str | None:
        """业务表名只能由字母、数字、下划线组成"""
        return normalize_business_table(v)


class EditDocNumRuleModel(AddDocNumRuleModel):
    """
    编辑文号规则模型
    """

    pass


class DeleteDocNumRuleModel(BaseModel):
    """
    删除文号规则模型
    """

    model_config = ConfigDict(alias_generator=to_camel)

    id: int = Field(description='需要删除的文号规则 ID')


class DocNumRuleNoModel(BaseModel):
    """
    已生成的文号表对应 pydantic 模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    id: int | None = Field(default=None, description='文号 ID')
    rule_id: int | None = Field(default=None, description='文号规则 ID')
    name: str | None = Field(default=None, description='文号名称')
    doc_year: int | None = Field(default=None, description='所属年份')
    serial: int | None = Field(default=None, description='时间周期内序号')
    business_table: str | None = Field(default=None, description='关联业务表名')
    business_id: int | None = Field(default=None, description='关联业务数据 ID')
    admin_id: int | None = Field(default=None, description='生成人员')
    create_time: int | None = Field(default=None, description='生成时间')

    # 扩展字段，用于列表展示
    business_title: str | None = Field(default=None, description='关联业务数据主题')
    admin_name: str | None = Field(default=None, description='生成人员姓名')

    @field_validator('doc_year', mode='before')
    @classmethod
    def validate_doc_year(cls, v):
        """将字符串类型的年份转换为整数"""
        if v is None or v == '':
            return None
        if isinstance(v, str):
            try:
                return int(v)
            except (ValueError, TypeError):
                return None
        return v


class DocNumRuleNoPageQueryModel(DocNumRuleNoModel):
    """
    已生成的文号分页查询模型
    """

    page_num: int = Field(default=1, description='当前页码')
    page_size: int = Field(default=10, description='每页记录数')


class GenerateDocNumRuleModel(BaseModel):
    """
    按文号规则生成文号模型（第一步：按规则生成新单号）
    """

    model_config = ConfigDict(alias_generator=to_camel, populate_by_name=True)

    rule_id: int | None = Field(default=None, description='文号规则 ID，与文号规则名称二选一')
    title: str | None = Field(default=None, description='文号规则名称（唯一），与文号规则 ID 二选一')
    doc_year: int | None = Field(default=None, description='所属年份，不传默认当前年份')
    datetime: DateTime | None = Field(default=None, description='指定生成时间，不传默认当前时间')

    @model_validator(mode='after')
    def validate_rule_identity(self):
        """文号规则 ID 与文号规则名称至少传入一个"""
        if not self.rule_id and not (self.title or '').strip():
            raise ValueError('文号规则 ID 与文号规则名称不能同时为空')

        return self

    @field_validator('title', mode='after')
    @classmethod
    def validate_title(cls, v: str | None) -> str | None:
        """去除文号规则名称首尾空格，空字符串按未传处理"""
        if v is None:
            return v

        return v.strip() or None

    @field_validator('doc_year', mode='before')
    @classmethod
    def validate_doc_year(cls, v):
        """将字符串类型的年份转换为整数"""
        if v is None or v == '':
            return None
        if isinstance(v, str):
            try:
                return int(v)
            except (ValueError, TypeError):
                return None
        return v

    @field_validator('datetime', mode='before')
    @classmethod
    def validate_datetime(cls, v):
        """将传入的指定时间统一转换为 datetime，支持时间戳与常见日期时间字符串"""
        if v is None or v == '':
            return None
        if isinstance(v, DateTime):
            return v
        if isinstance(v, (int, float)):
            return DateTime.fromtimestamp(v)
        if isinstance(v, str):
            value = v.strip()
            if not value:
                return None
            for fmt in ('%Y-%m-%d %H:%M:%S', '%Y-%m-%d %H:%M', '%Y-%m-%d'):
                try:
                    return DateTime.strptime(value, fmt)
                except ValueError:
                    continue
            try:
                return DateTime.fromisoformat(value)
            except ValueError as e:
                raise ValueError('datetime 格式不正确，应为 YYYY-MM-DD HH:mm:ss') from e

        return v


class UpdateDocNumRuleNoModel(BaseModel):
    """
    按文号更新已生成文号模型（第二步：补充业务数据 ID、所属年份等其他字段）
    """

    model_config = ConfigDict(alias_generator=to_camel, populate_by_name=True)

    name: str = Field(description='需要更新的文号')
    business_id: int | None = Field(default=None, description='关联业务数据 ID')
    business_name: str | None = Field(default=None, description='关联业务名')
    doc_year: int | None = Field(default=None, description='所属年份')

    @field_validator('business_id', mode='before')
    @classmethod
    def validate_business_id(cls, v):
        """将字符串类型的业务 ID 转换为整数"""
        if v is None or v == '':
            return None
        if isinstance(v, str):
            try:
                return int(v)
            except (ValueError, TypeError):
                return None
        return v

    @field_validator('doc_year', mode='before')
    @classmethod
    def validate_doc_year(cls, v):
        """将字符串类型的年份转换为整数"""
        if v is None or v == '':
            return None
        if isinstance(v, str):
            try:
                return int(v)
            except (ValueError, TypeError):
                return None
        return v
