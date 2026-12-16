from typing import Any

from pydantic import BaseModel, ConfigDict, Field, field_validator
from pydantic.alias_generators import to_camel


class EntryApplyBaseModel(BaseModel):
    """入职申请基础模型"""

    model_config = ConfigDict(alias_generator=to_camel, from_attributes=True, populate_by_name=True)

    @field_validator(
        'id',
        'sex',
        'age',
        'political',
        'marital_status',
        'resident_type',
        'entry_did',
        'pid',
        'position_id',
        'entry_time',
        'position_rank',
        'staffing',
        'confirm_status',
        'user_id',
        'flow_id',
        mode='before',
    )
    @classmethod
    def empty_string_to_none(cls, value: Any) -> Any:
        """数字/时间字段的空字符串统一转为 None"""
        if isinstance(value, str) and not value.strip():
            return None
        return value

    id: int | None = Field(default=None, description='ID')

    # 基本信息
    name: str | None = Field(default=None, description='员工姓名')
    sex: int | None = Field(default=None, description='性别:1男,2女')
    mobile: str | None = Field(default=None, description='手机号码')
    email: str | None = Field(default=None, description='电子邮箱')
    birthday: str | None = Field(default=None, description='出生年月日')
    age: int | None = Field(default=None, description='年龄')
    idcard: str | None = Field(default=None, description='身份证号码')
    nation: str | None = Field(default=None, description='民族')
    native_place: str | None = Field(default=None, description='籍贯')
    political: int | None = Field(default=None, description='政治面貌:0无,1中共党员,2共青团员,3群众,4民主党派')
    marital_status: int | None = Field(default=None, description='婚姻状况:1未婚,2已婚')
    work_date: str | None = Field(default=None, description='参加工作日期')
    resident_type: int | None = Field(default=None, description='户口性质:1农业户口,2城镇户口')
    resident_place: str | None = Field(default=None, description='户口所在地')
    home_address: str | None = Field(default=None, description='家庭住址')
    current_address: str | None = Field(default=None, description='现住地址')
    contact: str | None = Field(default=None, description='紧急联系人')
    contact_mobile: str | None = Field(default=None, description='紧急联系电话')
    personal_desc: str | None = Field(default=None, description='个人简介')
    thumb: str | None = Field(default=None, description='头像')

    # 教育信息
    graduate_school: str | None = Field(default=None, description='毕业院校')
    graduate_day: str | None = Field(default=None, description='毕业日期')
    speciality: str | None = Field(default=None, description='专业')
    speciality_cate: str | None = Field(default=None, description='专业目录')
    education: str | None = Field(default=None, description='最高学历')

    # 入职信息
    entry_did: int | None = Field(default=None, description='入职部门ID')
    pid: int | None = Field(default=None, description='上级主管ID')
    position_id: int | None = Field(default=None, description='岗位/职称ID')
    entry_time: int | str | None = Field(default=None, description='入职时间')
    position_rank: int | None = Field(default=None, description='职级ID')
    staffing: int | None = Field(default=None, description='编制ID')
    confirm_status: int | None = Field(default=None, description='确认入职状态:0暂未确认入职,1已确认入职')
    user_id: int | None = Field(default=None, description='入职员工用户ID:0暂未确认入职')

    # 创建信息
    resume_id: int | None = Field(default=None, description='来源简历ID:0手工创建,非0面试通过自动生成')
    admin_id: int | None = Field(default=None, description='创建人')
    did: int | None = Field(default=None, description='创建人所在部门')

    # 审批提交参数（非数据表字段）：传入后保存成功即直接提交审批
    flow_id: int | None = Field(default=None, description='审核流程ID，传入则保存后直接提交审批')

    # 审核信息
    check_status: int | None = Field(default=None, description='审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核')
    check_flow_id: int | None = Field(default=None, description='审核流程ID')
    check_step_sort: int | None = Field(default=None, description='当前审批步骤')
    check_uids: str | None = Field(default=None, description='当前审批人ID，如:1,2,3')
    check_last_uid: str | None = Field(default=None, description='上一审批人')
    check_history_uids: str | None = Field(default=None, description='历史审批人ID，如:1,2,3')
    check_copy_uids: str | None = Field(default=None, description='抄送人ID，如:1,2,3')
    check_time: int | str | None = Field(default=None, description='审核通过时间')

    # 时间戳
    create_time: int | str | None = Field(default=None, description='创建时间')
    update_time: int | str | None = Field(default=None, description='更新时间')
    delete_time: int | str | None = Field(default=None, description='删除时间')

    # 列表展示扩展字段
    sex_name: str | None = Field(default=None, description='性别名称')
    political_name: str | None = Field(default=None, description='政治面貌名称')
    marital_status_name: str | None = Field(default=None, description='婚姻状况名称')
    resident_type_name: str | None = Field(default=None, description='户口性质名称')
    check_status_name: str | None = Field(default=None, description='审核状态名称')
    admin_name: str | None = Field(default=None, description='创建人姓名')
    dept_name: str | None = Field(default=None, description='入职部门名称')
    pid_name: str | None = Field(default=None, description='上级主管姓名')
    position_title: str | None = Field(default=None, description='岗位/职称名称')
    position_rank_name: str | None = Field(default=None, description='职级名称')
    staffing_name: str | None = Field(default=None, description='编制名称')
    check_name: str | None = Field(default=None, description='当前审批人姓名')
    check_copy_name: str | None = Field(default=None, description='抄送人姓名')


class EntryApplyQueryModel(EntryApplyBaseModel):
    """入职申请查询模型"""

    @field_validator('*', mode='before')
    @classmethod
    def query_empty_string_to_none(cls, value: Any) -> Any:
        """查询参数中的空字符串统一转为 None"""
        if isinstance(value, str) and not value.strip():
            return None
        return value

    begin_time: str | None = Field(default=None, description='创建时间开始时间')
    end_time: str | None = Field(default=None, description='创建时间结束时间')
    keywords: str | None = Field(default=None, description='关键词（姓名/手机号/身份证号）')
    tab: int | None = Field(default=0, description='标签页：0全部，1我申请的，2待我审批，3我已审批，4抄送我的')


class EntryApplyPageQueryModel(EntryApplyQueryModel):
    """入职申请分页查询模型"""

    page_num: int = Field(default=1, description='页码')
    page_size: int = Field(default=20, description='每页大小')


class EntryApplyConfirmModel(BaseModel):
    """入职申请确认入职模型"""

    model_config = ConfigDict(alias_generator=to_camel)

    entry_apply_id: int = Field(description='入职申请ID')
    dept_id: int = Field(description='入职部门ID')
    post_id: int = Field(description='岗位ID')
    position_id: int = Field(description='职位ID')
    role_ids: list[int] = Field(description='角色ID列表')
    user_name: str = Field(description='登录账号')
    password: str = Field(description='登录密码')
    nick_name: str | None = Field(default=None, description='用户昵称，不传则默认取入职申请中的员工姓名')
    email: str | None = Field(default=None, description='邮箱，不传则默认取入职申请中的邮箱')
    is_staff: int | None = Field(default=1, description='身份类型:1企业员工,2劳务派遣,3兼职员工')
    user_type: str | None = Field(default='01', description='用户类型（00系统用户，0未设置,1正式,2试用,3实习）')
    entry_time: str | None = Field(default=None, description='入职日期，不传则默认取入职申请中的入职时间')
