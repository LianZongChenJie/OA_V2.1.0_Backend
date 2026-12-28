from typing import Any

from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession

from module_admin.entity.do.user_do import SysUser
from module_basicdata.entity.do.public.flow_step_do import OaFlowStep

CHECK_STATUS_MAP = {0: '待审核', 1: '审核中', 2: '审核通过', 3: '审核不通过', 4: '撤销审核'}
FLOW_RECORD_STATUS_MAP = {0: '提交', 1: '审核通过', 2: '审核通过', 3: '审核拒绝', 4: '撤销'}


class ApprovalService:
    """财务单据审批数据构建，供详情页审批操作与审批单导出复用"""

    @classmethod
    async def _get_flow_steps(cls, db: AsyncSession, action_id: int, flow_id: int) -> list[OaFlowStep]:
        """获取单据提交时生成的审批步骤"""
        if not flow_id:
            return []
        query = (
            select(OaFlowStep)
            .where(
                OaFlowStep.action_id == action_id,
                OaFlowStep.flow_id == flow_id,
                OaFlowStep.delete_time == 0,
            )
            .order_by(OaFlowStep.sort.asc())
        )
        result = await db.execute(query)
        return result.scalars().all()

    @classmethod
    async def _get_user_nick_names(cls, db: AsyncSession, user_ids: set[int]) -> dict[int, str]:
        """批量获取用户昵称"""
        if not user_ids:
            return {}
        query = select(SysUser.user_id, SysUser.nick_name).where(SysUser.user_id.in_(user_ids))
        result = await db.execute(query)
        return {row[0]: row[1] for row in result.all()}

    @classmethod
    async def build(cls, db: AsyncSession, info: dict[str, Any],
                    check_records: list[dict[str, Any]] | None) -> dict[str, Any]:
        """构建详情页/审批单导出所需的审批数据（键名已转换为驼峰）"""
        check_status = info.get('check_status')
        check_uids = [u for u in str(info.get('check_uids') or '').split(',') if u]
        copy_uids = [u for u in str(info.get('check_copy_uids') or '').split(',') if u]

        records = []
        for record in check_records or []:
            records.append({
                'time': (record.get('check_time') or '')[:16],
                'userName': record.get('check_user') or '',
                'action': FLOW_RECORD_STATUS_MAP.get(record.get('check_status'), ''),
                'opinion': record.get('content') or '',
                'step_id': record.get('step_id'),
                'check_status': record.get('check_status'),
            })
        # 审批记录按时间正序展示
        records.reverse()

        steps = await cls._get_flow_steps(db, info.get('id'), info.get('check_flow_id'))
        user_ids = {int(u) for u in check_uids + copy_uids if u.isdigit()}
        for step in steps:
            user_ids.update(int(u) for u in str(step.check_uids or '').split(',') if u.isdigit())
        name_map = await cls._get_user_nick_names(db, user_ids)

        flow_nodes = [{'userName': info.get('admin_name') or '-', 'action': '创建'}]
        for step in steps:
            step_records = [r for r in records if r['step_id'] == step.id]
            approved = [r for r in step_records if r['check_status'] in (1, 2)]
            rejected = [r for r in step_records if r['check_status'] == 3]
            if approved:
                action = '通过'
                names = '、'.join(r['userName'] for r in approved)
            elif rejected:
                action = '拒绝'
                names = '、'.join(r['userName'] for r in rejected)
            else:
                if check_status == 2:
                    action = '通过'
                elif check_status == 3:
                    action = '拒绝'
                elif check_status == 4:
                    action = '撤销'
                else:
                    action = '待审批'
                names = '、'.join(
                    name_map.get(int(u), '') for u in str(step.check_uids or '').split(',') if u.isdigit()
                )
            flow_nodes.append({'userName': names or step.flow_name, 'action': action})

        current_approver = '-'
        if check_status in (0, 1) and check_uids:
            current_approver = '、'.join(name_map.get(int(u), '') for u in check_uids if u.isdigit()) or '-'
        copy_user = '、'.join(name_map.get(int(u), '') for u in copy_uids if u.isdigit()) or '-'

        return {
            'statusText': CHECK_STATUS_MAP.get(check_status, ''),
            'checkStatus': check_status,
            'currentApprover': current_approver,
            'copyUser': copy_user,
            'flowNodes': flow_nodes,
            'records': [
                {'time': r['time'], 'userName': r['userName'], 'action': r['action'], 'opinion': r['opinion']}
                for r in records
            ],
            # 审批单不展示申请人提交记录
            'printRecords': [
                {'time': r['time'], 'userName': r['userName'], 'action': r['action'], 'opinion': r['opinion']}
                for r in records if r['check_status'] != 0
            ],
        }
