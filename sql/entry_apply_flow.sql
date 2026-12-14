-- ============================================================
-- 入职申请 审批流初始化脚本
-- 适用数据库：PostgreSQL
-- 说明：程序已内置审批流（/api/flow/*），本脚本只负责注册审批模块、
--       审批类型（与 oa_entry_apply 表绑定）和一条默认审批流程。
--       审批人解析规则与其它模块一致，checkRole=1 表示“当前部门负责人”，
--       需保证 oa_admin.did 对应部门的 leader_ids 已配置；也可在执行后
--       到“审批流程管理”中调整节点。
-- ============================================================

DO $$
DECLARE
    v_now        bigint := EXTRACT(EPOCH FROM NOW())::bigint;
    v_admin_id   integer;
    v_module_id  integer;
    v_cate_id    integer;
BEGIN
    SELECT user_id INTO v_admin_id FROM sys_user ORDER BY user_id LIMIT 1;
    v_admin_id := COALESCE(v_admin_id, 1);

    -- 1、审批模块：人事管理
    SELECT id INTO v_module_id
    FROM oa_flow_module
    WHERE title = '人事管理' AND status <> -1
    ORDER BY id
    LIMIT 1;

    IF v_module_id IS NULL THEN
        INSERT INTO oa_flow_module (title, icon, sort, department_ids, status, create_time, update_time)
        VALUES ('人事管理', 'user', 10, '', 1, v_now, v_now)
        RETURNING id INTO v_module_id;
    END IF;

    -- 2、审批类型：入职申请
    --    name 为接口提交/审批时使用的 check_name，check_table 必须与业务表一致
    SELECT id INTO v_cate_id
    FROM oa_flow_cate
    WHERE name = 'entry_apply' AND status <> -1
    ORDER BY id
    LIMIT 1;

    IF v_cate_id IS NULL THEN
        INSERT INTO oa_flow_cate (
            title, name, module_id, check_table, icon, department_ids, sort,
            is_copy, is_file, is_export, is_back, is_reversed, form,
            add_url, view_url, form_id, is_list, status, template_id,
            create_time, update_time
        )
        VALUES (
            '入职申请', 'entry_apply', v_module_id, 'oa_entry_apply', 'user', '', 10,
            1, 1, 0, 1, 0, 1,
            '/personnel/entry/apply/add', '/personnel/entry/apply/detail', 0, 1, 1, 0,
            v_now, v_now
        )
        RETURNING id INTO v_cate_id;
    END IF;

    -- 3、默认审批流程：当前部门负责人或签
    IF NOT EXISTS (
        SELECT 1 FROM oa_flow
        WHERE cate_id = v_cate_id AND title = '入职申请审批流' AND delete_time = 0
    ) THEN
        INSERT INTO oa_flow (
            title, cate_id, check_type, department_ids, copy_uids, flow_list,
            status, remark, admin_id, create_time, update_time, delete_time
        )
        VALUES (
            '入职申请审批流', v_cate_id, 2, '', '',
            '[{"flowName":"部门负责人审批","checkRole":1,"checkTypes":2}]',
            1, '默认流程：当前部门负责人或签，可在审批流程管理中调整节点', v_admin_id,
            v_now, v_now, 0
        );
    END IF;

    RAISE NOTICE '入职申请审批流初始化完成，审批类型ID=%', v_cate_id;
END $$;
