-- 员工生日月度提醒 - 菜单、权限与定时任务初始化脚本
-- 适用环境：MySQL
-- 说明：执行前请确认 template_id 已创建，并按实际人事/行政部门ID调整 dept_ids。

-- 1. 员工生日墙菜单（挂在人事管理 2036 下）
INSERT INTO sys_menu (
    menu_id, menu_name, parent_id, order_num, path, component, query, route_name,
    is_frame, is_cache, menu_type, visible, status, perms, icon, create_by,
    create_time, update_by, update_time, remark
)
SELECT 9200, '员工生日墙', 2036, 18, 'birthdayWall', 'personnel/birthdayWall/index', '', '',
       1, 0, 'C', '0', '0', 'system:birthdayWall:list', 'user', 'admin',
       SYSDATE(), '', NULL, '员工生日墙菜单'
WHERE NOT EXISTS (SELECT 1 FROM sys_menu WHERE menu_id = 9200);

-- 2. 给已拥有人事管理父菜单的角色授权生日墙菜单
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT DISTINCT rm.role_id, 9200
FROM sys_role_menu rm
WHERE rm.menu_id = 2036
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menu srm
      WHERE srm.role_id = rm.role_id AND srm.menu_id = 9200
  );

-- 3. 定时任务配置示例
-- template_id：普通消息模板ID；dept_ids：人事/行政部门ID，多个逗号分隔
-- 当前开发库行政部 dept_id = 132，人事部 dept_id = 133。
INSERT INTO sys_job (
    job_id, job_name, job_group, job_executor, invoke_target, job_args, job_kwargs,
    cron_expression, misfire_policy, concurrent, status, create_by, create_time,
    update_by, update_time, remark
)
SELECT 9200, '员工生日月度提醒', 'default', 'default',
       'module_task.birthday_summary_task.job',
       NULL,
       '{"template_id": 21, "dept_ids": "132,133", "include_children": true}',
       '0 0 9 1 * ?', '3', '1', '0', 'admin', SYSDATE(), '', NULL,
       '每月1日09:00统计当月生日员工，并提醒人事/行政人员'
WHERE NOT EXISTS (SELECT 1 FROM sys_job WHERE job_id = 9200);
