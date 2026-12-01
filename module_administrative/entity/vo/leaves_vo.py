from typing import Literal, Any
from datetime import datetime
from decimal import Decimal

from pydantic import BaseModel, ConfigDict, Field, field_validator
from pydantic.alias_generators import to_camel
from pydantic_validation_decorator import NotBlank, Size, Xss


class LeavesModel(BaseModel):
    """
    请假表对应 pydantic 模型
    """

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True)

    id: int | None = Field(default=None, description='请假 ID')
    types: Literal[1, 2, 3, 4, 5, 6, 7, 8, 9] | None = Field(default=None, description='请假类型:1事假,2年假,3调休假,4病假,5婚假,6丧假,7产假,8陪产假,9其他')
    start_date: int | str | None = Field(default=None, description='开始日期')
    end_date: int | str | None = Field(default=None, description='结束日期')
    start_span: Literal[0, 1, 2] | None = Field(default=None, description='时间段:0未设置,1上午,2下午')
    end_span: Literal[0, 1, 2] | None = Field(default=None, description='时间段:0未设置,1上午,2下午')
    duration: Decimal | float | None = Field(default=None, description='时长(工作日)')
    reason: str | None = Field(default=None, description='请假原因')
    file_ids: str | None = Field(default=None, description='附件 ids')
    check_status: Literal[0, 1, 2, 3, 4] | None = Field(default=None, description='审核状态')
    check_flow_id: int | None = Field(default=None, description='审核流程 id')
    check_step_sort: int | None = Field(default=None, description='当前审批步骤')
    check_uids: str | None = Field(default=None, description='当前审批人 ID')
    check_last_uid: str | None = Field(default=None, description='上一审批人')
    check_history_uids: str | None = Field(default=None, description='历史审批人 ID')
    check_copy_uids: str | None = Field(default=None, description='抄送人 ID')
    check_time: int | str | None = Field(default=None, description='审核通过时间')
    admin_id: int | None = Field(default=None, description='创建人ID')
    did: int | None = Field(default=None, description='创建人部门ID')
    create_time: int | str | None = Field(default=None, description='创建时间')
    update_time: int | str | None = Field(default=None, description='更新时间')
    delete_time: int | str | None = Field(default=None, description='删除时间')

    types_str: str | None = Field(default=None, description='请假类型字符串')
    admin_name: str | None = Field(default=None, description='创建人姓名')
    dept_name: str | None = Field(default=None, description='部门名称')
    check_name: str | None = Field(default=None, description='当前审批人姓名')
    records: list[dict] | None = Field(default=None, description='审批记录')

    @field_validator('types', mode='before')
    @classmethod
    def validate_types(cls, value: Any) -> int | None:
        """验证并转换请假类型字段"""
        if value is None or value == '':
            return None
        
        if isinstance(value, int):
            return value
        
        if isinstance(value, str):
            try:
                return int(value)
            except ValueError:
                pass
        
        return value

    @field_validator('start_date', mode='before')
    @classmethod
    def validate_start_date(cls, value: Any) -> int | str | None:
        """验证并转换开始时间"""
        if value is None or value == '':
            return None
        
        if isinstance(value, int):
            return value
        
        if isinstance(value, str):
            # 如果已经是格式化后的字符串（包含':'），直接返回
            if ':' in value:
                return value
            # 尝试解析日期时间字符串为时间戳
            try:
                dt = datetime.fromisoformat(value)
                return int(dt.timestamp())
            except ValueError:
                try:
                    dt = datetime.strptime(value, '%Y-%m-%d %H:%M:%S')
                    return int(dt.timestamp())
                except ValueError:
                    try:
                        dt = datetime.strptime(value, '%Y-%m-%d')
                        return int(dt.timestamp())
                    except ValueError:
                        try:
                            return int(value)
                        except ValueError:
                            pass
        
        return value

    @field_validator('end_date', mode='before')
    @classmethod
    def validate_end_date(cls, value: Any) -> int | str | None:
        """验证并转换结束时间"""
        if value is None or value == '':
            return None
        
        if isinstance(value, int):
            return value
        
        if isinstance(value, str):
            # 如果已经是格式化后的字符串（包含':'），直接返回
            if ':' in value:
                return value
            # 尝试解析日期时间字符串为时间戳
            try:
                dt = datetime.fromisoformat(value)
                return int(dt.timestamp())
            except ValueError:
                try:
                    dt = datetime.strptime(value, '%Y-%m-%d %H:%M:%S')
                    return int(dt.timestamp())
                except ValueError:
                    try:
                        dt = datetime.strptime(value, '%Y-%m-%d')
                        return int(dt.timestamp())
                    except ValueError:
                        try:
                            return int(value)
                        except ValueError:
                            pass
        
        return value

    @field_validator('create_time', 'update_time', 'delete_time', 'check_time', mode='before')
    @classmethod
    def validate_time_fields(cls, value: Any) -> int | str | None:
        """验证并转换时间字段"""
        if value is None or value == '':
            return None
        
        # 如果已经是格式化后的字符串（包含'-'或':'），直接返回
        if isinstance(value, str) and ('-' in value or ':' in value):
            return value
        
        if isinstance(value, int):
            return value
        
        if isinstance(value, str):
            try:
                return int(value)
            except ValueError:
                pass
        
        return value

    @Xss(field_name='reason', message='请假原因不能包含脚本字符')
    @NotBlank(field_name='reason', message='请假原因不能为空')
    def get_reason(self) -> str | None:
        return self.reason

    def validate_fields(self) -> None:
        self.get_reason()


class LeavesPageQueryModel(LeavesModel):
    """
    请假分页查询模型
    """

    page_num: int = Field(default=1, description='当前页码')
    page_size: int = Field(default=10, description='每页记录数')
    keywords: str | None = Field(default=None, description='搜索关键词')
    tab: int | None = Field(default=None, description='标签页：0全部，1待审核，2审核中，3已通过，4已拒绝')
    check_status: int | None = Field(default=None, alias='checkStatus', description='审核状态筛选')
    admin_id: int | None = Field(default=None, alias='adminId', description='创建人ID筛选')

class AddLeavesModel(LeavesModel):
    """
    新增请假模型
    """

    pass


class EditLeavesModel(AddLeavesModel):
    """
    编辑请假模型
    """

    pass


class AddAndSubmitLeavesModel(AddLeavesModel):
    """
    新增/编辑请假并直接提交审批模型
    """

    flow_id: int = Field(description='审批流程 ID')
    check_copy_uids: str | None = Field(default=None, description='抄送人 ID，逗号分隔')


class DeleteLeavesModel(BaseModel):
    """
    删除请假模型
    """

    model_config = ConfigDict(alias_generator=to_camel)

    id: int = Field(description='需要删除的请假 ID')