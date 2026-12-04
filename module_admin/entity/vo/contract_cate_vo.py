from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator
from pydantic.alias_generators import to_camel
from pydantic_validation_decorator import NotBlank, Size, Xss


class ContractCateModel(BaseModel):
    """
    合同类别表对应 pydantic 模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    id: int | None = Field(default=None, description='合同类别 ID')
    title: str | None = Field(default=None, description='合同类别名称')
    status: Literal[-1, 0, 1] | None = Field(default=None, description='状态：-1 删除 0 禁用 1 启用')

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
    delete_time: int | None = Field(default=None, description='删除时间')

    @Xss(field_name='title', message='合同类别名称不能包含脚本字符')
    @NotBlank(field_name='title', message='合同类别名称不能为空')
    @Size(field_name='title', min_length=0, max_length=100, message='合同类别名称长度不能超过 100 个字符')
    def get_title(self) -> str | None:
        return self.title

    def validate_fields(self) -> None:
        self.get_title()


class ContractCatePageQueryModel(ContractCateModel):
    """
    合同类别管理分页查询模型
    """

    page_num: int = Field(default=1, description='当前页码')
    page_size: int = Field(default=10, description='每页记录数')


class AddContractCateModel(ContractCateModel):
    """
    新增合同类别模型
    """

    pass


class EditContractCateModel(AddContractCateModel):
    """
    编辑合同类别模型
    """

    pass


class DeleteContractCateModel(BaseModel):
    """
    删除合同类别模型
    """

    model_config = ConfigDict(alias_generator=to_camel)

    ids: str = Field(description='需要删除的合同类别 ID')
    type: int | None = Field(default=None, description='删除类型')

