from sqlalchemy import BigInteger, Column, Integer, String

from config.database import Base


class OaDocNumRule(Base):
    """
    文号规则表
    """

    __tablename__ = 'oa_doc_num_rule'
    __table_args__ = {'comment': '文号规则'}

    id = Column(Integer, primary_key=True, nullable=False, autoincrement=True, comment='文号规则 ID')
    title = Column(String(100), nullable=False, server_default="''", comment='文号规则名称')
    cate = Column(Integer, nullable=False, server_default='1', comment='文号规则类型：1 发文 2 收文')
    prefix = Column(String(50), nullable=False, server_default="''", comment='文号规则前缀')
    code = Column(String(50), nullable=False, server_default="''", comment='文号规则编码（时间格式化，如 YYYYMMDD、YYYYMMDDHHmmss）')
    rule_format = Column(
        String(255),
        nullable=False,
        server_default='prefix+code+start_no',
        comment='文号规则格式，prefix、code、start_no 为动态段，其余 + 分隔内容为固定值',
    )
    business_table = Column(String(100), nullable=False, server_default="''", comment='关联业务表名')
    start_no = Column(
        String(10),
        nullable=False,
        server_default='0000',
        comment='文号起始序号（数字字符串，如 0001，位数决定最大生成数量）',
    )
    rule = Column(String(255), nullable=False, server_default="''", comment='文号规则文本，如 JZ+YYYYMMDD+0000')
    status = Column(Integer, nullable=False, server_default='1', comment='状态：0 禁用 1 启用')
    admin_id = Column(Integer, nullable=False, server_default='0', comment='创建人')
    create_time = Column(BigInteger, nullable=False, server_default='0', comment='创建时间')
    update_time = Column(BigInteger, nullable=False, server_default='0', comment='更新时间')


class OaDocNumRuleNo(Base):
    """
    已生成的文号表
    """

    __tablename__ = 'oa_doc_num_rule_no'
    __table_args__ = {'comment': '已生成的文号'}

    id = Column(Integer, primary_key=True, nullable=False, autoincrement=True, comment='文号 ID')
    rule_id = Column(Integer, nullable=False, server_default='0', comment='文号规则 ID')
    name = Column(String(100), nullable=False, server_default="''", comment='文号名称')
    doc_year = Column(Integer, nullable=False, server_default='0', comment='所属年份')
    serial = Column(Integer, nullable=False, server_default='0', comment='时间周期内序号')
    business_table = Column(String(100), nullable=False, server_default="''", comment='关联业务表名')
    business_name = Column(String(100), nullable=False, server_default="''", comment='关联业务名')
    business_id = Column(Integer, nullable=False, server_default='0', comment='关联业务数据 ID')
    admin_id = Column(Integer, nullable=False, server_default='0', comment='生成人员')
    create_time = Column(BigInteger, nullable=False, server_default='0', comment='生成时间')
