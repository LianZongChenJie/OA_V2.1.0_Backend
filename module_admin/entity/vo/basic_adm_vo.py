from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator
from pydantic.alias_generators import to_camel
from pydantic_validation_decorator import NotBlank, Size, Xss

# 数据类型取值：1 车辆费用类型，2 工作计划类型，3 会议需求类型
BASIC_ADM_TYPES = ('1', '2', '3')


class OaBasicAdmModel(BaseModel):
    """行政模块常规数据基础模型"""
    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True)

    id: int | None = Field(default=None, description='主键 id')
    types: str | None = Field(default=None, description='数据类型：1 车辆费用类型，2 工作计划类型，3 会议需求类型')
    title: str | None = Field(default=None, description='名称')
    status: Literal[-1, 0, 1] | None = Field(default=None, description='状态：-1 删除 0 禁用 1 启用')

    @field_validator('types', mode='before')
    @classmethod
    def normalize_types(cls, v):
        """统一数据类型为字符串，空值转为 None"""
        if v is None:
            return None
        v = str(v).strip()
        return v or None

    @field_validator('types', mode='after')
    @classmethod
    def validate_types(cls, v):
        """数据类型只允许 1 车辆费用类型、2 工作计划类型、3 会议需求类型"""
        if v is not None and v not in BASIC_ADM_TYPES:
            raise ValueError('数据类型只能是 1 车辆费用类型、2 工作计划类型、3 会议需求类型')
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
    create_time: int | None = Field(default=None, description='创建时间')
    update_time: int | None = Field(default=None, description='更新时间')

    @field_validator('title', mode='after')
    @classmethod
    def trim_title(cls, v):
        """去除名称前后空格，避免纯空格绕过非空校验"""
        return v.strip() if isinstance(v, str) else v

    @Xss(field_name='types', message='数据类型不能包含脚本字符')
    @Size(field_name='types', min_length=0, max_length=100, message='数据类型长度不能超过 100 个字符')
    def get_types(self) -> str | None:
        return self.types

    @Xss(field_name='title', message='名称不能包含脚本字符')
    @NotBlank(field_name='title', message='名称不能为空')
    @Size(field_name='title', min_length=0, max_length=100, message='名称长度不能超过 100 个字符')
    def get_title(self) -> str | None:
        return self.title

    def validate_fields(self) -> None:
        self.get_types()
        self.get_title()


class BasicAdmPageQueryModel(OaBasicAdmModel):
    """
    行政模块常规数据分页查询模型
    """

    page_num: int = Field(default=1, description='当前页码')
    page_size: int = Field(default=10, description='每页记录数')


class AddBasicAdmModel(OaBasicAdmModel):
    """
    新增行政模块常规数据模型
    """

    pass


class EditBasicAdmModel(AddBasicAdmModel):
    """
    编辑行政模块常规数据模型
    """

    pass


class DeleteBasicAdmModel(BaseModel):
    """
    删除行政模块常规数据模型
    """

    model_config = ConfigDict(alias_generator=to_camel)

    ids: str = Field(description='需要删除的行政模块常规数据 ID')


class SetBasicAdmModel(BaseModel):
    """
    行政模块常规数据状态设置模型
    """

    model_config = ConfigDict(alias_generator=to_camel)

    id: int = Field(description='行政模块常规数据 ID')
    status: Literal[0, 1] = Field(description='状态：0 禁用 1 启用')

    @field_validator('status', mode='before')
    @classmethod
    def validate_status(cls, v):
        """将字符串类型的 status 转换为整数"""
        if isinstance(v, str):
            try:
                return int(v)
            except (ValueError, TypeError):
                return v
        return v

