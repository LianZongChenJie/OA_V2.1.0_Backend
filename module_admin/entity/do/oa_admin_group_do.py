from sqlalchemy import BigInteger, Column, Integer, String, Text

from config.database import Base


class OaAdminGroup(Base):
    """
    员工权限组表（旧系统）
    """

    __tablename__ = 'oa_admin_group'
    __table_args__ = {'comment': '员工权限组'}

    id = Column(BigInteger, primary_key=True, nullable=False, autoincrement=True, comment='ID')
    title = Column(String(255), nullable=False, server_default='', comment='权限组名称')
    status = Column(Integer, nullable=False, server_default='1', comment='状态：1启用,0禁用')
    rules = Column(Text, nullable=True, comment='权限规则id，英文逗号分隔')
    layouts = Column(Text, nullable=True, comment='布局权限')
    mobile_bar = Column(Text, nullable=True, comment='移动端BAR菜单权限')
    mobile_menu = Column(Text, nullable=True, comment='移动端工作台菜单权限')
    desc = Column(Text, nullable=True, comment='说明')
    create_time = Column(BigInteger, nullable=False, server_default='0', comment='创建时间')
    update_time = Column(BigInteger, nullable=False, server_default='0', comment='更新时间')
