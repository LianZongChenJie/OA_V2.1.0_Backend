from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator
from pydantic.alias_generators import to_camel
from pydantic_validation_decorator import NotBlank, Size, Xss


class PerformanceTemplateKpiModel(BaseModel):
    """
    绩效模板 KPI 考核表对应 pydantic 模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    id: int | None = Field(default=None, description='KPI 考核 ID')
    tid: int | None = Field(default=None, description='绩效模板 ID')
    name: str | None = Field(default=None, description='指标名称')
    description: str | None = Field(default=None, description='指标说明')
    weight: int | None = Field(default=None, description='权重(%)')
    target_value: int | None = Field(default=None, description='目标值')
    score_standard: str | None = Field(default=None, description='评分标准')
    max_score: int | None = Field(default=None, description='权重封顶值')
    frequency: str | None = Field(default=None, description='考核频率')
    sort: int | None = Field(default=None, description='排序')
    create_time: int | None = Field(default=None, description='创建时间')
    update_time: int | None = Field(default=None, description='更新时间')

    @Xss(field_name='name', message='指标名称不能包含脚本字符')
    @Size(field_name='name', min_length=0, max_length=255, message='指标名称长度不能超过 255 个字符')
    def get_name(self) -> str | None:
        return self.name

    @Xss(field_name='description', message='指标说明不能包含脚本字符')
    @Size(field_name='description', min_length=0, max_length=1000, message='指标说明长度不能超过 1000 个字符')
    def get_description(self) -> str | None:
        return self.description

    @Size(field_name='score_standard', min_length=0, max_length=1000, message='评分标准长度不能超过 1000 个字符')
    def get_score_standard(self) -> str | None:
        return self.score_standard

    def validate_fields(self) -> None:
        self.get_name()
        self.get_description()
        self.get_score_standard()


class PerformanceTemplateBehaviorModel(BaseModel):
    """
    绩效模板行为态度考核表对应 pydantic 模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    id: int | None = Field(default=None, description='行为态度考核 ID')
    tid: int | None = Field(default=None, description='绩效模板 ID')
    task_name: str | None = Field(default=None, description='阶段工作任务')
    weight: int | None = Field(default=None, description='权重(%)')
    score_standard: str | None = Field(default=None, description='评分标准')
    max_score: int | None = Field(default=None, description='权重封顶值')
    frequency: str | None = Field(default=None, description='考核频率')
    sort: int | None = Field(default=None, description='排序')
    create_time: int | None = Field(default=None, description='创建时间')
    update_time: int | None = Field(default=None, description='更新时间')

    @Xss(field_name='task_name', message='阶段工作任务不能包含脚本字符')
    @Size(field_name='task_name', min_length=0, max_length=255, message='阶段工作任务长度不能超过 255 个字符')
    def get_task_name(self) -> str | None:
        return self.task_name

    @Size(field_name='score_standard', min_length=0, max_length=1000, message='评分标准长度不能超过 1000 个字符')
    def get_score_standard(self) -> str | None:
        return self.score_standard

    def validate_fields(self) -> None:
        self.get_task_name()
        self.get_score_standard()


class PerformanceTemplateAdjustModel(BaseModel):
    """
    绩效模板加减分项考核表对应 pydantic 模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    id: int | None = Field(default=None, description='加减分项考核 ID')
    tid: int | None = Field(default=None, description='绩效模板 ID')
    item: str | None = Field(default=None, description='事项')
    score_standard: str | None = Field(default=None, description='评分标准')
    sort: int | None = Field(default=None, description='排序')
    create_time: int | None = Field(default=None, description='创建时间')
    update_time: int | None = Field(default=None, description='更新时间')

    @Xss(field_name='item', message='事项不能包含脚本字符')
    @Size(field_name='item', min_length=0, max_length=255, message='事项长度不能超过 255 个字符')
    def get_item(self) -> str | None:
        return self.item

    @Size(field_name='score_standard', min_length=0, max_length=1000, message='评分标准长度不能超过 1000 个字符')
    def get_score_standard(self) -> str | None:
        return self.score_standard

    def validate_fields(self) -> None:
        self.get_item()
        self.get_score_standard()


class PerformanceTemplateModel(BaseModel):
    """
    绩效模板表对应 pydantic 模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    id: int | None = Field(default=None, description='绩效模板 ID')
    title: str | None = Field(default=None, description='绩效模板名称')
    score: int | None = Field(default=None, description='绩效分数')
    kpi_ratio: int | None = Field(default=None, description='KPI 分数占比(%)')
    behavior_ratio: int | None = Field(default=None, description='行为态度分数占比(%)')
    desc: str | None = Field(default=None, description='模板描述')
    status: Literal[0, 1] | None = Field(default=None, description='状态：0 禁用 1 启用')
    admin_id: int | None = Field(default=None, description='创建人')
    create_time: int | None = Field(default=None, description='创建时间')
    update_time: int | None = Field(default=None, description='更新时间')

    # 扩展字段：子表列表（仅用于详情返回及新增/编辑提交）
    kpi_list: list[PerformanceTemplateKpiModel] | None = Field(default=None, description='KPI 考核列表')
    behavior_list: list[PerformanceTemplateBehaviorModel] | None = Field(default=None, description='行为态度考核列表')
    adjust_list: list[PerformanceTemplateAdjustModel] | None = Field(default=None, description='加减分项考核列表')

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

    @Xss(field_name='title', message='绩效模板名称不能包含脚本字符')
    @NotBlank(field_name='title', message='绩效模板名称不能为空')
    @Size(field_name='title', min_length=0, max_length=100, message='绩效模板名称长度不能超过 100 个字符')
    def get_title(self) -> str | None:
        return self.title

    @Xss(field_name='desc', message='模板描述不能包含脚本字符')
    @Size(field_name='desc', min_length=0, max_length=1000, message='模板描述长度不能超过 1000 个字符')
    def get_desc(self) -> str | None:
        return self.desc

    def validate_fields(self) -> None:
        self.get_title()
        self.get_desc()


class PerformanceTemplateQueryModel(BaseModel):
    """
    绩效模板不分页查询模型
    """

    model_config = ConfigDict(alias_generator=to_camel, populate_by_name=True)

    title: str | None = Field(default=None, description='绩效模板名称')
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


class PerformanceTemplatePageQueryModel(PerformanceTemplateQueryModel):
    """
    绩效模板分页查询模型
    """

    page_num: int = Field(default=1, description='当前页码')
    page_size: int = Field(default=10, description='每页记录数')


class AddPerformanceTemplateModel(PerformanceTemplateModel):
    """
    新增绩效模板模型
    """

    pass


class EditPerformanceTemplateModel(AddPerformanceTemplateModel):
    """
    编辑绩效模板模型
    """

    pass


class DeletePerformanceTemplateModel(BaseModel):
    """
    删除绩效模板模型
    """

    model_config = ConfigDict(alias_generator=to_camel, populate_by_name=True)

    id: int = Field(description='需要删除的绩效模板 ID')
