from typing import Optional

from sqlalchemy import BigInteger, Integer, SmallInteger, String
from sqlalchemy.orm import Mapped, mapped_column

from config.database import Base


class OaPerformanceTemplate(Base):
    """绩效模板表实体类"""

    __tablename__ = 'oa_performance_template'
    __table_args__ = {'comment': '绩效模板表'}

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True, comment='绩效模板 ID')
    title: Mapped[str] = mapped_column(String(100), nullable=False, default='', comment='绩效模板名称')
    score: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='绩效分数')
    kpi_ratio: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='KPI 分数占比(%)')
    behavior_ratio: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='行为态度分数占比(%)')
    desc: Mapped[Optional[str]] = mapped_column(String(1000), nullable=True, comment='模板描述')
    status: Mapped[int] = mapped_column(SmallInteger, nullable=False, default=1, comment='状态：0 禁用 1 启用')
    admin_id: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='创建人')
    create_time: Mapped[int] = mapped_column(BigInteger, nullable=False, default=0, comment='创建时间')
    update_time: Mapped[int] = mapped_column(BigInteger, nullable=False, default=0, comment='更新时间')


class OaPerformanceTemplateKpi(Base):
    """绩效模板 KPI 考核表实体类"""

    __tablename__ = 'oa_performance_template_kpi'
    __table_args__ = {'comment': '绩效模板 KPI 考核表'}

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True, comment='KPI 考核 ID')
    tid: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='绩效模板 ID')
    name: Mapped[str] = mapped_column(String(255), nullable=False, default='', comment='指标名称')
    description: Mapped[str] = mapped_column(String(1000), nullable=False, default='', comment='指标说明')
    weight: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='权重(%)')
    target_value: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='目标值')
    score_standard: Mapped[str] = mapped_column(String(1000), nullable=False, default='', comment='评分标准')
    max_score: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='权重封顶值')
    frequency: Mapped[str] = mapped_column(String(50), nullable=False, default='', comment='考核频率')
    sort: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='排序')
    create_time: Mapped[int] = mapped_column(BigInteger, nullable=False, default=0, comment='创建时间')
    update_time: Mapped[int] = mapped_column(BigInteger, nullable=False, default=0, comment='更新时间')


class OaPerformanceTemplateBehavior(Base):
    """绩效模板行为态度考核表实体类"""

    __tablename__ = 'oa_performance_template_behavior'
    __table_args__ = {'comment': '绩效模板行为态度考核表'}

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True, comment='行为态度考核 ID')
    tid: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='绩效模板 ID')
    task_name: Mapped[str] = mapped_column(String(255), nullable=False, default='', comment='阶段工作任务')
    weight: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='权重(%)')
    score_standard: Mapped[str] = mapped_column(String(1000), nullable=False, default='', comment='评分标准')
    max_score: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='权重封顶值')
    frequency: Mapped[str] = mapped_column(String(50), nullable=False, default='', comment='考核频率')
    sort: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='排序')
    create_time: Mapped[int] = mapped_column(BigInteger, nullable=False, default=0, comment='创建时间')
    update_time: Mapped[int] = mapped_column(BigInteger, nullable=False, default=0, comment='更新时间')


class OaPerformanceTemplateAdjust(Base):
    """绩效模板加减分项考核表实体类"""

    __tablename__ = 'oa_performance_template_adjust'
    __table_args__ = {'comment': '绩效模板加减分项考核表'}

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True, comment='加减分项考核 ID')
    tid: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='绩效模板 ID')
    item: Mapped[str] = mapped_column(String(255), nullable=False, default='', comment='事项')
    score_standard: Mapped[str] = mapped_column(String(1000), nullable=False, default='', comment='评分标准')
    sort: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='排序')
    create_time: Mapped[int] = mapped_column(BigInteger, nullable=False, default=0, comment='创建时间')
    update_time: Mapped[int] = mapped_column(BigInteger, nullable=False, default=0, comment='更新时间')
