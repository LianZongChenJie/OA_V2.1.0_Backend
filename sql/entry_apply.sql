-- ============================================================
-- 入职申请管理 建表脚本（已按后端校验代码对齐）
-- 适用数据库：PostgreSQL
-- 对齐原则：以服务层校验为准
--   后端强校验（必填）：姓名 name、性别 sex、手机号 mobile、身份证号 idcard、
--                       所在城市 native_place、年龄 age、最高学历 education、
--                       毕业院校 graduate_school、毕业年份 graduate_day
--   其余业务字段一律可空；系统字段（创建/审核/时间戳）仍 NOT NULL 带默认值
-- 说明：菜单与按钮权限已在“系统管理-菜单管理”中配置（perms 为 personnel:talent:*），
--       本脚本只负责业务表结构。
-- ============================================================

-- 1、入职申请表
CREATE TABLE IF NOT EXISTS oa_entry_apply (
    id                 serial        NOT NULL,
    -- 基本信息
    name               varchar(100)  NOT NULL,          -- 必填（代码校验）
    sex                smallint      NOT NULL,          -- 必填（代码校验）
    mobile             varchar(20)   NOT NULL,          -- 必填（代码校验）
    idcard             varchar(20)   NOT NULL,          -- 必填（代码校验）
    native_place       varchar(100)  NOT NULL,          -- 必填（代码校验）
    age                integer       NOT NULL,          -- 必填（代码校验）
    email              varchar(100),
    birthday           varchar(20),
    nation             varchar(50),
    political          smallint,
    marital_status     smallint,
    work_date          varchar(20),
    resident_type      smallint,
    resident_place     varchar(200),
    home_address       varchar(255),
    current_address    varchar(255),
    contact            varchar(50),
    contact_mobile     varchar(20),
    personal_desc      text,
    thumb              varchar(255),
    -- 教育信息
    education          varchar(50)   NOT NULL,          -- 必填（代码校验）
    graduate_school    varchar(255)  NOT NULL,          -- 必填（代码校验）
    graduate_day       varchar(20)   NOT NULL,          -- 必填（代码校验）
    speciality         varchar(100),
    speciality_cate    varchar(100),
    -- 入职信息
    entry_did          integer,
    pid                integer,
    position_id        integer,
    entry_time         bigint,
    position_rank      integer,
    staffing           integer,
    confirm_status     smallint      NOT NULL DEFAULT 0,
    user_id            integer       NOT NULL DEFAULT 0,
    -- 创建信息
    resume_id          integer       NOT NULL DEFAULT 0,
    admin_id           integer       NOT NULL DEFAULT 0,
    did                integer       NOT NULL DEFAULT 0,
    -- 审核信息
    check_status       smallint      NOT NULL DEFAULT 0,
    check_flow_id      integer       NOT NULL DEFAULT 0,
    check_step_sort    integer       NOT NULL DEFAULT 0,
    check_uids         varchar(500)  NOT NULL DEFAULT '',
    check_last_uid     varchar(500)  NOT NULL DEFAULT '',
    check_history_uids varchar(500)  NOT NULL DEFAULT '',
    check_copy_uids    varchar(500)  NOT NULL DEFAULT '',
    check_time         bigint        NOT NULL DEFAULT 0,
    -- 时间戳
    create_time        bigint        NOT NULL DEFAULT 0,
    update_time        bigint        NOT NULL DEFAULT 0,
    delete_time        bigint        NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

COMMENT ON TABLE oa_entry_apply IS '入职申请表';
COMMENT ON COLUMN oa_entry_apply.id IS 'ID';
COMMENT ON COLUMN oa_entry_apply.name IS '员工姓名(必填)';
COMMENT ON COLUMN oa_entry_apply.sex IS '性别(必填):1男,2女';
COMMENT ON COLUMN oa_entry_apply.mobile IS '手机号码(必填)';
COMMENT ON COLUMN oa_entry_apply.idcard IS '身份证号码(必填)';
COMMENT ON COLUMN oa_entry_apply.native_place IS '所在城市(必填)';
COMMENT ON COLUMN oa_entry_apply.age IS '年龄(必填)';
COMMENT ON COLUMN oa_entry_apply.email IS '电子邮箱';
COMMENT ON COLUMN oa_entry_apply.birthday IS '出生年月日';
COMMENT ON COLUMN oa_entry_apply.nation IS '民族';
COMMENT ON COLUMN oa_entry_apply.political IS '政治面貌:0无,1中共党员,2共青团员,3群众,4民主党派';
COMMENT ON COLUMN oa_entry_apply.marital_status IS '婚姻状况:1未婚,2已婚';
COMMENT ON COLUMN oa_entry_apply.work_date IS '参加工作日期';
COMMENT ON COLUMN oa_entry_apply.resident_type IS '户口性质:1农业户口,2城镇户口';
COMMENT ON COLUMN oa_entry_apply.resident_place IS '户口所在地';
COMMENT ON COLUMN oa_entry_apply.home_address IS '家庭住址';
COMMENT ON COLUMN oa_entry_apply.current_address IS '现住地址';
COMMENT ON COLUMN oa_entry_apply.contact IS '紧急联系人';
COMMENT ON COLUMN oa_entry_apply.contact_mobile IS '紧急联系电话';
COMMENT ON COLUMN oa_entry_apply.personal_desc IS '个人简介';
COMMENT ON COLUMN oa_entry_apply.thumb IS '头像';
COMMENT ON COLUMN oa_entry_apply.education IS '最高学历(必填)';
COMMENT ON COLUMN oa_entry_apply.graduate_school IS '毕业院校(必填)';
COMMENT ON COLUMN oa_entry_apply.graduate_day IS '毕业年份(必填)';
COMMENT ON COLUMN oa_entry_apply.speciality IS '专业';
COMMENT ON COLUMN oa_entry_apply.speciality_cate IS '专业目录';
COMMENT ON COLUMN oa_entry_apply.entry_did IS '入职部门ID';
COMMENT ON COLUMN oa_entry_apply.pid IS '上级主管ID';
COMMENT ON COLUMN oa_entry_apply.position_id IS '岗位/职称ID';
COMMENT ON COLUMN oa_entry_apply.entry_time IS '入职时间';
COMMENT ON COLUMN oa_entry_apply.position_rank IS '职级ID';
COMMENT ON COLUMN oa_entry_apply.staffing IS '编制ID';
COMMENT ON COLUMN oa_entry_apply.confirm_status IS '确认入职状态:0暂未确认入职,1已确认入职';
COMMENT ON COLUMN oa_entry_apply.user_id IS '入职员工用户ID:0暂未确认入职';
COMMENT ON COLUMN oa_entry_apply.resume_id IS '来源简历ID:0手工创建,非0面试通过自动生成';
COMMENT ON COLUMN oa_entry_apply.admin_id IS '创建人';
COMMENT ON COLUMN oa_entry_apply.did IS '创建人所在部门';
COMMENT ON COLUMN oa_entry_apply.check_status IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN oa_entry_apply.check_flow_id IS '审核流程ID';
COMMENT ON COLUMN oa_entry_apply.check_step_sort IS '当前审批步骤';
COMMENT ON COLUMN oa_entry_apply.check_uids IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN oa_entry_apply.check_last_uid IS '上一审批人';
COMMENT ON COLUMN oa_entry_apply.check_history_uids IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN oa_entry_apply.check_copy_uids IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN oa_entry_apply.check_time IS '审核通过时间';
COMMENT ON COLUMN oa_entry_apply.create_time IS '创建时间';
COMMENT ON COLUMN oa_entry_apply.update_time IS '更新时间';
COMMENT ON COLUMN oa_entry_apply.delete_time IS '删除时间';

-- 2、常用查询索引
CREATE INDEX IF NOT EXISTS idx_oa_entry_apply_admin_id ON oa_entry_apply (admin_id);
CREATE INDEX IF NOT EXISTS idx_oa_entry_apply_resume_id ON oa_entry_apply (resume_id);
CREATE INDEX IF NOT EXISTS idx_oa_entry_apply_entry_did ON oa_entry_apply (entry_did);
CREATE INDEX IF NOT EXISTS idx_oa_entry_apply_check_status ON oa_entry_apply (check_status);
CREATE INDEX IF NOT EXISTS idx_oa_entry_apply_create_time ON oa_entry_apply (create_time);
CREATE INDEX IF NOT EXISTS idx_oa_entry_apply_mobile ON oa_entry_apply (mobile);
CREATE INDEX IF NOT EXISTS idx_oa_entry_apply_idcard ON oa_entry_apply (idcard);

-- 3、与“编辑”按钮保持一致的角色授权
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT rm.role_id, m.menu_id
FROM sys_role_menu rm
JOIN sys_menu m ON m.perms = 'personnel:talent:entry'
WHERE rm.menu_id = (SELECT menu_id FROM sys_menu WHERE perms = 'personnel:talent:update' LIMIT 1)
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menu x WHERE x.role_id = rm.role_id AND x.menu_id = m.menu_id
  );