from pydantic import BaseModel, ConfigDict, Field
from pydantic.alias_generators import to_camel
from pydantic_validation_decorator import Size, Xss

from module_personnel.entity.vo.performance_template_vo import (
    PerformanceTemplateAdjustModel,
    PerformanceTemplateBehaviorModel,
    PerformanceTemplateKpiModel,
)


class PerformanceStaffModel(BaseModel):
    """
    绩效人员表对应 pydantic 模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    id: int | None = Field(default=None, description='绩效人员 ID')
    admin_id: int | None = Field(default=None, description='绩效员工 ID')
    tid: int | None = Field(default=None, description='关联绩效模板 ID')
    kpi_collector_id: int | None = Field(default=None, description='KPI 收集人 ID')
    kpi_collector_name: str | None = Field(default=None, description='KPI 收集人姓名')
    behavior_evaluator_id: int | None = Field(default=None, description='行为态度评价人 ID')
    behavior_evaluator_name: str | None = Field(default=None, description='行为态度评价人姓名')
    adjust_collector_id: int | None = Field(default=None, description='加减分项收集人 ID')
    adjust_collector_name: str | None = Field(default=None, description='加减分项收集人姓名')
    admin_auditor_id: int | None = Field(default=None, description='行政审核人 ID')
    admin_auditor_name: str | None = Field(default=None, description='行政审核人姓名')
    remark: str | None = Field(default=None, description='备注')
    create_by: int | None = Field(default=None, description='创建人')
    create_time: int | None = Field(default=None, description='创建时间')
    update_time: int | None = Field(default=None, description='更新时间')

    # 扩展字段：员工、部门、岗位信息（列表与详情返回）
    user_name: str | None = Field(default=None, description='员工账号')
    nick_name: str | None = Field(default=None, description='员工姓名')
    job_number: str | None = Field(default=None, description='员工编号')
    dept_id: int | None = Field(default=None, description='所属部门 ID')
    dept_name: str | None = Field(default=None, description='所属部门名称')
    post_name: str | None = Field(default=None, description='职能（岗位名称）')

    # 扩展字段：绩效模板信息（列表与详情返回）
    template_title: str | None = Field(default=None, description='绩效模板名称')
    score: int | None = Field(default=None, description='绩效分数')
    kpi_ratio: int | None = Field(default=None, description='KPI 分数占比(%)')
    behavior_ratio: int | None = Field(default=None, description='行为态度分数占比(%)')

    # 扩展字段：模板考核明细（仅详情返回）
    kpi_list: list[PerformanceTemplateKpiModel] | None = Field(default=None, description='KPI 考核列表')
    behavior_list: list[PerformanceTemplateBehaviorModel] | None = Field(default=None, description='行为态度考核列表')
    adjust_list: list[PerformanceTemplateAdjustModel] | None = Field(default=None, description='加减分项考核列表')

    @Xss(field_name='remark', message='备注不能包含脚本字符')
    @Size(field_name='remark', min_length=0, max_length=500, message='备注长度不能超过 500 个字符')
    def get_remark(self) -> str | None:
        return self.remark

    def validate_fields(self) -> None:
        self.get_remark()


class PerformanceStaffQueryModel(BaseModel):
    """
    绩效人员不分页查询模型
    """

    model_config = ConfigDict(alias_generator=to_camel, populate_by_name=True)

    dept_id: int | None = Field(default=None, description='所属部门 ID（含子部门）')
    tid: int | None = Field(default=None, description='关联绩效模板 ID')
    keywords: str | None = Field(default=None, description='关键字（员工姓名/账号/编号）')
    nick_name: str | None = Field(default=None, description='员工姓名')


class PerformanceStaffPageQueryModel(PerformanceStaffQueryModel):
    """
    绩效人员分页查询模型
    """

    page_num: int = Field(default=1, description='当前页码')
    page_size: int = Field(default=10, description='每页记录数')


class AddPerformanceStaffModel(BaseModel):
    """
    新增绩效人员模型
    """

    model_config = ConfigDict(alias_generator=to_camel, populate_by_name=True)

    admin_id: int = Field(description='绩效员工 ID')
    tid: int = Field(description='关联绩效模板 ID')
    kpi_collector_id: int = Field(description='KPI 收集人 ID')
    behavior_evaluator_id: int = Field(description='行为态度评价人 ID')
    adjust_collector_id: int = Field(description='加减分项收集人 ID')
    admin_auditor_id: int = Field(description='行政审核人 ID')
    remark: str | None = Field(default=None, description='备注')

    @Xss(field_name='remark', message='备注不能包含脚本字符')
    @Size(field_name='remark', min_length=0, max_length=500, message='备注长度不能超过 500 个字符')
    def get_remark(self) -> str | None:
        return self.remark

    def validate_fields(self) -> None:
        self.get_remark()


class EditPerformanceStaffModel(AddPerformanceStaffModel):
    """
    编辑绩效人员模型
    """

    id: int = Field(description='绩效人员 ID')


class DeletePerformanceStaffModel(BaseModel):
    """
    删除绩效人员模型
    """

    model_config = ConfigDict(alias_generator=to_camel, populate_by_name=True)

    ids: str = Field(description='需要删除的绩效人员 ID（多个以逗号分隔）')


class PerformanceStaffTemplateOptionModel(BaseModel):
    """
    绩效人员-可选绩效模板选项模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    id: int | None = Field(default=None, description='绩效模板 ID')
    title: str | None = Field(default=None, description='绩效模板名称')
    score: int | None = Field(default=None, description='绩效分数')
    kpi_ratio: int | None = Field(default=None, description='KPI 分数占比(%)')
    behavior_ratio: int | None = Field(default=None, description='行为态度分数占比(%)')


class PerformanceStaffUserOptionModel(BaseModel):
    """
    绩效人员-可选人员选项模型（绩效员工及各环节负责人）
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    user_id: int | None = Field(default=None, description='用户 ID')
    user_name: str | None = Field(default=None, description='用户账号')
    nick_name: str | None = Field(default=None, description='用户姓名')
    job_number: str | None = Field(default=None, description='员工编号')
    dept_id: int | None = Field(default=None, description='所属部门 ID')
    dept_name: str | None = Field(default=None, description='所属部门名称')
    post_name: str | None = Field(default=None, description='职能（岗位名称）')
