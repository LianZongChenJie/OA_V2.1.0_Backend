from sqlalchemy import BigInteger, Column, Integer, String

from config.database import Base


class OaAdminRule(Base):
    """
    员工权限规则表（旧系统的菜单与操作节点）
    """

    __tablename__ = 'oa_admin_rule'
    __table_args__ = {'comment': '员工权限规则'}

    id = Column(BigInteger, primary_key=True, nullable=False, autoincrement=True, comment='ID')
    pid = Column(BigInteger, nullable=False, server_default='0', comment='上级节点id')
    src = Column(String(255), nullable=False, server_default='', comment='访问路径')
    title = Column(String(255), nullable=False, server_default='', comment='节点名称')
    name = Column(String(255), nullable=False, server_default='', comment='节点别名')
    module = Column(String(255), nullable=False, server_default='', comment='所属模块')
    icon = Column(String(255), nullable=False, server_default='', comment='图标')
    menu = Column(Integer, nullable=False, server_default='0', comment='节点类型：1菜单,2操作')
    sort = Column(Integer, nullable=False, server_default='1', comment='排序')
    status = Column(Integer, nullable=False, server_default='1', comment='状态：1启用,0禁用')
    create_time = Column(BigInteger, nullable=False, server_default='0', comment='创建时间')
    update_time = Column(BigInteger, nullable=False, server_default='0', comment='更新时间')
