#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
根据规则重置 PostgreSQL 表序列
规则: 序列名 = {表名}_{主键名}_seq
"""

import sys
import psycopg2
from psycopg2 import sql

# ============ 配置区 ============
# DB_CONFIG = {
#     "host": "211.149.169.81",
#     "port": 15432,
#     "dbname": "oa20_dev",
#     "user": "oa20_dev",
#     "password": "coqwfji32nvg82",
# }

DB_CONFIG = {
    "host": "211.149.169.81",
    "port": 5432,
    "dbname": "oa20",
    "user": "oa20",
    "password": "Jc6nD7e7hBsC3MyY",
}

# DB_CONFIG = {
#     "host": "127.0.0.1",
#     "port": 5432,
#     # "dbname": "oa20_dev",
#     'dbname': 'oa20_dev_2711',
#     "user": "postgres",
#     "password": "root",
# }

TABLES = [
    "ai_chat_config", "ai_models", "ai_sessions",
    "gen_table", "gen_table_column", "oa_admin", "oa_admin_group", "oa_admin_log", "oa_admin_log_count",
    "oa_admin_module", "oa_admin_profiles", "oa_admin_rule", "oa_approve", "oa_area", "oa_article",
    "oa_attendance", "oa_attendance_punch", "oa_attendance_rule", "oa_basic_adm", "oa_basic_customer",
    "oa_basic_user", "oa_bid_document", "oa_bid_personnel_mapping", "oa_blacklist", "oa_car", "oa_car_fee",
    "oa_car_mileage", "oa_car_repair", "oa_care", "oa_care_cate", "oa_comment", "oa_comment_read",
    "oa_config", "oa_config_back", "oa_contract", "oa_contract_attachment", "oa_contract_cate",
    "oa_cost_cate", "oa_customer", "oa_customer_chance", "oa_customer_contact", "oa_customer_file",
    "oa_customer_grade", "oa_customer_source", "oa_customer_trace", "oa_data_auth", "oa_department",
    "oa_department_admin", "oa_department_change", "oa_disk", "oa_disk_group", "oa_edit_log",
    "oa_enterprise", "oa_expense", "oa_expense_cate", "oa_expense_interfix", "oa_file", "oa_file_group",
    "oa_flow", "oa_flow_cate", "oa_flow_module", "oa_flow_record", "oa_flow_step", "oa_hr_cost",
    "oa_industry", "oa_invoice", "oa_invoice_income", "oa_labor_contract", "oa_leaves", "oa_links",
    "oa_loan", "oa_meeting_order", "oa_meeting_records", "oa_meeting_room", "oa_message", "oa_mobile_bar",
    "oa_mobile_menu", "oa_mobile_types", "oa_msg", "oa_news", "oa_note", "oa_note_cate", "oa_official_docs",
    "oa_outs", "oa_overtimes", "oa_personal_quit", "oa_plan", "oa_position", "oa_position_group",
    "oa_product", "oa_product_cate", "oa_project", "oa_project_cate", "oa_project_document",
    "oa_project_file", "oa_project_monthly", "oa_project_step", "oa_project_step_record",
    "oa_project_task", "oa_project_tender", "oa_project_tender_attachment", "oa_project_user",
    "oa_property", "oa_property_brand", "oa_property_cate", "oa_property_repair", "oa_property_unit",
    "oa_purchase", "oa_purchased", "oa_purchased_cate", "oa_resume", "oa_resume_project", "oa_resume_work",
    "oa_rewards", "oa_rewards_cate", "oa_schedule", "oa_seal", "oa_seal_cate", "oa_service_customer_settlement",
    "oa_services", "oa_social_security", "oa_social_security_user", "oa_step", "oa_supplier",
    "oa_supplier_contact", "oa_talent", "oa_template", "oa_tender_document", "oa_tender_requirement",
    "oa_third_message", "oa_ticket", "oa_ticket_payment", "oa_timing_task", "oa_trips", "oa_website_account",
    "oa_work", "oa_work_cate", "oa_work_record", "resume_attachment", "resume_email_template", "resume_info",
    "resume_recommend", "sys_account", "sys_config", "sys_dept", "sys_dict_data", "sys_dict_type",
    "sys_job", "sys_job_log", "sys_logininfor", "sys_menu", "sys_notice", "sys_oper_log", "sys_post",
    "sys_post_role", "sys_role", "sys_role_dept", "sys_role_menu", "sys_role_tenant_seed_map",
    "sys_role_tenant_user_backup", "sys_tenant", "sys_tenant_member", "sys_user", "sys_user_post",
    "sys_user_role", "sys_user_tenant"
]

DRY_RUN = False  # True 仅打印 SQL，不执行
VERIFY_NEXTVAL = True  # 是否校验 nextval（注意：会消耗序列值）
# ================================


def get_primary_key(cur, schema, table):
    """自动查询单列主键的列名"""
    cur.execute("""
                SELECT a.attname
                FROM pg_index i
                         JOIN pg_class c ON c.oid = i.indrelid
                         JOIN pg_namespace n ON n.oid = c.relnamespace
                         JOIN pg_attribute a ON a.attrelid = c.oid AND a.attnum = i.indkey[0]
                WHERE i.indisprimary
                  AND n.nspname = %s
                  AND c.relname = %s
                  AND i.indnatts = 1
                """, (schema, table))
    row = cur.fetchone()
    return row[0] if row else None


def process_table(cur, schema, table):
    full_table = f'"{schema}"."{table}"'
    print(f"\n=== 处理表: {schema}.{table} ===")

    # 1. 获取主键列
    pk_col = get_primary_key(cur, schema, table)
    if not pk_col:
        print(f"  [SKIP] 未找到单列主键（多主键或无主键），需手工处理")
        return True

    # 2. 根据规则拼接序列名
    guess_seq_name = f"{table}_{pk_col}_seq"
    seq_name_str = f"{schema}.{guess_seq_name}"
    print(f"  推断主键: {pk_col} -> 预期序列名: {guess_seq_name}")

    # 3. 验证序列是否存在
    cur.execute("""
                SELECT 1
                FROM pg_class c
                         JOIN pg_namespace n ON n.oid = c.relnamespace
                WHERE c.relkind = 'S'
                  AND n.nspname = %s
                  AND c.relname = %s
                """, (schema, guess_seq_name))
    if not cur.fetchone():
        print(f"  [ERROR] 序列 {guess_seq_name} 不存在，请检查命名规则是否符合标准")
        return False

    # 4. 检查归属关系
    cur.execute("SELECT pg_get_serial_sequence(%s, %s);", (full_table, pk_col))
    owner_seq = cur.fetchone()[0]

    if owner_seq:
        print(f"  [OK] 序列归属正常，直接重置")
    else:
        print(f"  [WARN] 序列归属丢失，执行 ALTER SEQUENCE 补归属...")
        alter_sql = sql.SQL("ALTER SEQUENCE {} OWNED BY {}.{};").format(
            sql.Identifier(schema, guess_seq_name),
            sql.SQL(full_table),
            sql.Identifier(pk_col),
        )
        print(f"    执行: {alter_sql.as_string(cur)}")
        if not DRY_RUN:
            cur.execute(alter_sql)

    # 5. 重置序列
    reset_sql = sql.SQL(
        "SELECT setval(%s, COALESCE((SELECT MAX({pk}) FROM {tbl}), 0) + 1, false);"
    ).format(pk=sql.Identifier(pk_col), tbl=sql.SQL(full_table))
    print(f"  执行重置: {reset_sql.as_string(cur)}")

    if not DRY_RUN:
        cur.execute(reset_sql, (seq_name_str,))
        new_val = cur.fetchone()[0]
        print(f"  setval 结果: {new_val}")

    # 6. 校验
    if VERIFY_NEXTVAL and not DRY_RUN:
        cur.execute("SELECT nextval(%s);", (seq_name_str,))
        nv = cur.fetchone()[0]
        cur.execute(sql.SQL("SELECT COALESCE(MAX({pk}),0) FROM {tbl};").format(
            pk=sql.Identifier(pk_col), tbl=sql.SQL(full_table)))
        max_id = cur.fetchone()[0]
        status = "OK" if nv > max_id else "FAIL"
        print(f"  校验: nextval={nv}, MAX({pk_col})={max_id} -> [{status}]")
        if nv <= max_id:
            return False

    return True


def main():
    conn = None
    failed_tables = [] # 记录失败的表及原因

    try:
        conn = psycopg2.connect(**DB_CONFIG)
        conn.autocommit = False
        cur = conn.cursor()

        for tname in TABLES:
            schema, table = ("public", tname) if "." not in tname else tname.split(".", 1)

            try:
                if not process_table(cur, schema, table):
                    failed_tables.append((tname, "序列不存在 或 nextval 校验失败"))
            except Exception as e:
                # 发生异常时，回滚当前事务以清除错误状态，防止后续表全部报错
                conn.rollback()
                failed_tables.append((tname, f"SQL 异常: {str(e).strip()}"))

        if DRY_RUN:
            conn.rollback()
            print("\n[DRY_RUN] 演示完毕，已回滚，未修改数据库")
        elif not failed_tables:
            conn.commit()
            print("\n[SUCCESS] 所有表处理成功，已提交！")
        else:
            conn.rollback()
            print(f"\n[FAILED] 共 {len(failed_tables)} 张表处理失败，已整体回滚。详细列表如下：")
            for idx, (tb, reason) in enumerate(failed_tables, 1):
                print(f"  {idx}. {tb} -> {reason}")

    except Exception as e:
        print(f"[FATAL] 数据库连接或执行异常: {e}")
        if conn:
            conn.rollback()
        sys.exit(1)
    finally:
        if conn:
            conn.close()


if __name__ == "__main__":
    main()