# 修改行政区划自增属性
ALTER TABLE oa20_dev.oa_area MODIFY COLUMN id int(11) unsigned NOT NULL;

#售票管理，开票状态添加未开票状态
ALTER TABLE oa20_dev.oa_ticket MODIFY COLUMN open_status tinyint(1) unsigned DEFAULT 1 NULL COMMENT '开票状态：0,未开票，1正常 2已作废';

# 导入部门sql
DELIMITER $$

DROP PROCEDURE IF EXISTS update_ancestors$$

CREATE PROCEDURE update_ancestors()
BEGIN
    DECLARE rows_affected INT DEFAULT 1;
    DECLARE loop_count INT DEFAULT 0;

    -- 初始设置：顶级部门 ancestors = '0'
    UPDATE sys_dept SET ancestors = NULL;
    UPDATE sys_dept SET ancestors = '0' WHERE parent_id = 0 OR parent_id IS NULL;

    -- 循环更新子部门
    WHILE rows_affected > 0 AND loop_count < 20 DO
        UPDATE sys_dept AS child
        JOIN sys_dept AS parent ON child.parent_id = parent.dept_id
        SET child.ancestors = CONCAT(parent.ancestors, ',', parent.dept_id)
        WHERE child.ancestors IS NULL
          AND parent.ancestors IS NOT NULL;

        SET rows_affected = ROW_COUNT();
        SET loop_count = loop_count + 1;
    END WHILE;

    -- 处理孤儿部门（父级不存在或未更新成功）
    UPDATE sys_dept SET ancestors = '0' WHERE ancestors IS NULL;
END$$

DELIMITER ;

-- 执行存储过程
CALL update_ancestors();

-- 删除存储过程（可选）
DROP PROCEDURE IF EXISTS update_ancestors;
# 导入部门结束

# 导入角色
START TRANSACTION;

-- 插入数据，忽略主键冲突
INSERT IGNORE INTO sys_role (
    role_id,
    role_name,
    role_key,
    role_sort,
    data_scope,
    menu_check_strictly,
    dept_check_strictly,
    status,
    del_flag,
    create_by,
    create_time,
    update_by,
    update_time,
    remark
)
SELECT
    oa.id,
    LEFT(oa.title, 30),   -- 截断过长的角色名
    CONCAT('group_', oa.id),   -- 生成唯一 role_key
    0,                     -- role_sort 默认 0
    '1',                   -- data_scope 全部数据权限
    1,                     -- menu_check_strictly
    1,                     -- dept_check_strictly
    CASE
        WHEN oa.status = 1 THEN '0'   -- 启用 → 正常
        WHEN oa.status = 0 THEN '1'   -- 禁用 → 停用
        ELSE '1'                      -- 其他 → 停用
    END,
    CASE
        WHEN oa.status = -1 THEN '2'  -- 删除标记
        ELSE '0'
    END,
    'migration',
    FROM_UNIXTIME(oa.create_time),
    'migration',
    FROM_UNIXTIME(oa.update_time),
    oa.`desc`
FROM oa_admin_group oa;

COMMIT;
# 导入角色结束
-- 修复排序规则冲突：oa_admin 合并到 sys_user（无冲突版）
INSERT INTO oa20_dev_test.sys_user (
    dept_id,
    did,
    pid,
    position_id,
    position_name,
    position_rank,
    user_name,
    nick_name,
    user_type,
    is_staff,
    email,
    phonenumber,
    job_number,
    birthday,
    age,
    work_date,
    work_location,
    native_place,
    nation,
    home_address,
    current_address,
    contact,
    contact_mobile,
    resident_type,
    resident_place,
    graduate_school,
    graduate_day,
    political,
    marital_status,
    idcard,
    education,
    speciality,
    social_account,
    medical_account,
    provident_account,
    bank_account,
    bank_info,
    sex,
    avatar,
    file_ids,
    user_desc,
    is_hide,
    entry_time,
    delete_time,
    password,
    status,
    del_flag,
    login_ip,
    login_num,
    is_lock,
    login_date,
    pwd_update_date,
    create_time,
    update_time,
    remark,
    auth_did,
    auth_dids,
    son_dids,
    admin_status
)
SELECT
    0 AS dept_id,
    a.did,
    a.pid,
    a.position_id,
    a.position_name,
    a.position_rank,
    a.username AS user_name,
    a.name AS nick_name,
    CASE a.type
        WHEN 1 THEN '01'
        WHEN 2 THEN '02'
        WHEN 3 THEN '03'
        ELSE '00'
        END AS user_type,
    a.is_staff,
    a.email,
    CAST(a.mobile AS CHAR) AS phonenumber,
    a.job_number,
    a.birthday,
    a.age,
    a.work_date,
    a.work_location,
    a.native_place,
    a.nation,
    a.home_address,
    a.current_address,
    a.contact,
    a.contact_mobile,
    a.resident_type,
    a.resident_place,
    a.graduate_school,
    a.graduate_day,
    a.political,
    a.marital_status,
    a.idcard,
    a.education,
    a.speciality,
    a.social_account,
    a.medical_account,
    a.provident_account,
    a.bank_account,
    a.bank_info,
    CASE a.sex
        WHEN 1 THEN '0'
        WHEN 2 THEN '1'
        ELSE '2'
        END AS sex,
    a.thumb AS avatar,
    a.file_ids,
    a.desc AS user_desc,
    a.is_hide,
    a.entry_time,
    a.delete_time,
    a.pwd AS password,
    CASE a.status
        WHEN -1 THEN '1'
        WHEN 0 THEN '1'
        WHEN 1 THEN '0'
        WHEN 2 THEN '1'
        ELSE '1'
        END AS status,
    IF(a.delete_time > 0, '2', '0') AS del_flag,
    a.last_login_ip AS login_ip,
    a.login_num,
    a.is_lock,
    FROM_UNIXTIME(a.last_login_time) AS login_date,
    NULL AS pwd_update_date,
    CASE WHEN a.create_time > 0 THEN FROM_UNIXTIME(a.create_time) ELSE NOW() END AS create_time,
    CASE WHEN a.update_time > 0 THEN FROM_UNIXTIME(a.update_time) ELSE NOW() END AS update_time,
    '' AS remark,
    a.auth_did,
    a.auth_dids,
    a.son_dids,
    a.status AS admin_status
FROM oa20_dev_test.oa_admin a
WHERE NOT EXISTS (
    SELECT 1 FROM oa20_dev_test.sys_user u
    WHERE
       -- 强制统一排序规则，解决报错
        (u.job_number = a.job_number COLLATE utf8mb4_unicode_ci AND u.job_number != '')
       OR
        (u.phonenumber = CAST(a.mobile AS CHAR) COLLATE utf8mb4_unicode_ci AND a.mobile != 0)
);

-- 合并岗位数据：oa_position 同步到 sys_post（已修复字符集排序冲突）
INSERT INTO oa20_dev_test.sys_post (
    post_code,
    post_name,
    post_sort,
    work_price,
    status,
    create_time,
    update_time,
    remark
)
SELECT
    -- 岗位编码：用 id 生成唯一编码（无重复）
    CONCAT('POST_', a.id) AS post_code,
    a.title AS post_name,
    -- 排序：默认 0 或自定
    0 AS post_sort,
    a.work_price,
    -- 状态对齐：oa(-1删除/0禁用/1启用) → sys(0正常/1停用)
    CASE a.status
        WHEN 1 THEN '0'  -- 启用 → 正常
        WHEN 0 THEN '1'  -- 禁用 → 停用
        WHEN -1 THEN '1' -- 删除 → 停用
        ELSE '1'
        END AS status,
    CASE WHEN a.create_time > 0 THEN FROM_UNIXTIME(a.create_time) ELSE NOW() END AS create_time,
    CASE WHEN a.update_time > 0 THEN FROM_UNIXTIME(a.update_time) ELSE NOW() END AS update_time,
    a.remark
FROM oa20_dev_test.oa_position a
-- 关键：岗位名称已存在则不插入，避免重复
WHERE NOT EXISTS (
    SELECT 1 FROM oa20_dev_test.sys_post p
    WHERE p.post_name = a.title COLLATE utf8mb4_unicode_ci
);

-- 根据用户名匹配，将 oa_admin.did 赋值给 sys_user.dept_id
UPDATE oa20_dev_test.sys_user u
    JOIN oa20_dev_test.oa_admin a
ON u.user_name = a.username COLLATE utf8mb4_unicode_ci  -- 按用户名匹配 + 解决字符集冲突
    SET u.dept_id = a.did ; -- 把旧表部门id 赋值给新表dept_id
-- 根据用户名匹配，将 sys_user.user_id 改为 oa_admin.id（保持ID一致）
UPDATE oa20_dev_test.sys_user u
    INNER JOIN oa20_dev_test.oa_admin a
ON u.user_name = a.username COLLATE utf8mb4_unicode_ci
    SET u.user_id = a.id;  -- 关键：把旧表id赋值给新表user_id
--招投标信息 添加负责人字段
ALTER TABLE oa_project_tender ADD tender_leader_id varchar(100) NULL COMMENT '标书负责人id';
--招投标信息 同步负责人id
UPDATE oa_project_tender t
    JOIN sys_user u
ON CONVERT(u.nick_name USING utf8mb4) COLLATE utf8mb4_unicode_ci =
    CONVERT(t.tender_leader USING utf8mb4) COLLATE utf8mb4_unicode_ci
    SET t.tender_leader_id = u.user_id
WHERE t.tender_leader IS NOT NULL;
--项目周期字段
ALTER TABLE oa_project_tender ADD project_cycle_num int NULL COMMENT '项目周期(X)月';
--统一账号标识是否已购字典
update oa_website_account set has_uk='N' where TRIM(has_uk)='无';
update oa_website_account set has_uk='Y' where TRIM(has_uk)='已购';
--社保相关表数据
-- 根据不同的城市/部门创建社保记录
-- 这里假设根据用户的 work_location（工作地点）或 did（部门）来分组创建社保记录

INSERT INTO `oa_social_security` (`city`, `project_name`, `social_date`, `status`, `create_time`, `update_time`, `delete_time`)
SELECT DISTINCT
    CASE u.work_location
        WHEN 1 THEN '北京'
        WHEN 2 THEN '上海'
        WHEN 3 THEN '广州'
        WHEN 4 THEN '深圳'
        WHEN 5 THEN '杭州'
        WHEN 6 THEN '成都'
        WHEN 7 THEN '武汉'
        WHEN 8 THEN '南京'
        WHEN 9 THEN '西安'
        WHEN 10 THEN '重庆'
        ELSE '其他城市'
        END AS city,
    CONCAT(CASE u.work_location
               WHEN 1 THEN '北京'
               WHEN 2 THEN '上海'
               WHEN 3 THEN '广州'
               WHEN 4 THEN '深圳'
               WHEN 5 THEN '杭州'
               WHEN 6 THEN '成都'
               WHEN 7 THEN '武汉'
               WHEN 8 THEN '南京'
               WHEN 9 THEN '西安'
               WHEN 10 THEN '重庆'
               ELSE '其他'
               END, '社保项目') AS project_name,
    UNIX_TIMESTAMP(DATE_ADD(NOW(), INTERVAL 30 DAY)) AS social_date,
    1 AS status,
    UNIX_TIMESTAMP() AS create_time,
    UNIX_TIMESTAMP() AS update_time,
    0 AS delete_time
FROM sys_user u
WHERE u.del_flag = '0'
  AND u.admin_status = 1
  AND u.work_location > 0;

-- 如果 work_location 字段没有数据，可以根据部门或其他字段来创建
-- 或者创建一个默认的社保记录
INSERT INTO `oa_social_security` (`city`, `project_name`, `social_date`, `status`, `create_time`, `update_time`, `delete_time`)
VALUES
    ('默认城市', '公司统一社保项目', UNIX_TIMESTAMP(DATE_ADD(NOW(), INTERVAL 30 DAY)), 1, UNIX_TIMESTAMP(), UNIX_TIMESTAMP(), 0)
    ON DUPLICATE KEY UPDATE project_name = VALUES(project_name);





-- 将所有在职员工关联到对应的社保记录
INSERT INTO `oa_social_security_user` (`social_id`, `user_id`, `status`, `create_time`, `update_time`, `delete_time`)
SELECT
    ss.id AS social_id,
    u.user_id AS user_id,
    1 AS status,
    UNIX_TIMESTAMP() AS create_time,
    UNIX_TIMESTAMP() AS update_time,
    0 AS delete_time
FROM sys_user u
         INNER JOIN oa_social_security ss ON (
    -- 根据工作地点匹配社保记录
    ss.city = CASE u.work_location
                  WHEN 1 THEN '北京'
                  WHEN 2 THEN '上海'
                  WHEN 3 THEN '广州'
                  WHEN 4 THEN '深圳'
                  WHEN 5 THEN '杭州'
                  WHEN 6 THEN '成都'
                  WHEN 7 THEN '武汉'
                  WHEN 8 THEN '南京'
                  WHEN 9 THEN '西安'
                  WHEN 10 THEN '重庆'
                  ELSE '其他城市'
        END
        OR
        -- 如果没有匹配到具体城市，则关联到默认社保记录
    (u.work_location = 0 OR u.work_location IS NULL) AND ss.city = '默认城市'
    )
WHERE u.del_flag = '0'
  AND u.admin_status = 1
  AND ss.delete_time = 0
  AND ss.status = 1
  AND NOT EXISTS (
    SELECT 1 FROM oa_social_security_user ssu
    WHERE ssu.social_id = ss.id
      AND ssu.user_id = u.user_id
      AND ssu.delete_time = 0
);

# 废弃客户菜单：oa_customer 新增删除人字段（记录删除 / 废弃操作人）
ALTER TABLE `oa_customer`
    ADD COLUMN `delete_uid` int NOT NULL DEFAULT '0' COMMENT '删除人/废弃人用户ID' AFTER `discard_time`;

# 项目管理 - 月度项目台账表
CREATE TABLE IF NOT EXISTS `oa_project_monthly` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `stat_month` char(7) NOT NULL DEFAULT '' COMMENT '年度/统计月份 YYYY-MM（列表“年度”列与月度筛选共用）',
  `customer_name` varchar(255) NOT NULL DEFAULT '' COMMENT '客户名称',
  `project_name` varchar(255) NOT NULL DEFAULT '' COMMENT '项目名称',
  `contract_signed` tinyint NOT NULL DEFAULT 0 COMMENT '合同是否签订：0否 1是',
  `planned_cost` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT '预计投入成本',
  `actual_cost` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT '实际投入成本',
  `planned_profit` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT '预计项目利润',
  `actual_profit` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT '实际项目利润',
  `collection_agreement` varchar(500) NOT NULL DEFAULT '' COMMENT '合同收款约定',
  `invoiced_amount` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT '实际开票金额',
  `received_amount` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT '实际收款金额',
  `project_closed` tinyint NOT NULL DEFAULT 0 COMMENT '是否结项：0否 1是',
  `project_id` int NOT NULL DEFAULT 0 COMMENT '关联旧项目ID（可选）',
  `remark` varchar(1000) NOT NULL DEFAULT '' COMMENT '备注',
  `admin_id` int NOT NULL DEFAULT 0 COMMENT '创建人',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建/上传/新增时间（秒）',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '更新时间（秒）',
  `delete_time` bigint NOT NULL DEFAULT 0 COMMENT '删除时间（秒），0为未删除',
  `tenant_id` bigint NOT NULL DEFAULT 1 COMMENT '租户ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_month_project_customer` (`stat_month`, `project_name`, `customer_name`, `delete_time`),
  KEY `idx_stat_month` (`stat_month`),
  KEY `idx_project_name` (`project_name`),
  KEY `idx_customer_name` (`customer_name`),
  KEY `idx_update_time` (`update_time`),
  KEY `idx_delete_time` (`delete_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='项目月度台账表';

-- 月度项目台账菜单与权限（开发环境已执行；其他环境请确认 menu_id 未占用后手动取消注释执行）
-- INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
-- VALUES (3700, '月度项目台账', 2089, 4, 'monthly', 'project/monthly/index', NULL, '', 1, 0, 'C', '0', '0', 'project:monthly:list', 'list', 'admin', NOW(), 'admin', NOW(), '月度项目台账');
-- INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
-- VALUES
-- (3701, '查询', 3700, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'project:monthly:query', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3702, '新增', 3700, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'project:monthly:add', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3703, '编辑', 3700, 3, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'project:monthly:edit', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3704, '删除', 3700, 4, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'project:monthly:remove', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3705, '导入', 3700, 5, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'project:monthly:import', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3706, '导出', 3700, 6, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'project:monthly:export', '#', 'admin', NOW(), 'admin', NOW(), '');
-- INSERT IGNORE INTO `sys_role_menu` (`role_id`, `menu_id`)
-- SELECT DISTINCT rm.role_id, m.menu_id
-- FROM `sys_role_menu` rm
-- CROSS JOIN (SELECT 3700 AS menu_id UNION ALL SELECT 3701 UNION ALL SELECT 3702 UNION ALL SELECT 3703 UNION ALL SELECT 3704 UNION ALL SELECT 3705 UNION ALL SELECT 3706) m
-- WHERE rm.menu_id = 2090;
-- INSERT IGNORE INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3700), (1, 3701), (1, 3702), (1, 3703), (1, 3704), (1, 3705), (1, 3706);

# 服务客户结算表
CREATE TABLE IF NOT EXISTS `oa_service_customer_settlement` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `stat_year` smallint NOT NULL DEFAULT 0 COMMENT '年度，如 2026',
  `stat_month` tinyint unsigned NOT NULL DEFAULT 0 COMMENT '月份，1-12',
  `customer_name` varchar(255) NOT NULL DEFAULT '' COMMENT '客户名称',
  `employee_name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `position_name` varchar(100) NOT NULL DEFAULT '' COMMENT '职位',
  `level_name` varchar(100) NOT NULL DEFAULT '' COMMENT '级别',
  `unit_price` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT '单价（元）',
  `actual_attendance_days` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '实际出勤（天）',
  `leave_days` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '请假（天）',
  `overtime_days` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '加班（天）',
  `comp_off_days` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT '调休（天）',
  `payable_amount` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT '实际应结算费用（元）',
  `settled_amount` decimal(15,2) NOT NULL DEFAULT 0.00 COMMENT '实际结算费用（元）',
  `is_settled` tinyint NOT NULL DEFAULT 0 COMMENT '是否结算：0否 1是',
  `remark` varchar(1000) NOT NULL DEFAULT '' COMMENT '备注',
  `admin_id` int NOT NULL DEFAULT 0 COMMENT '创建人',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间（秒）',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '更新时间（秒）',
  `delete_time` bigint NOT NULL DEFAULT 0 COMMENT '删除时间（秒），0为未删除',
  `tenant_id` bigint NOT NULL DEFAULT 1 COMMENT '租户ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_year_month_customer_employee` (`stat_year`, `stat_month`, `customer_name`, `employee_name`, `delete_time`),
  KEY `idx_year_month` (`stat_year`, `stat_month`),
  KEY `idx_customer_name` (`customer_name`),
  KEY `idx_employee_name` (`employee_name`),
  KEY `idx_is_settled` (`is_settled`),
  KEY `idx_update_time` (`update_time`),
  KEY `idx_delete_time` (`delete_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='服务客户结算表';

-- 服务客户结算菜单与权限（parent_id=2089「项目管理」，与项目列表 3700 同级；按项目列表角色复制授权；menu_id 需确认未占用后取消注释执行）
-- INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
-- VALUES (3800, '服务客户结算', 2089, 5, 'customerSettlement', 'service/customerSettlement/index', NULL, '', 1, 0, 'C', '0', '0', 'service:customerSettlement:list', 'money', 'admin', NOW(), 'admin', NOW(), '服务客户结算');
-- INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
-- VALUES
-- (3801, '查询', 3800, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'service:customerSettlement:query', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3802, '新增', 3800, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'service:customerSettlement:add', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3803, '编辑', 3800, 3, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'service:customerSettlement:edit', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3804, '删除', 3800, 4, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'service:customerSettlement:remove', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3805, '导入', 3800, 5, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'service:customerSettlement:import', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3806, '导出', 3800, 6, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'service:customerSettlement:export', '#', 'admin', NOW(), 'admin', NOW(), '');
-- INSERT IGNORE INTO `sys_role_menu` (`role_id`, `menu_id`)
-- SELECT DISTINCT rm.role_id, m.menu_id
-- FROM `sys_role_menu` rm
-- CROSS JOIN (SELECT 3800 AS menu_id UNION ALL SELECT 3801 UNION ALL SELECT 3802 UNION ALL SELECT 3803 UNION ALL SELECT 3804 UNION ALL SELECT 3805 UNION ALL SELECT 3806) m
-- WHERE rm.menu_id = 3700;
-- INSERT IGNORE INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3800), (1, 3801), (1, 3802), (1, 3803), (1, 3804), (1, 3805), (1, 3806);

# 人力总成本明细表
CREATE TABLE IF NOT EXISTS `oa_hr_cost` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `stat_month` char(7) NOT NULL DEFAULT '' COMMENT '月份 YYYY-MM',
  `employee_status` varchar(20) NOT NULL DEFAULT '' COMMENT '员工状态',
  `city_id` int NOT NULL DEFAULT 0 COMMENT '城市ID，关联 oa_area.id（level=2 城市）',
  `city_name` varchar(100) NOT NULL DEFAULT '' COMMENT '城市名称快照',
  `org_id` int NOT NULL DEFAULT 0 COMMENT '组织架构ID，关联 sys_dept.dept_id',
  `org_name` varchar(100) NOT NULL DEFAULT '' COMMENT '组织架构名称快照',
  `employee_name` varchar(100) NOT NULL DEFAULT '' COMMENT '姓名',
  `id_card` varchar(32) NOT NULL COMMENT '身份证号码（必填，判重字段）',
  `entry_date` bigint NOT NULL DEFAULT 0 COMMENT '入职日期（秒）',
  `entry_record_date` varchar(20) NOT NULL DEFAULT '' COMMENT '入职记录（新入职/重新入职）',
  `project_name` varchar(255) NOT NULL DEFAULT '' COMMENT '目前所在项目',
  `contract_salary` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '合同工资',
  `salary_ratio` decimal(5,2) NOT NULL DEFAULT 1.00 COMMENT '算薪比例',
  `base_salary` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '基本工资',
  `performance_salary` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '绩效工资',
  `post_salary` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '岗位工资',
  `attendance_days` decimal(10,2) NOT NULL DEFAULT 0 COMMENT '考勤（天）',
  `customer_fee_tax_included` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '客户费用单（含税）',
  `computer_subsidy` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '电脑补助（加）',
  `meal_subsidy` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '工作日餐补（加）',
  `bonus` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '奖金（加）',
  `subsidy` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '补助（加）',
  `deduction` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '扣款（减）',
  `other_deduction` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '其他扣款（减）',
  `gross_salary` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '未扣五险一金薪资总额（计算）',
  `pension_personal` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '养老个人部分',
  `medical_personal` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '医疗个人部分',
  `unemployment_personal` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '失业个人部分',
  `social_personal_total` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '社保个人合计（计算）',
  `housing_fund_personal` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '公积金个人部分',
  `taxable_salary` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '扣除五险一金税前工资（计算）',
  `income_tax` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '个税代扣代缴',
  `bank_pay_amount` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '银行实际支付金额（计算）',
  `pension_company` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '养老单位部分',
  `unemployment_company` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '失业单位部分',
  `injury_company` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '工伤单位部分',
  `medical_maternity_company` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '（医疗+生育）单位部分',
  `social_company_total` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '社保单位合计（计算）',
  `housing_fund_company` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '公积金单位部分',
  `social_total` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '社保总合计（计算）',
  `housing_fund_total` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '公积金总合计（计算）',
  `company_total_cost` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '企业总成本（计算）',
  `social_base` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '社保基数',
  `housing_fund_base` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '公积金基数',
  `remark` varchar(1000) NOT NULL DEFAULT '' COMMENT '备注',
  `tax_excluded_revenue` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '不含税收入（计算）',
  `gross_profit` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '毛利（计算）',
  `tax_declaration_amount` decimal(18,6) NOT NULL DEFAULT 0 COMMENT '个税申报金额（计算）',
  `admin_id` int NOT NULL DEFAULT 0 COMMENT '创建人',
  `create_time` bigint NOT NULL DEFAULT 0 COMMENT '创建时间（秒）',
  `update_time` bigint NOT NULL DEFAULT 0 COMMENT '更新时间（秒）',
  `delete_time` bigint NOT NULL DEFAULT 0 COMMENT '删除时间（秒），0为未删除',
  `tenant_id` bigint NOT NULL DEFAULT 1 COMMENT '租户ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_month_id_card` (`stat_month`, `id_card`, `delete_time`),
  KEY `idx_stat_month` (`stat_month`),
  KEY `idx_org_id` (`org_id`),
  KEY `idx_city_id` (`city_id`),
  KEY `idx_employee_name` (`employee_name`),
  KEY `idx_delete_time` (`delete_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='人力总成本明细表';

-- 人力成本菜单目录与人力总成本菜单（menu_id 需确认未占用后取消注释执行）
-- INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
-- VALUES (3900, '人力成本', 0, 9, 'humanCost', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'money', 'admin', NOW(), 'admin', NOW(), '人力成本目录');
-- INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
-- VALUES (3901, '人力总成本', 3900, 1, 'hrCost', 'hr/cost/index', NULL, '', 1, 0, 'C', '0', '0', 'hr:cost:list', 'money', 'admin', NOW(), 'admin', NOW(), '人力总成本');
-- INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
-- VALUES
-- (3902, '查询', 3901, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'hr:cost:query', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3903, '新增', 3901, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'hr:cost:add', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3904, '编辑', 3901, 3, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'hr:cost:edit', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3905, '删除', 3901, 4, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'hr:cost:remove', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3906, '导入', 3901, 5, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'hr:cost:import', '#', 'admin', NOW(), 'admin', NOW(), ''),
-- (3907, '导出', 3901, 6, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'hr:cost:export', '#', 'admin', NOW(), 'admin', NOW(), '');
-- INSERT IGNORE INTO `sys_role_menu` (`role_id`, `menu_id`)
-- SELECT DISTINCT rm.role_id, m.menu_id
-- FROM `sys_role_menu` rm
-- CROSS JOIN (SELECT 3900 AS menu_id UNION ALL SELECT 3901 UNION ALL SELECT 3902 UNION ALL SELECT 3903 UNION ALL SELECT 3904 UNION ALL SELECT 3905 UNION ALL SELECT 3906 UNION ALL SELECT 3907) m
-- WHERE rm.menu_id = 3800;
-- INSERT IGNORE INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3900), (1, 3901), (1, 3902), (1, 3903), (1, 3904), (1, 3905), (1, 3906), (1, 3907);

-- finance_stat_menu_start
-- 财务统计菜单与权限（开发库 oa20_dev_test2 落地；财务管理目录 menu_id=2069；menu_id 4000-4020 已确认未占用）
START TRANSACTION;

-- 财务统计目录（M）
INSERT IGNORE INTO `sys_menu`
(`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`,
 `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`,
 `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
(4000, '财务统计', 2069, 7, 'financeStat', NULL, NULL, '',
 1, 0, 'M', '0', '0', '', 'chart',
 'admin', NOW(), 'admin', NOW(), '财务统计目录');

-- 6 个记录菜单（C）
INSERT IGNORE INTO `sys_menu`
(`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`,
 `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`,
 `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
(4001, '借支记录', 4000, 1, 'loanRecord', 'financial/stat/loanRecord/index', NULL, '', 1, 0, 'C', '0', '0', 'finance:stat:loan:list', 'money', 'admin', NOW(), 'admin', NOW(), '借支记录统计'),
(4002, '报销记录', 4000, 2, 'expenseRecord', 'financial/stat/expenseRecord/index', NULL, '', 1, 0, 'C', '0', '0', 'finance:stat:expense:list', 'money', 'admin', NOW(), 'admin', NOW(), '报销记录统计'),
(4003, '开票记录', 4000, 3, 'invoiceRecord', 'financial/stat/invoiceRecord/index', NULL, '', 1, 0, 'C', '0', '0', 'finance:stat:invoice:list', 'money', 'admin', NOW(), 'admin', NOW(), '开票记录统计'),
(4004, '收票记录', 4000, 4, 'ticketRecord', 'financial/stat/ticketRecord/index', NULL, '', 1, 0, 'C', '0', '0', 'finance:stat:ticket:list', 'money', 'admin', NOW(), 'admin', NOW(), '收票记录统计'),
(4005, '回款记录', 4000, 5, 'incomeRecord', 'financial/stat/incomeRecord/index', NULL, '', 1, 0, 'C', '0', '0', 'finance:stat:income:list', 'money', 'admin', NOW(), 'admin', NOW(), '回款记录统计'),
(4006, '付款记录', 4000, 6, 'paymentRecord', 'financial/stat/paymentRecord/index', NULL, '', 1, 0, 'C', '0', '0', 'finance:stat:payment:list', 'money', 'admin', NOW(), 'admin', NOW(), '付款记录统计');

-- 详情按钮（F）
INSERT IGNORE INTO `sys_menu`
(`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`,
 `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`,
 `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
(4007, '借支记录详情', 4001, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:loan:query', '#', 'admin', NOW(), 'admin', NOW(), ''),
(4008, '报销记录详情', 4002, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:expense:query', '#', 'admin', NOW(), 'admin', NOW(), ''),
(4009, '开票记录详情', 4003, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:invoice:query', '#', 'admin', NOW(), 'admin', NOW(), ''),
(4010, '收票记录详情', 4004, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:ticket:query', '#', 'admin', NOW(), 'admin', NOW(), ''),
(4011, '回款记录详情', 4005, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:income:query', '#', 'admin', NOW(), 'admin', NOW(), ''),
(4012, '付款记录详情', 4006, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:payment:query', '#', 'admin', NOW(), 'admin', NOW(), '');

-- 导出按钮（F）
INSERT IGNORE INTO `sys_menu`
(`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`,
 `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`,
 `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
(4013, '借支记录导出', 4001, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:loan:export', '#', 'admin', NOW(), 'admin', NOW(), ''),
(4014, '报销记录导出', 4002, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:expense:export', '#', 'admin', NOW(), 'admin', NOW(), ''),
(4015, '开票记录导出', 4003, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:invoice:export', '#', 'admin', NOW(), 'admin', NOW(), ''),
(4016, '收票记录导出', 4004, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:ticket:export', '#', 'admin', NOW(), 'admin', NOW(), ''),
(4017, '回款记录导出', 4005, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:income:export', '#', 'admin', NOW(), 'admin', NOW(), ''),
(4018, '付款记录导出', 4006, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:payment:export', '#', 'admin', NOW(), 'admin', NOW(), '');

-- 借支记录状态按钮（F）
INSERT IGNORE INTO `sys_menu`
(`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`,
 `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`,
 `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
VALUES
(4019, '借支记录已打款', 4001, 3, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:loan:pay', '#', 'admin', NOW(), 'admin', NOW(), '二次确认后更新打款状态'),
(4020, '借支记录已归还', 4001, 4, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'finance:stat:loan:back', '#', 'admin', NOW(), 'admin', NOW(), '二次确认后更新还款状态');

-- 角色授权：开发环境有效角色（超级管理员 + 财务角色 + 财务经理角色）
INSERT IGNORE INTO `sys_role_menu` (`role_id`, `menu_id`)
SELECT r.role_id, m.menu_id
FROM `sys_role` r
CROSS JOIN `sys_menu` m
WHERE r.del_flag = '0'
  AND r.role_key IN ('admin', 'group_7', 'group_14')
  AND m.menu_id BETWEEN 4000 AND 4020;

COMMIT;
-- finance_stat_menu_end

-- balance_status_label_start
-- 冲抵状态字典文案统一为“未冲抵/部分冲抵/已冲抵”（开发库已执行）
START TRANSACTION;
UPDATE `sys_dict_data` SET `dict_label` = '未冲抵' WHERE `dict_type` = 'balance_status' AND `dict_value` = '0';
UPDATE `sys_dict_data` SET `dict_label` = '部分冲抵' WHERE `dict_type` = 'balance_status' AND `dict_value` = '1';
UPDATE `sys_dict_data` SET `dict_label` = '已冲抵' WHERE `dict_type` = 'balance_status' AND `dict_value` = '2';
COMMIT;
-- balance_status_label_end

-- finance_stat_menu_icon_start
-- 财务统计菜单与按钮图标优化（开发库已执行）
START TRANSACTION;
UPDATE `sys_menu` SET `icon` = CASE `menu_id`
  WHEN 4000 THEN 'chart'
  WHEN 4001 THEN 'money'
  WHEN 4002 THEN 'form'
  WHEN 4003 THEN 'documentation'
  WHEN 4004 THEN 'clipboard'
  WHEN 4005 THEN 'download'
  WHEN 4006 THEN 'upload'
  ELSE `icon`
END WHERE `menu_id` BETWEEN 4000 AND 4006;

UPDATE `sys_menu` SET `icon` = 'eye-open' WHERE `menu_id` BETWEEN 4007 AND 4012;
UPDATE `sys_menu` SET `icon` = 'download' WHERE `menu_id` BETWEEN 4013 AND 4018;
UPDATE `sys_menu` SET `icon` = 'money' WHERE `menu_id` = 4019;
UPDATE `sys_menu` SET `icon` = 'pass' WHERE `menu_id` = 4020;
COMMIT;
-- finance_stat_menu_icon_end

-- balance_status_enum_start
-- 冲抵状态枚举文案与颜色统一：未冲抵(红)、部分冲抵(黄)、已冲抵(绿)
START TRANSACTION;
UPDATE `sys_dict_data`
SET `dict_label` = '未冲抵', `list_class` = 'danger'
WHERE `dict_type` = 'balance_status' AND `dict_value` = '0';

UPDATE `sys_dict_data`
SET `dict_label` = '部分冲抵', `list_class` = 'warning'
WHERE `dict_type` = 'balance_status' AND `dict_value` = '1';

UPDATE `sys_dict_data`
SET `dict_label` = '已冲抵', `list_class` = 'success'
WHERE `dict_type` = 'balance_status' AND `dict_value` = '2';
COMMIT;
-- balance_status_enum_end

-- balance_status_enum_color_fix_start
-- 按需求样例图片修正冲抵状态颜色：未冲抵(绿)、部分冲抵(蓝)、已冲抵(红)
START TRANSACTION;
UPDATE `sys_dict_data`
SET `dict_label` = '未冲抵', `list_class` = 'success'
WHERE `dict_type` = 'balance_status' AND `dict_value` = '0';

UPDATE `sys_dict_data`
SET `dict_label` = '部分冲抵', `list_class` = 'primary'
WHERE `dict_type` = 'balance_status' AND `dict_value` = '1';

UPDATE `sys_dict_data`
SET `dict_label` = '已冲抵', `list_class` = 'danger'
WHERE `dict_type` = 'balance_status' AND `dict_value` = '2';
COMMIT;
-- balance_status_enum_color_fix_end


-- resume_auto_release_job_start
-- 简历满一周自动释放：新增定时任务配置（已存在则跳过）
INSERT INTO `sys_job`
  (`job_name`, `job_group`, `job_executor`, `invoke_target`, `job_args`, `job_kwargs`,
   `cron_expression`, `misfire_policy`, `concurrent`, `status`, `create_by`, `create_time`, `remark`)
SELECT
  '简历满一周自动释放', 'default', 'default', 'module_task.resume_release_task.job', NULL, NULL,
  '0 0 1 * * ?', '3', '0', '0', 'admin', sysdate(),
  '简历最近一次操作满 7 天，且状态为初始/已投递/未通过时，自动改为已释放'
WHERE NOT EXISTS (
  SELECT 1 FROM `sys_job` WHERE `invoke_target` = 'module_task.resume_release_task.job'
);
-- resume_auto_release_job_end
