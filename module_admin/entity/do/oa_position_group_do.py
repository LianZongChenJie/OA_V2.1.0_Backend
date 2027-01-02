from sqlalchemy import BigInteger, Column, Integer

from config.database import Base


class OaPositionGroup(Base):
    """
    岗位与权限组关联表（旧系统），用户的权限组由所属岗位推导
    """

    __tablename__ = 'oa_position_group'
    __table_args__ = {'comment': '岗位权限组关联'}

    pid = Column(BigInteger, primary_key=True, nullable=True, comment='岗位id')
    group_id = Column(Integer, primary_key=True, nullable=True, comment='权限组id')
    create_time = Column(BigInteger, nullable=False, server_default='0', comment='创建时间')
    update_time = Column(BigInteger, nullable=False, server_default='0', comment='更新时间')
