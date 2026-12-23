from sqlalchemy import BigInteger, Integer, String
from sqlalchemy.orm import Mapped, mapped_column

from config.database import Base


class OaPerformanceStaff(Base):
    """绩效人员表实体类"""

    __tablename__ = 'oa_performance_staff'
    __table_args__ = {'comment': '绩效人员表'}

    id: Mapped[int] = mapped_column(Integer, primary_key=True, autoincrement=True, comment='绩效人员 ID')
    admin_id: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='绩效员工 ID（sys_user.user_id）')
    tid: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='关联绩效模板 ID')
    kpi_collector_id: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='KPI 收集人 ID')
    kpi_collector_name: Mapped[str] = mapped_column(
        String(100), nullable=False, default='', comment='KPI 收集人姓名'
    )
    behavior_evaluator_id: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='行为态度评价人 ID')
    behavior_evaluator_name: Mapped[str] = mapped_column(
        String(100), nullable=False, default='', comment='行为态度评价人姓名'
    )
    adjust_collector_id: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='加减分项收集人 ID')
    adjust_collector_name: Mapped[str] = mapped_column(
        String(100), nullable=False, default='', comment='加减分项收集人姓名'
    )
    admin_auditor_id: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='行政审核人 ID')
    admin_auditor_name: Mapped[str] = mapped_column(String(100), nullable=False, default='', comment='行政审核人姓名')
    remark: Mapped[str | None] = mapped_column(String(500), nullable=True, comment='备注')
    create_by: Mapped[int] = mapped_column(Integer, nullable=False, default=0, comment='创建人')
    create_time: Mapped[int] = mapped_column(BigInteger, nullable=False, default=0, comment='创建时间')
    update_time: Mapped[int] = mapped_column(BigInteger, nullable=False, default=0, comment='更新时间')
