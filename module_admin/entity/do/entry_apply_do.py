from sqlalchemy import BigInteger, Column, Integer, SmallInteger, String, Text

from config.database import Base


class OaEntryApply(Base):
    """
    入职申请表
    """

    __tablename__ = 'oa_entry_apply'
    __table_args__ = {'comment': '入职申请表'}

    id = Column(Integer, primary_key=True, nullable=False, autoincrement=True, comment='ID')

    # 基本信息
    name = Column(String(100), nullable=False, server_default="''", comment='员工姓名')
    sex = Column(SmallInteger, nullable=False, server_default='0', comment='性别:1男,2女')
    mobile = Column(String(20), nullable=False, server_default="''", comment='手机号码')
    email = Column(String(100), nullable=True, comment='电子邮箱')
    birthday = Column(String(20), nullable=False, server_default="''", comment='出生年月日')
    age = Column(Integer, nullable=True, comment='年龄')
    idcard = Column(String(20), nullable=True, comment='身份证号码')
    nation = Column(String(50), nullable=True, comment='民族')
    native_place = Column(String(100), nullable=True, comment='籍贯')
    political = Column(SmallInteger, nullable=True, comment='政治面貌:0无,1中共党员,2共青团员,3群众,4民主党派')
    marital_status = Column(SmallInteger, nullable=True, comment='婚姻状况:1未婚,2已婚')
    work_date = Column(String(20), nullable=True, comment='参加工作日期')
    resident_type = Column(SmallInteger, nullable=False, server_default='1', comment='户口性质:1农业户口,2城镇户口')
    resident_place = Column(String(200), nullable=True, comment='户口所在地')
    home_address = Column(String(255), nullable=True, comment='家庭住址')
    current_address = Column(String(255), nullable=True, comment='现住地址')
    contact = Column(String(50), nullable=True, comment='紧急联系人')
    contact_mobile = Column(String(20), nullable=True, comment='紧急联系电话')
    personal_desc = Column(Text, nullable=True, comment='个人简介')
    thumb = Column(String(255), nullable=True, comment='头像')

    # 教育信息
    graduate_school = Column(String(255), nullable=True, comment='毕业院校')
    graduate_day = Column(String(255), nullable=True, comment='毕业日期')
    speciality = Column(String(100), nullable=True, comment='专业')
    speciality_cate = Column(String(100), nullable=True, comment='专业目录')
    education = Column(String(50), nullable=True, comment='最高学历')

    # 入职信息
    entry_did = Column(Integer, nullable=False, server_default='0', comment='入职部门ID')
    pid = Column(Integer, nullable=True, comment='上级主管ID')
    position_id = Column(Integer, nullable=False, server_default='0', comment='岗位/职称ID')
    entry_time = Column(BigInteger, nullable=False, server_default='0', comment='入职时间')
    position_rank = Column(Integer, nullable=False, server_default='0', comment='职级ID')
    staffing = Column(Integer, nullable=False, server_default='0', comment='编制ID')
    confirm_status = Column(SmallInteger, nullable=False, server_default='0', comment='确认入职状态:0暂未确认入职,1已确认入职')
    user_id = Column(Integer, nullable=False, server_default='0', comment='入职员工用户ID:0暂未确认入职')

    # 创建信息
    resume_id = Column(Integer, nullable=False, server_default='0', comment='来源简历ID:0手工创建,非0面试通过自动生成')
    admin_id = Column(Integer, nullable=False, server_default='0', comment='创建人')
    did = Column(Integer, nullable=False, server_default='0', comment='创建人所在部门')

    # 审核信息
    check_status = Column(
        SmallInteger, nullable=False, server_default='0', comment='审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核'
    )
    check_flow_id = Column(Integer, nullable=False, server_default='0', comment='审核流程ID')
    check_step_sort = Column(Integer, nullable=False, server_default='0', comment='当前审批步骤')
    check_uids = Column(String(500), nullable=False, server_default="''", comment='当前审批人ID，如:1,2,3')
    check_last_uid = Column(String(500), nullable=False, server_default="''", comment='上一审批人')
    check_history_uids = Column(String(500), nullable=False, server_default="''", comment='历史审批人ID，如:1,2,3')
    check_copy_uids = Column(String(500), nullable=False, server_default="''", comment='抄送人ID，如:1,2,3')
    check_time = Column(BigInteger, nullable=False, server_default='0', comment='审核通过时间')

    # 时间戳
    create_time = Column(BigInteger, nullable=False, server_default='0', comment='创建时间')
    update_time = Column(BigInteger, nullable=False, server_default='0', comment='更新时间')
    delete_time = Column(BigInteger, nullable=False, server_default='0', comment='删除时间')

    def to_dict(self):
        return {c.name: getattr(self, c.name) for c in self.__table__.columns}
