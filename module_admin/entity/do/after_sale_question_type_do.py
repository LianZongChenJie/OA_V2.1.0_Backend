from sqlalchemy import BigInteger, Column, Integer, String

from config.database import Base


class OaAfterSaleQuestionType(Base):
    """
    售后问题类型表
    """

    __tablename__ = 'oa_after_sale_question_type'
    __table_args__ = {'comment': '售后问题类型'}

    id = Column(Integer, primary_key=True, nullable=False, autoincrement=True, comment='问题类型 ID')
    title = Column(String(100), nullable=False, server_default="''", comment='问题类型名称')
    sort = Column(Integer, nullable=False, server_default='0', comment='排序：越大越靠前')
    desc = Column(String(1000), nullable=True, server_default="''", comment='类型说明')
    status = Column(Integer, nullable=False, server_default='1', comment='状态：0 禁用 1 启用')
    admin_id = Column(Integer, nullable=False, server_default='0', comment='创建人')
    create_time = Column(BigInteger, nullable=False, server_default='0', comment='创建时间')
    update_time = Column(BigInteger, nullable=False, server_default='0', comment='更新时间')
