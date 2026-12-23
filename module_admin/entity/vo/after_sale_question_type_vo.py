from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator
from pydantic.alias_generators import to_camel
from pydantic_validation_decorator import NotBlank, Size, Xss


class AfterSaleQuestionTypeModel(BaseModel):
    """
    售后问题类型表对应 pydantic 模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True)

    id: int | None = Field(default=None, description='问题类型 ID')
    title: str | None = Field(default=None, description='问题类型名称')
    sort: int | None = Field(default=None, description='排序：越大越靠前')
    desc: str | None = Field(default=None, description='类型说明')
    status: Literal[0, 1] | None = Field(default=None, description='状态：0 禁用 1 启用')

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

    admin_id: int | None = Field(default=None, description='创建人')
    create_time: int | None = Field(default=None, description='创建时间')
    update_time: int | None = Field(default=None, description='更新时间')

    @Xss(field_name='title', message='问题类型名称不能包含脚本字符')
    @NotBlank(field_name='title', message='问题类型名称不能为空')
    @Size(field_name='title', min_length=0, max_length=100, message='问题类型名称长度不能超过 100 个字符')
    def get_title(self) -> str | None:
        return self.title

    @Xss(field_name='desc', message='类型说明不能包含脚本字符')
    @Size(field_name='desc', min_length=0, max_length=1000, message='类型说明长度不能超过 1000 个字符')
    def get_desc(self) -> str | None:
        return self.desc

    def validate_fields(self) -> None:
        self.get_title()
        self.get_desc()


class AfterSaleQuestionTypeQueryModel(AfterSaleQuestionTypeModel):
    """
    售后问题类型不分页查询模型
    """

    pass


class AfterSaleQuestionTypePageQueryModel(AfterSaleQuestionTypeQueryModel):
    """
    售后问题类型分页查询模型
    """

    page_num: int = Field(default=1, description='当前页码')
    page_size: int = Field(default=10, description='每页记录数')


class AddAfterSaleQuestionTypeModel(AfterSaleQuestionTypeModel):
    """
    新增售后问题类型模型
    """

    pass


class EditAfterSaleQuestionTypeModel(AddAfterSaleQuestionTypeModel):
    """
    编辑售后问题类型模型
    """

    pass


class DeleteAfterSaleQuestionTypeModel(BaseModel):
    """
    删除售后问题类型模型
    """

    model_config = ConfigDict(alias_generator=to_camel)

    id: int = Field(description='需要删除的问题类型 ID')
