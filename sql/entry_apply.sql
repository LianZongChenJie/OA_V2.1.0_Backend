-- ============================================================
-- 入职申请管理 建表脚本
-- 适用数据库：PostgreSQL（项目当前使用 PG，改 MySQL 需替换 COMMENT ON 与时间函数）
-- 说明：菜单与按钮权限已在“系统管理-菜单管理”中配置（perms 为 personnel:talent:*），
--       本脚本只负责业务表结构。
--       仅表单中带 * 的字段为必填（姓名、性别、手机号、出生日期、户口性质、入职部门、
--       岗位/职称、入职时间、职级、编制），其余字段均可为空。
-- ============================================================

-- 1、入职申请表
CREATE TABLE IF NOT EXISTS oa_entry_apply (
    id               serial        NOT NULL,
    -- 基本信息
    name             varchar(100)  NOT NULL DEFAULT '',
    sex              smallint      NOT NULL DEFAULT 0,
    mobile           varchar(20)   NOT NULL DEFAULT '',
    email            varchar(100),
    birthday         varchar(20)   NOT NULL DEFAULT '',
    idcard           varchar(20),
    nation           varchar(50),
    native_place     varchar(100),
    political        smallint,
    marital_status   smallint,
    work_date        varchar(20),
    resident_type    smallint      NOT NULL DEFAULT 1,
    resident_place   varchar(200),
    home_address     varchar(255),
    current_address  varchar(255),
    contact          varchar(50),
    contact_mobile   varchar(20),
    personal_desc    text,
    thumb            varchar(255),
    -- 教育信息
    graduate_school  varchar(255),
    speciality       varchar(100),
    speciality_cate  varchar(100),
    education        varchar(50),
    -- 入职信息
    entry_did        integer       NOT NULL DEFAULT 0,
    pid              integer,
    position_id      integer       NOT NULL DEFAULT 0,
    entry_time       bigint        NOT NULL DEFAULT 0,
    position_rank    integer       NOT NULL DEFAULT 0,
    staffing         integer       NOT NULL DEFAULT 0,
    -- 创建信息
    resume_id        integer       NOT NULL DEFAULT 0,
    admin_id         integer       NOT NULL DEFAULT 0,
    did              integer       NOT NULL DEFAULT 0,
    -- 审核信息
    check_status     smallint      NOT NULL DEFAULT 0,
    check_flow_id    integer       NOT NULL DEFAULT 0,
    check_step_sort  integer       NOT NULL DEFAULT 0,
    check_uids       varchar(500)  NOT NULL DEFAULT '',
    check_last_uid   varchar(500)  NOT NULL DEFAULT '',
    check_history_uids varchar(500) NOT NULL DEFAULT '',
    check_copy_uids  varchar(500)  NOT NULL DEFAULT '',
    check_time       bigint        NOT NULL DEFAULT 0,
    -- 时间戳
    create_time      bigint        NOT NULL DEFAULT 0,
    update_time      bigint        NOT NULL DEFAULT 0,
    delete_time      bigint        NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);



COMMENT ON TABLE oa_entry_apply IS '入职申请表';
COMMENT ON COLUMN oa_entry_apply.id IS 'ID';
COMMENT ON COLUMN oa_entry_apply.name IS '员工姓名';
COMMENT ON COLUMN oa_entry_apply.sex IS '性别:1男,2女';
COMMENT ON COLUMN oa_entry_apply.mobile IS '手机号码';
COMMENT ON COLUMN oa_entry_apply.email IS '电子邮箱';
COMMENT ON COLUMN oa_entry_apply.birthday IS '出生日期';
COMMENT ON COLUMN oa_entry_apply.idcard IS '身份证号码';
COMMENT ON COLUMN oa_entry_apply.nation IS '民族';
COMMENT ON COLUMN oa_entry_apply.native_place IS '籍贯';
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
COMMENT ON COLUMN oa_entry_apply.graduate_school IS '毕业院校';
COMMENT ON COLUMN oa_entry_apply.speciality IS '专业';
COMMENT ON COLUMN oa_entry_apply.speciality_cate IS '专业目录';
COMMENT ON COLUMN oa_entry_apply.education IS '最高学历';
COMMENT ON COLUMN oa_entry_apply.entry_did IS '入职部门ID';
COMMENT ON COLUMN oa_entry_apply.pid IS '上级主管ID';
COMMENT ON COLUMN oa_entry_apply.position_id IS '岗位/职称ID';
COMMENT ON COLUMN oa_entry_apply.entry_time IS '入职时间';
COMMENT ON COLUMN oa_entry_apply.position_rank IS '职级ID';
COMMENT ON COLUMN oa_entry_apply.staffing IS '编制ID';
COMMENT ON COLUMN oa_entry_apply.admin_id IS '创建人';
COMMENT ON COLUMN oa_entry_apply.resume_id IS '来源简历ID:0手工创建,非0面试通过自动生成';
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
