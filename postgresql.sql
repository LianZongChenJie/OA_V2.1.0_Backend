/*
 Navicat Premium Dump SQL

 Source Server         : oa_20
 Source Server Type    : PostgreSQL
 Source Server Version : 160016 (160016)
 Source Host           : 127.0.0.1:5432
 Source Catalog        : oa20_20261203
 Source Schema         : public

 Target Server Type    : PostgreSQL
 Target Server Version : 160016 (160016)
 File Encoding         : 65001

 Date: 04/12/2026 09:08:55
*/


-- ----------------------------
-- Sequence structure for ai_chat_config_chat_config_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."ai_chat_config_chat_config_id_seq";
CREATE SEQUENCE "public"."ai_chat_config_chat_config_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for ai_models_model_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."ai_models_model_id_seq";
CREATE SEQUENCE "public"."ai_models_model_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for gen_table_column_column_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."gen_table_column_column_id_seq";
CREATE SEQUENCE "public"."gen_table_column_column_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for gen_table_table_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."gen_table_table_id_seq";
CREATE SEQUENCE "public"."gen_table_table_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_admin_group_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_admin_group_id_seq";
CREATE SEQUENCE "public"."oa_admin_group_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_admin_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_admin_id_seq";
CREATE SEQUENCE "public"."oa_admin_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_admin_log_count_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_admin_log_count_id_seq";
CREATE SEQUENCE "public"."oa_admin_log_count_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_admin_log_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_admin_log_id_seq";
CREATE SEQUENCE "public"."oa_admin_log_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_admin_module_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_admin_module_id_seq";
CREATE SEQUENCE "public"."oa_admin_module_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_admin_profiles_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_admin_profiles_id_seq";
CREATE SEQUENCE "public"."oa_admin_profiles_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_admin_rule_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_admin_rule_id_seq";
CREATE SEQUENCE "public"."oa_admin_rule_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_approve_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_approve_id_seq";
CREATE SEQUENCE "public"."oa_approve_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_area_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_area_id_seq";
CREATE SEQUENCE "public"."oa_area_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_article_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_article_id_seq";
CREATE SEQUENCE "public"."oa_article_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_attendance_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_attendance_id_seq";
CREATE SEQUENCE "public"."oa_attendance_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_attendance_punch_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_attendance_punch_id_seq";
CREATE SEQUENCE "public"."oa_attendance_punch_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_attendance_rule_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_attendance_rule_id_seq";
CREATE SEQUENCE "public"."oa_attendance_rule_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_basic_adm_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_basic_adm_id_seq";
CREATE SEQUENCE "public"."oa_basic_adm_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_basic_customer_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_basic_customer_id_seq";
CREATE SEQUENCE "public"."oa_basic_customer_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_basic_user_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_basic_user_id_seq";
CREATE SEQUENCE "public"."oa_basic_user_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_bid_document_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_bid_document_id_seq";
CREATE SEQUENCE "public"."oa_bid_document_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_bid_personnel_mapping_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_bid_personnel_mapping_id_seq";
CREATE SEQUENCE "public"."oa_bid_personnel_mapping_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_blacklist_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_blacklist_id_seq";
CREATE SEQUENCE "public"."oa_blacklist_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_car_fee_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_car_fee_id_seq";
CREATE SEQUENCE "public"."oa_car_fee_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_car_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_car_id_seq";
CREATE SEQUENCE "public"."oa_car_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_car_mileage_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_car_mileage_id_seq";
CREATE SEQUENCE "public"."oa_car_mileage_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_car_repair_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_car_repair_id_seq";
CREATE SEQUENCE "public"."oa_car_repair_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_care_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_care_cate_id_seq";
CREATE SEQUENCE "public"."oa_care_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_care_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_care_id_seq";
CREATE SEQUENCE "public"."oa_care_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_comment_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_comment_id_seq";
CREATE SEQUENCE "public"."oa_comment_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_comment_read_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_comment_read_id_seq";
CREATE SEQUENCE "public"."oa_comment_read_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_config_back_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_config_back_id_seq";
CREATE SEQUENCE "public"."oa_config_back_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_config_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_config_id_seq";
CREATE SEQUENCE "public"."oa_config_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_contract_attachment_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_contract_attachment_id_seq";
CREATE SEQUENCE "public"."oa_contract_attachment_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_contract_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_contract_cate_id_seq";
CREATE SEQUENCE "public"."oa_contract_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_contract_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_contract_id_seq";
CREATE SEQUENCE "public"."oa_contract_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_cost_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_cost_cate_id_seq";
CREATE SEQUENCE "public"."oa_cost_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_customer_chance_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_customer_chance_id_seq";
CREATE SEQUENCE "public"."oa_customer_chance_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_customer_contact_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_customer_contact_id_seq";
CREATE SEQUENCE "public"."oa_customer_contact_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_customer_file_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_customer_file_id_seq";
CREATE SEQUENCE "public"."oa_customer_file_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_customer_grade_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_customer_grade_id_seq";
CREATE SEQUENCE "public"."oa_customer_grade_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_customer_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_customer_id_seq";
CREATE SEQUENCE "public"."oa_customer_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_customer_source_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_customer_source_id_seq";
CREATE SEQUENCE "public"."oa_customer_source_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_customer_trace_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_customer_trace_id_seq";
CREATE SEQUENCE "public"."oa_customer_trace_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_data_auth_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_data_auth_id_seq";
CREATE SEQUENCE "public"."oa_data_auth_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_department_admin_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_department_admin_id_seq";
CREATE SEQUENCE "public"."oa_department_admin_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_department_change_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_department_change_id_seq";
CREATE SEQUENCE "public"."oa_department_change_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_department_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_department_id_seq";
CREATE SEQUENCE "public"."oa_department_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_disk_group_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_disk_group_id_seq";
CREATE SEQUENCE "public"."oa_disk_group_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_disk_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_disk_id_seq";
CREATE SEQUENCE "public"."oa_disk_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_edit_log_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_edit_log_id_seq";
CREATE SEQUENCE "public"."oa_edit_log_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_enterprise_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_enterprise_id_seq";
CREATE SEQUENCE "public"."oa_enterprise_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_expense_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_expense_cate_id_seq";
CREATE SEQUENCE "public"."oa_expense_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_expense_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_expense_id_seq";
CREATE SEQUENCE "public"."oa_expense_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_expense_interfix_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_expense_interfix_id_seq";
CREATE SEQUENCE "public"."oa_expense_interfix_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_file_group_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_file_group_id_seq";
CREATE SEQUENCE "public"."oa_file_group_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_file_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_file_id_seq";
CREATE SEQUENCE "public"."oa_file_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_flow_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_flow_cate_id_seq";
CREATE SEQUENCE "public"."oa_flow_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_flow_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_flow_id_seq";
CREATE SEQUENCE "public"."oa_flow_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_flow_module_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_flow_module_id_seq";
CREATE SEQUENCE "public"."oa_flow_module_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_flow_record_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_flow_record_id_seq";
CREATE SEQUENCE "public"."oa_flow_record_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_flow_step_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_flow_step_id_seq";
CREATE SEQUENCE "public"."oa_flow_step_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_hr_cost_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_hr_cost_id_seq";
CREATE SEQUENCE "public"."oa_hr_cost_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_industry_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_industry_id_seq";
CREATE SEQUENCE "public"."oa_industry_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_invoice_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_invoice_id_seq";
CREATE SEQUENCE "public"."oa_invoice_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_invoice_income_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_invoice_income_id_seq";
CREATE SEQUENCE "public"."oa_invoice_income_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_labor_contract_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_labor_contract_id_seq";
CREATE SEQUENCE "public"."oa_labor_contract_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_leaves_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_leaves_id_seq";
CREATE SEQUENCE "public"."oa_leaves_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_links_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_links_id_seq";
CREATE SEQUENCE "public"."oa_links_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_loan_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_loan_id_seq";
CREATE SEQUENCE "public"."oa_loan_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_meeting_order_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_meeting_order_id_seq";
CREATE SEQUENCE "public"."oa_meeting_order_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_meeting_records_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_meeting_records_id_seq";
CREATE SEQUENCE "public"."oa_meeting_records_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_meeting_room_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_meeting_room_id_seq";
CREATE SEQUENCE "public"."oa_meeting_room_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_message_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_message_id_seq";
CREATE SEQUENCE "public"."oa_message_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_mobile_bar_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_mobile_bar_id_seq";
CREATE SEQUENCE "public"."oa_mobile_bar_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_mobile_menu_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_mobile_menu_id_seq";
CREATE SEQUENCE "public"."oa_mobile_menu_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_mobile_types_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_mobile_types_id_seq";
CREATE SEQUENCE "public"."oa_mobile_types_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_msg_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_msg_id_seq";
CREATE SEQUENCE "public"."oa_msg_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_news_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_news_id_seq";
CREATE SEQUENCE "public"."oa_news_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_note_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_note_cate_id_seq";
CREATE SEQUENCE "public"."oa_note_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_note_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_note_id_seq";
CREATE SEQUENCE "public"."oa_note_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_official_docs_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_official_docs_id_seq";
CREATE SEQUENCE "public"."oa_official_docs_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_outs_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_outs_id_seq";
CREATE SEQUENCE "public"."oa_outs_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_overtimes_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_overtimes_id_seq";
CREATE SEQUENCE "public"."oa_overtimes_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_personal_quit_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_personal_quit_id_seq";
CREATE SEQUENCE "public"."oa_personal_quit_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_plan_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_plan_id_seq";
CREATE SEQUENCE "public"."oa_plan_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_position_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_position_id_seq";
CREATE SEQUENCE "public"."oa_position_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_product_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_product_cate_id_seq";
CREATE SEQUENCE "public"."oa_product_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_product_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_product_id_seq";
CREATE SEQUENCE "public"."oa_product_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_cate_id_seq";
CREATE SEQUENCE "public"."oa_project_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_document_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_document_id_seq";
CREATE SEQUENCE "public"."oa_project_document_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_file_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_file_id_seq";
CREATE SEQUENCE "public"."oa_project_file_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_id_seq";
CREATE SEQUENCE "public"."oa_project_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_monthly_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_monthly_id_seq";
CREATE SEQUENCE "public"."oa_project_monthly_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_step_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_step_id_seq";
CREATE SEQUENCE "public"."oa_project_step_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_step_record_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_step_record_id_seq";
CREATE SEQUENCE "public"."oa_project_step_record_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_task_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_task_id_seq";
CREATE SEQUENCE "public"."oa_project_task_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_tender_attachment_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_tender_attachment_id_seq";
CREATE SEQUENCE "public"."oa_project_tender_attachment_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_tender_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_tender_id_seq";
CREATE SEQUENCE "public"."oa_project_tender_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_project_user_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_project_user_id_seq";
CREATE SEQUENCE "public"."oa_project_user_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_property_brand_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_property_brand_id_seq";
CREATE SEQUENCE "public"."oa_property_brand_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_property_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_property_cate_id_seq";
CREATE SEQUENCE "public"."oa_property_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_property_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_property_id_seq";
CREATE SEQUENCE "public"."oa_property_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_property_repair_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_property_repair_id_seq";
CREATE SEQUENCE "public"."oa_property_repair_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_property_unit_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_property_unit_id_seq";
CREATE SEQUENCE "public"."oa_property_unit_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_purchase_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_purchase_id_seq";
CREATE SEQUENCE "public"."oa_purchase_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_purchased_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_purchased_cate_id_seq";
CREATE SEQUENCE "public"."oa_purchased_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_purchased_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_purchased_id_seq";
CREATE SEQUENCE "public"."oa_purchased_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_resume_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_resume_id_seq";
CREATE SEQUENCE "public"."oa_resume_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_resume_project_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_resume_project_id_seq";
CREATE SEQUENCE "public"."oa_resume_project_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_resume_work_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_resume_work_id_seq";
CREATE SEQUENCE "public"."oa_resume_work_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_rewards_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_rewards_cate_id_seq";
CREATE SEQUENCE "public"."oa_rewards_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_rewards_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_rewards_id_seq";
CREATE SEQUENCE "public"."oa_rewards_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_schedule_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_schedule_id_seq";
CREATE SEQUENCE "public"."oa_schedule_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_seal_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_seal_cate_id_seq";
CREATE SEQUENCE "public"."oa_seal_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_seal_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_seal_id_seq";
CREATE SEQUENCE "public"."oa_seal_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_service_customer_settlement_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_service_customer_settlement_id_seq";
CREATE SEQUENCE "public"."oa_service_customer_settlement_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_services_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_services_id_seq";
CREATE SEQUENCE "public"."oa_services_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_social_security_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_social_security_id_seq";
CREATE SEQUENCE "public"."oa_social_security_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_social_security_user_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_social_security_user_id_seq";
CREATE SEQUENCE "public"."oa_social_security_user_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_step_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_step_id_seq";
CREATE SEQUENCE "public"."oa_step_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_supplier_contact_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_supplier_contact_id_seq";
CREATE SEQUENCE "public"."oa_supplier_contact_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_supplier_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_supplier_id_seq";
CREATE SEQUENCE "public"."oa_supplier_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_talent_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_talent_id_seq";
CREATE SEQUENCE "public"."oa_talent_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_template_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_template_id_seq";
CREATE SEQUENCE "public"."oa_template_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_tender_document_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_tender_document_id_seq";
CREATE SEQUENCE "public"."oa_tender_document_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_tender_requirement_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_tender_requirement_id_seq";
CREATE SEQUENCE "public"."oa_tender_requirement_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_third_message_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_third_message_id_seq";
CREATE SEQUENCE "public"."oa_third_message_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_ticket_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_ticket_id_seq";
CREATE SEQUENCE "public"."oa_ticket_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_ticket_payment_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_ticket_payment_id_seq";
CREATE SEQUENCE "public"."oa_ticket_payment_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_timing_task_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_timing_task_id_seq";
CREATE SEQUENCE "public"."oa_timing_task_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_trips_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_trips_id_seq";
CREATE SEQUENCE "public"."oa_trips_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_website_account_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_website_account_id_seq";
CREATE SEQUENCE "public"."oa_website_account_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_work_cate_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_work_cate_id_seq";
CREATE SEQUENCE "public"."oa_work_cate_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_work_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_work_id_seq";
CREATE SEQUENCE "public"."oa_work_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for oa_work_record_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."oa_work_record_id_seq";
CREATE SEQUENCE "public"."oa_work_record_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for resume_attachment_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."resume_attachment_id_seq";
CREATE SEQUENCE "public"."resume_attachment_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for resume_email_template_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."resume_email_template_id_seq";
CREATE SEQUENCE "public"."resume_email_template_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for resume_info_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."resume_info_id_seq";
CREATE SEQUENCE "public"."resume_info_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for resume_recommend_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."resume_recommend_id_seq";
CREATE SEQUENCE "public"."resume_recommend_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_account_account_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_account_account_id_seq";
CREATE SEQUENCE "public"."sys_account_account_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_config_config_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_config_config_id_seq";
CREATE SEQUENCE "public"."sys_config_config_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_dept_dept_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_dept_dept_id_seq";
CREATE SEQUENCE "public"."sys_dept_dept_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_dict_data_dict_code_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_dict_data_dict_code_seq";
CREATE SEQUENCE "public"."sys_dict_data_dict_code_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_dict_type_dict_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_dict_type_dict_id_seq";
CREATE SEQUENCE "public"."sys_dict_type_dict_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_job_job_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_job_job_id_seq";
CREATE SEQUENCE "public"."sys_job_job_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_job_log_job_log_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_job_log_job_log_id_seq";
CREATE SEQUENCE "public"."sys_job_log_job_log_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_logininfor_info_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_logininfor_info_id_seq";
CREATE SEQUENCE "public"."sys_logininfor_info_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_menu_menu_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_menu_menu_id_seq";
CREATE SEQUENCE "public"."sys_menu_menu_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_notice_notice_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_notice_notice_id_seq";
CREATE SEQUENCE "public"."sys_notice_notice_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 2147483647
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_oper_log_oper_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_oper_log_oper_id_seq";
CREATE SEQUENCE "public"."sys_oper_log_oper_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_post_post_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_post_post_id_seq";
CREATE SEQUENCE "public"."sys_post_post_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_role_role_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_role_role_id_seq";
CREATE SEQUENCE "public"."sys_role_role_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_tenant_tenant_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_tenant_tenant_id_seq";
CREATE SEQUENCE "public"."sys_tenant_tenant_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_user_tenant_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_user_tenant_id_seq";
CREATE SEQUENCE "public"."sys_user_tenant_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Sequence structure for sys_user_user_id_seq
-- ----------------------------
DROP SEQUENCE IF EXISTS "public"."sys_user_user_id_seq";
CREATE SEQUENCE "public"."sys_user_user_id_seq" 
INCREMENT 1
MINVALUE  1
MAXVALUE 9223372036854775807
START 1
CACHE 1;

-- ----------------------------
-- Table structure for ai_chat_config
-- ----------------------------
DROP TABLE IF EXISTS "public"."ai_chat_config";
CREATE TABLE "public"."ai_chat_config" (
  "chat_config_id" int8 NOT NULL DEFAULT nextval('ai_chat_config_chat_config_id_seq'::regclass),
  "user_id" int8 NOT NULL,
  "temperature" float4,
  "add_history_to_context" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "num_history_runs" int4,
  "system_prompt" text COLLATE "pg_catalog"."default",
  "metrics_default_visible" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "vision_enabled" char(1) COLLATE "pg_catalog"."default" DEFAULT '1'::bpchar,
  "image_max_size_mb" int4,
  "create_time" timestamp(6),
  "update_time" timestamp(6)
)
;
COMMENT ON COLUMN "public"."ai_chat_config"."chat_config_id" IS '配置主键';
COMMENT ON COLUMN "public"."ai_chat_config"."user_id" IS '用户ID';
COMMENT ON COLUMN "public"."ai_chat_config"."temperature" IS '默认温度';
COMMENT ON COLUMN "public"."ai_chat_config"."add_history_to_context" IS '是否添加历史记录(0是, 1否)';
COMMENT ON COLUMN "public"."ai_chat_config"."num_history_runs" IS '历史记录条数';
COMMENT ON COLUMN "public"."ai_chat_config"."system_prompt" IS '系统提示词';
COMMENT ON COLUMN "public"."ai_chat_config"."metrics_default_visible" IS '默认显示指标(0是, 1否)';
COMMENT ON COLUMN "public"."ai_chat_config"."vision_enabled" IS '是否开启视觉(0是, 1否)';
COMMENT ON COLUMN "public"."ai_chat_config"."image_max_size_mb" IS '图片最大大小(MB)';
COMMENT ON COLUMN "public"."ai_chat_config"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."ai_chat_config"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."ai_chat_config" IS 'AI对话配置表';

-- ----------------------------
-- Table structure for ai_models
-- ----------------------------
DROP TABLE IF EXISTS "public"."ai_models";
CREATE TABLE "public"."ai_models" (
  "model_id" int8 NOT NULL DEFAULT nextval('ai_models_model_id_seq'::regclass),
  "model_code" varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
  "model_name" varchar(100) COLLATE "pg_catalog"."default",
  "provider" varchar(50) COLLATE "pg_catalog"."default" NOT NULL,
  "model_sort" int4 NOT NULL,
  "api_key" varchar(255) COLLATE "pg_catalog"."default",
  "base_url" varchar(255) COLLATE "pg_catalog"."default",
  "model_type" varchar(50) COLLATE "pg_catalog"."default",
  "max_tokens" int4,
  "temperature" float4,
  "support_reasoning" char(1) COLLATE "pg_catalog"."default" DEFAULT 'N'::bpchar,
  "support_images" char(1) COLLATE "pg_catalog"."default" DEFAULT 'N'::bpchar,
  "status" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "user_id" int8,
  "dept_id" int8,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(500) COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "public"."ai_models"."model_id" IS '模型主键';
COMMENT ON COLUMN "public"."ai_models"."model_code" IS '模型编码';
COMMENT ON COLUMN "public"."ai_models"."model_name" IS '模型名称';
COMMENT ON COLUMN "public"."ai_models"."provider" IS '提供商';
COMMENT ON COLUMN "public"."ai_models"."model_sort" IS '显示顺序';
COMMENT ON COLUMN "public"."ai_models"."api_key" IS 'API Key';
COMMENT ON COLUMN "public"."ai_models"."base_url" IS 'Base URL';
COMMENT ON COLUMN "public"."ai_models"."model_type" IS '模型类型';
COMMENT ON COLUMN "public"."ai_models"."max_tokens" IS '最大输出token';
COMMENT ON COLUMN "public"."ai_models"."temperature" IS '默认温度';
COMMENT ON COLUMN "public"."ai_models"."support_reasoning" IS '是否支持推理';
COMMENT ON COLUMN "public"."ai_models"."support_images" IS '是否支持图片';
COMMENT ON COLUMN "public"."ai_models"."status" IS '模型状态';
COMMENT ON COLUMN "public"."ai_models"."user_id" IS '用户ID';
COMMENT ON COLUMN "public"."ai_models"."dept_id" IS '部门ID';
COMMENT ON COLUMN "public"."ai_models"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."ai_models"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."ai_models"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."ai_models"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."ai_models"."remark" IS '备注';
COMMENT ON TABLE "public"."ai_models" IS 'AI模型表';

-- ----------------------------
-- Table structure for ai_schema_versions
-- ----------------------------
DROP TABLE IF EXISTS "public"."ai_schema_versions";
CREATE TABLE "public"."ai_schema_versions" (
  "table_name" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "version" varchar(10) COLLATE "pg_catalog"."default" NOT NULL,
  "created_at" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "updated_at" varchar(128) COLLATE "pg_catalog"."default"
)
;

-- ----------------------------
-- Table structure for ai_sessions
-- ----------------------------
DROP TABLE IF EXISTS "public"."ai_sessions";
CREATE TABLE "public"."ai_sessions" (
  "session_id" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "session_type" varchar(20) COLLATE "pg_catalog"."default" NOT NULL,
  "agent_id" varchar(128) COLLATE "pg_catalog"."default",
  "team_id" varchar(128) COLLATE "pg_catalog"."default",
  "workflow_id" varchar(128) COLLATE "pg_catalog"."default",
  "user_id" varchar(128) COLLATE "pg_catalog"."default",
  "session_data" json,
  "agent_data" json,
  "team_data" json,
  "workflow_data" json,
  "metadata" json,
  "runs" json,
  "summary" json,
  "created_at" int8 NOT NULL,
  "updated_at" int8
)
;

-- ----------------------------
-- Table structure for apscheduler_jobs
-- ----------------------------
DROP TABLE IF EXISTS "public"."apscheduler_jobs";
CREATE TABLE "public"."apscheduler_jobs" (
  "id" varchar(191) COLLATE "pg_catalog"."default" NOT NULL,
  "next_run_time" float8,
  "job_state" bytea NOT NULL
)
;

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS "public"."gen_table";
CREATE TABLE "public"."gen_table" (
  "table_id" int8 NOT NULL DEFAULT nextval('gen_table_table_id_seq'::regclass),
  "table_name" varchar(200) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "table_comment" varchar(500) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "sub_table_name" varchar(64) COLLATE "pg_catalog"."default",
  "sub_table_fk_name" varchar(64) COLLATE "pg_catalog"."default",
  "class_name" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "tpl_category" varchar(200) COLLATE "pg_catalog"."default" DEFAULT 'crud'::character varying,
  "tpl_web_type" varchar(30) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "package_name" varchar(100) COLLATE "pg_catalog"."default",
  "module_name" varchar(30) COLLATE "pg_catalog"."default",
  "business_name" varchar(30) COLLATE "pg_catalog"."default",
  "function_name" varchar(50) COLLATE "pg_catalog"."default",
  "function_author" varchar(50) COLLATE "pg_catalog"."default",
  "gen_type" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "gen_path" varchar(200) COLLATE "pg_catalog"."default" DEFAULT '/'::character varying,
  "options" varchar(1000) COLLATE "pg_catalog"."default",
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(500) COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "public"."gen_table"."table_id" IS '编号';
COMMENT ON COLUMN "public"."gen_table"."table_name" IS '表名称';
COMMENT ON COLUMN "public"."gen_table"."table_comment" IS '表描述';
COMMENT ON COLUMN "public"."gen_table"."sub_table_name" IS '关联子表的表名';
COMMENT ON COLUMN "public"."gen_table"."sub_table_fk_name" IS '子表关联的外键名';
COMMENT ON COLUMN "public"."gen_table"."class_name" IS '实体类名称';
COMMENT ON COLUMN "public"."gen_table"."tpl_category" IS '使用的模板（crud单表操作 tree树表操作）';
COMMENT ON COLUMN "public"."gen_table"."tpl_web_type" IS '前端模板类型（element-ui模版 element-plus模版）';
COMMENT ON COLUMN "public"."gen_table"."package_name" IS '生成包路径';
COMMENT ON COLUMN "public"."gen_table"."module_name" IS '生成模块名';
COMMENT ON COLUMN "public"."gen_table"."business_name" IS '生成业务名';
COMMENT ON COLUMN "public"."gen_table"."function_name" IS '生成功能名';
COMMENT ON COLUMN "public"."gen_table"."function_author" IS '生成功能作者';
COMMENT ON COLUMN "public"."gen_table"."gen_type" IS '生成代码方式（0zip压缩包 1自定义路径）';
COMMENT ON COLUMN "public"."gen_table"."gen_path" IS '生成路径（不填默认项目路径）';
COMMENT ON COLUMN "public"."gen_table"."options" IS '其它生成选项';
COMMENT ON COLUMN "public"."gen_table"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."gen_table"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."gen_table"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."gen_table"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."gen_table"."remark" IS '备注';
COMMENT ON TABLE "public"."gen_table" IS '代码生成业务表';

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS "public"."gen_table_column";
CREATE TABLE "public"."gen_table_column" (
  "column_id" int8 NOT NULL DEFAULT nextval('gen_table_column_column_id_seq'::regclass),
  "table_id" int8,
  "column_name" varchar(200) COLLATE "pg_catalog"."default",
  "column_comment" varchar(500) COLLATE "pg_catalog"."default",
  "column_type" varchar(100) COLLATE "pg_catalog"."default",
  "python_type" varchar(500) COLLATE "pg_catalog"."default",
  "python_field" varchar(200) COLLATE "pg_catalog"."default",
  "is_pk" char(1) COLLATE "pg_catalog"."default",
  "is_increment" char(1) COLLATE "pg_catalog"."default",
  "is_required" char(1) COLLATE "pg_catalog"."default",
  "is_unique" char(1) COLLATE "pg_catalog"."default",
  "is_insert" char(1) COLLATE "pg_catalog"."default",
  "is_edit" char(1) COLLATE "pg_catalog"."default",
  "is_list" char(1) COLLATE "pg_catalog"."default",
  "is_query" char(1) COLLATE "pg_catalog"."default",
  "query_type" varchar(200) COLLATE "pg_catalog"."default" DEFAULT 'EQ'::character varying,
  "html_type" varchar(200) COLLATE "pg_catalog"."default",
  "dict_type" varchar(200) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "sort" int4,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6)
)
;
COMMENT ON COLUMN "public"."gen_table_column"."column_id" IS '编号';
COMMENT ON COLUMN "public"."gen_table_column"."table_id" IS '归属表编号';
COMMENT ON COLUMN "public"."gen_table_column"."column_name" IS '列名称';
COMMENT ON COLUMN "public"."gen_table_column"."column_comment" IS '列描述';
COMMENT ON COLUMN "public"."gen_table_column"."column_type" IS '列类型';
COMMENT ON COLUMN "public"."gen_table_column"."python_type" IS 'PYTHON类型';
COMMENT ON COLUMN "public"."gen_table_column"."python_field" IS 'PYTHON字段名';
COMMENT ON COLUMN "public"."gen_table_column"."is_pk" IS '是否主键（1是）';
COMMENT ON COLUMN "public"."gen_table_column"."is_increment" IS '是否自增（1是）';
COMMENT ON COLUMN "public"."gen_table_column"."is_required" IS '是否必填（1是）';
COMMENT ON COLUMN "public"."gen_table_column"."is_unique" IS '是否唯一（1是）';
COMMENT ON COLUMN "public"."gen_table_column"."is_insert" IS '是否为插入字段（1是）';
COMMENT ON COLUMN "public"."gen_table_column"."is_edit" IS '是否编辑字段（1是）';
COMMENT ON COLUMN "public"."gen_table_column"."is_list" IS '是否列表字段（1是）';
COMMENT ON COLUMN "public"."gen_table_column"."is_query" IS '是否查询字段（1是）';
COMMENT ON COLUMN "public"."gen_table_column"."query_type" IS '查询方式（等于、不等于、大于、小于、范围）';
COMMENT ON COLUMN "public"."gen_table_column"."html_type" IS '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）';
COMMENT ON COLUMN "public"."gen_table_column"."dict_type" IS '字典类型';
COMMENT ON COLUMN "public"."gen_table_column"."sort" IS '排序';
COMMENT ON COLUMN "public"."gen_table_column"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."gen_table_column"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."gen_table_column"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."gen_table_column"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."gen_table_column" IS '代码生成业务表字段';

-- ----------------------------
-- Table structure for oa_admin
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_admin";
CREATE TABLE "public"."oa_admin" (
  "id" int8 NOT NULL DEFAULT nextval('oa_admin_id_seq'::regclass),
  "userid" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "username" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pwd" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "salt" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "reg_pwd" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "email" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "mobile" int8 NOT NULL DEFAULT '0'::bigint,
  "sex" int4 NOT NULL DEFAULT 0,
  "nickname" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "thumb" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "theme" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT 'white'::character varying,
  "did" int4 NOT NULL DEFAULT 0,
  "pid" int4 NOT NULL DEFAULT 0,
  "position_id" int4 NOT NULL DEFAULT 0,
  "position_name" int4 NOT NULL DEFAULT 0,
  "position_rank" int4 NOT NULL DEFAULT 0,
  "type" int4 NOT NULL DEFAULT 0,
  "is_staff" int4 NOT NULL DEFAULT 1,
  "job_number" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "birthday" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "age" int4 NOT NULL DEFAULT 0,
  "work_date" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "work_location" int4 NOT NULL DEFAULT 0,
  "native_place" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "nation" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "home_address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "current_address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "contact" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "contact_mobile" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "resident_type" int4 NOT NULL DEFAULT 0,
  "resident_place" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "graduate_school" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "graduate_day" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "political" int4 NOT NULL DEFAULT 1,
  "marital_status" int4 NOT NULL DEFAULT 1,
  "idcard" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "education" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "speciality" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "social_account" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "medical_account" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "provident_account" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "bank_account" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "bank_info" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "desc" text COLLATE "pg_catalog"."default",
  "is_hide" int4 NOT NULL DEFAULT 0,
  "entry_time" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "last_login_time" int8 NOT NULL DEFAULT '0'::bigint,
  "login_num" int4 NOT NULL DEFAULT 0,
  "last_login_ip" varchar(64) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "is_lock" int4 NOT NULL DEFAULT 0,
  "auth_did" int4 NOT NULL DEFAULT 0,
  "auth_dids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "son_dids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int4 NOT NULL DEFAULT 1
)
;
COMMENT ON COLUMN "public"."oa_admin"."userid" IS '企业微信userid';
COMMENT ON COLUMN "public"."oa_admin"."username" IS '登录用户名';
COMMENT ON COLUMN "public"."oa_admin"."pwd" IS '登录密码';
COMMENT ON COLUMN "public"."oa_admin"."salt" IS '密码盐';
COMMENT ON COLUMN "public"."oa_admin"."reg_pwd" IS '初始密码';
COMMENT ON COLUMN "public"."oa_admin"."name" IS '员工姓名';
COMMENT ON COLUMN "public"."oa_admin"."email" IS '电子邮箱';
COMMENT ON COLUMN "public"."oa_admin"."mobile" IS '手机号码';
COMMENT ON COLUMN "public"."oa_admin"."sex" IS '性别:1男,2女';
COMMENT ON COLUMN "public"."oa_admin"."nickname" IS '别名';
COMMENT ON COLUMN "public"."oa_admin"."thumb" IS '头像';
COMMENT ON COLUMN "public"."oa_admin"."theme" IS '系统主题';
COMMENT ON COLUMN "public"."oa_admin"."did" IS '主部门id';
COMMENT ON COLUMN "public"."oa_admin"."pid" IS '上级主管id';
COMMENT ON COLUMN "public"."oa_admin"."position_id" IS '职位id';
COMMENT ON COLUMN "public"."oa_admin"."position_name" IS '职务';
COMMENT ON COLUMN "public"."oa_admin"."position_rank" IS '职级';
COMMENT ON COLUMN "public"."oa_admin"."type" IS '员工类型:0未设置,1正式,2试用,3实习';
COMMENT ON COLUMN "public"."oa_admin"."is_staff" IS '身份类型:1企业员工,2劳务派遣,3兼职员工';
COMMENT ON COLUMN "public"."oa_admin"."job_number" IS '工号';
COMMENT ON COLUMN "public"."oa_admin"."birthday" IS '生日';
COMMENT ON COLUMN "public"."oa_admin"."age" IS '年龄';
COMMENT ON COLUMN "public"."oa_admin"."work_date" IS '开始工作时间';
COMMENT ON COLUMN "public"."oa_admin"."work_location" IS '工作地点';
COMMENT ON COLUMN "public"."oa_admin"."native_place" IS '籍贯';
COMMENT ON COLUMN "public"."oa_admin"."nation" IS '民族';
COMMENT ON COLUMN "public"."oa_admin"."home_address" IS '家庭地址';
COMMENT ON COLUMN "public"."oa_admin"."current_address" IS '现居地址';
COMMENT ON COLUMN "public"."oa_admin"."contact" IS '紧急联系人';
COMMENT ON COLUMN "public"."oa_admin"."contact_mobile" IS '紧急联系人电话';
COMMENT ON COLUMN "public"."oa_admin"."resident_type" IS '户口性质:1农村户口,2城镇户口';
COMMENT ON COLUMN "public"."oa_admin"."resident_place" IS '户口所在地';
COMMENT ON COLUMN "public"."oa_admin"."graduate_school" IS '毕业学校';
COMMENT ON COLUMN "public"."oa_admin"."graduate_day" IS '毕业日期';
COMMENT ON COLUMN "public"."oa_admin"."political" IS '政治面貌:1中共党员,2团员';
COMMENT ON COLUMN "public"."oa_admin"."marital_status" IS '婚姻状况:1未婚,2已婚,3离异';
COMMENT ON COLUMN "public"."oa_admin"."idcard" IS '身份证';
COMMENT ON COLUMN "public"."oa_admin"."education" IS '学位';
COMMENT ON COLUMN "public"."oa_admin"."speciality" IS '专业';
COMMENT ON COLUMN "public"."oa_admin"."social_account" IS '社保账号';
COMMENT ON COLUMN "public"."oa_admin"."medical_account" IS '医保账号';
COMMENT ON COLUMN "public"."oa_admin"."provident_account" IS '公积金账号';
COMMENT ON COLUMN "public"."oa_admin"."bank_account" IS '银行卡号';
COMMENT ON COLUMN "public"."oa_admin"."bank_info" IS '开户行';
COMMENT ON COLUMN "public"."oa_admin"."file_ids" IS '档案附件';
COMMENT ON COLUMN "public"."oa_admin"."desc" IS '员工个人简介';
COMMENT ON COLUMN "public"."oa_admin"."is_hide" IS '是否隐藏联系方式:0否,1是';
COMMENT ON COLUMN "public"."oa_admin"."entry_time" IS '员工入职日期';
COMMENT ON COLUMN "public"."oa_admin"."create_time" IS '注册时间';
COMMENT ON COLUMN "public"."oa_admin"."update_time" IS '更新信息时间';
COMMENT ON COLUMN "public"."oa_admin"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_admin"."last_login_time" IS '最后登录时间';
COMMENT ON COLUMN "public"."oa_admin"."login_num" IS '登录次数';
COMMENT ON COLUMN "public"."oa_admin"."last_login_ip" IS '最后登录IP';
COMMENT ON COLUMN "public"."oa_admin"."is_lock" IS '是否锁屏:1是0否';
COMMENT ON COLUMN "public"."oa_admin"."auth_did" IS '数据权限类型:0仅自己关联的数据,1所属主部门的数据,2所属次部门的数据,3所属主次部门的数据,4所属主部门及其子部门数据,5所属次部门及其子部门数据,6所属主次部门及其子部门数据,7所属主部门所在顶级部门及其子部门数据,8所属次部门所在顶级部门及其子部门数据,9所属主次部门所在顶级部门及其子部门数据,10所有部门数据';
COMMENT ON COLUMN "public"."oa_admin"."auth_dids" IS '可见部门数据';
COMMENT ON COLUMN "public"."oa_admin"."son_dids" IS '可见子部门数据';
COMMENT ON COLUMN "public"."oa_admin"."status" IS '状态：-1待入职,0禁止登录,1正常,2离职';
COMMENT ON TABLE "public"."oa_admin" IS '员工表';

-- ----------------------------
-- Table structure for oa_admin_group
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_admin_group";
CREATE TABLE "public"."oa_admin_group" (
  "id" int8 NOT NULL DEFAULT nextval('oa_admin_group_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int4 NOT NULL DEFAULT 1,
  "rules" text COLLATE "pg_catalog"."default",
  "layouts" text COLLATE "pg_catalog"."default",
  "mobile_bar" text COLLATE "pg_catalog"."default",
  "mobile_menu" text COLLATE "pg_catalog"."default",
  "desc" text COLLATE "pg_catalog"."default",
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_admin_group"."rules" IS '用户组拥有的规则id';
COMMENT ON COLUMN "public"."oa_admin_group"."layouts" IS '首页展示模块';
COMMENT ON COLUMN "public"."oa_admin_group"."mobile_bar" IS '手机端Bar';
COMMENT ON COLUMN "public"."oa_admin_group"."mobile_menu" IS '手机端工作台';
COMMENT ON COLUMN "public"."oa_admin_group"."desc" IS '备注';
COMMENT ON TABLE "public"."oa_admin_group" IS '员工权限分组表';

-- ----------------------------
-- Table structure for oa_admin_log
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_admin_log";
CREATE TABLE "public"."oa_admin_log" (
  "id" int8 NOT NULL DEFAULT nextval('oa_admin_log_id_seq'::regclass),
  "uid" int8 NOT NULL DEFAULT '0'::bigint,
  "type" varchar(80) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "action" varchar(80) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "subject" varchar(80) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "module" varchar(32) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "controller" varchar(32) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "function" varchar(32) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "ip" varchar(64) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "param_id" int8 NOT NULL DEFAULT '0'::bigint,
  "param" text COLLATE "pg_catalog"."default",
  "create_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_admin_log"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_admin_log"."uid" IS '用户ID';
COMMENT ON COLUMN "public"."oa_admin_log"."type" IS '操作类型';
COMMENT ON COLUMN "public"."oa_admin_log"."action" IS '操作动作';
COMMENT ON COLUMN "public"."oa_admin_log"."subject" IS '操作主体';
COMMENT ON COLUMN "public"."oa_admin_log"."module" IS '模块';
COMMENT ON COLUMN "public"."oa_admin_log"."controller" IS '控制器';
COMMENT ON COLUMN "public"."oa_admin_log"."function" IS '方法';
COMMENT ON COLUMN "public"."oa_admin_log"."ip" IS '登录ip';
COMMENT ON COLUMN "public"."oa_admin_log"."param_id" IS '操作数据id';
COMMENT ON COLUMN "public"."oa_admin_log"."param" IS '参数json格式';
COMMENT ON COLUMN "public"."oa_admin_log"."create_time" IS '创建时间';
COMMENT ON TABLE "public"."oa_admin_log" IS '员工操作日志表';

-- ----------------------------
-- Table structure for oa_admin_log_count
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_admin_log_count";
CREATE TABLE "public"."oa_admin_log_count" (
  "id" int4 NOT NULL DEFAULT nextval('oa_admin_log_count_id_seq'::regclass),
  "year" int4 NOT NULL,
  "date" date NOT NULL,
  "num" int4 NOT NULL DEFAULT 1,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_admin_log_count"."year" IS '年份';
COMMENT ON COLUMN "public"."oa_admin_log_count"."date" IS '日期';
COMMENT ON COLUMN "public"."oa_admin_log_count"."num" IS '统计数';
COMMENT ON TABLE "public"."oa_admin_log_count" IS '员工操作日志统计表';

-- ----------------------------
-- Table structure for oa_admin_module
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_admin_module";
CREATE TABLE "public"."oa_admin_module" (
  "id" int8 NOT NULL DEFAULT nextval('oa_admin_module_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "desc" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "type" int4 NOT NULL DEFAULT 1,
  "sourse" int4 NOT NULL DEFAULT 1,
  "status" int4 NOT NULL DEFAULT 1,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_admin_module"."title" IS '模块名称';
COMMENT ON COLUMN "public"."oa_admin_module"."name" IS '模块目录，唯一，字母';
COMMENT ON COLUMN "public"."oa_admin_module"."desc" IS '模块功能描述';
COMMENT ON COLUMN "public"."oa_admin_module"."type" IS '状态:1系统模块,2普通模块,3自定义模块';
COMMENT ON COLUMN "public"."oa_admin_module"."sourse" IS '来源:1官方,2第三方';
COMMENT ON COLUMN "public"."oa_admin_module"."status" IS '状态:0禁用,1正常';
COMMENT ON COLUMN "public"."oa_admin_module"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_admin_module"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_admin_module" IS '功能模块表';

-- ----------------------------
-- Table structure for oa_admin_profiles
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_admin_profiles";
CREATE TABLE "public"."oa_admin_profiles" (
  "id" int8 NOT NULL DEFAULT nextval('oa_admin_profiles_id_seq'::regclass),
  "admin_id" int4 NOT NULL DEFAULT 0,
  "types" int4 NOT NULL DEFAULT 0,
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "start_time" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "end_time" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "speciality" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "education" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "authority" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "position" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "know" int4 NOT NULL DEFAULT 0,
  "remark" text COLLATE "pg_catalog"."default",
  "sort" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_admin_profiles"."admin_id" IS '员工ID';
COMMENT ON COLUMN "public"."oa_admin_profiles"."types" IS '类型:1教育经历/2工作经历/3相关证书/4计算机技能/5语言能力';
COMMENT ON COLUMN "public"."oa_admin_profiles"."title" IS '院校/培训机构/公司名称/证书名称/技能名称/语言名称/';
COMMENT ON COLUMN "public"."oa_admin_profiles"."start_time" IS '开始时间';
COMMENT ON COLUMN "public"."oa_admin_profiles"."end_time" IS '结束时间';
COMMENT ON COLUMN "public"."oa_admin_profiles"."speciality" IS '所学专业';
COMMENT ON COLUMN "public"."oa_admin_profiles"."education" IS '所获学历';
COMMENT ON COLUMN "public"."oa_admin_profiles"."authority" IS '颁发机构';
COMMENT ON COLUMN "public"."oa_admin_profiles"."position" IS '职位';
COMMENT ON COLUMN "public"."oa_admin_profiles"."know" IS '熟悉程度';
COMMENT ON COLUMN "public"."oa_admin_profiles"."remark" IS '备注说明';
COMMENT ON COLUMN "public"."oa_admin_profiles"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_admin_profiles"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_admin_profiles"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_admin_profiles"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_admin_profiles" IS '员工档案表';

-- ----------------------------
-- Table structure for oa_admin_rule
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_admin_rule";
CREATE TABLE "public"."oa_admin_rule" (
  "id" int8 NOT NULL DEFAULT nextval('oa_admin_rule_id_seq'::regclass),
  "pid" int8 NOT NULL DEFAULT '0'::bigint,
  "src" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "module" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "icon" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "menu" int4 NOT NULL DEFAULT 0,
  "sort" int4 NOT NULL DEFAULT 1,
  "status" int4 NOT NULL DEFAULT 1,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_admin_rule"."pid" IS '父id';
COMMENT ON COLUMN "public"."oa_admin_rule"."src" IS 'url链接';
COMMENT ON COLUMN "public"."oa_admin_rule"."title" IS '名称';
COMMENT ON COLUMN "public"."oa_admin_rule"."name" IS '日志操作名称';
COMMENT ON COLUMN "public"."oa_admin_rule"."module" IS '所属模块';
COMMENT ON COLUMN "public"."oa_admin_rule"."icon" IS '图标';
COMMENT ON COLUMN "public"."oa_admin_rule"."menu" IS '是否是菜单,1是,2不是';
COMMENT ON COLUMN "public"."oa_admin_rule"."sort" IS '越小越靠前';
COMMENT ON COLUMN "public"."oa_admin_rule"."status" IS '状态,0禁用,1正常';
COMMENT ON COLUMN "public"."oa_admin_rule"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_admin_rule"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_admin_rule" IS '菜单及权限表';

-- ----------------------------
-- Table structure for oa_approve
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_approve";
CREATE TABLE "public"."oa_approve" (
  "id" int4 NOT NULL DEFAULT nextval('oa_approve_id_seq'::regclass),
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default" NOT NULL,
  "types" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_1" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_2" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_3" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_4" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_5" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_6" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_7" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_8" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_9" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_10" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_11" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_12" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_13" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_14" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_15" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "str_16" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "int_1" int4 NOT NULL DEFAULT 0,
  "int_2" int4 NOT NULL DEFAULT 0,
  "int_3" int4 NOT NULL DEFAULT 0,
  "int_4" int4 NOT NULL DEFAULT 0,
  "int_5" int4 NOT NULL DEFAULT 0,
  "int_6" int4 NOT NULL DEFAULT 0,
  "int_7" int4 NOT NULL DEFAULT 0,
  "int_8" int4 NOT NULL DEFAULT 0,
  "int_9" int4 NOT NULL DEFAULT 0,
  "int_10" int4 NOT NULL DEFAULT 0,
  "float_1" numeric(10,2) NOT NULL DEFAULT 0.00,
  "float_2" numeric(10,2) NOT NULL DEFAULT 0.00,
  "float_3" numeric(10,2) NOT NULL DEFAULT 0.00,
  "float_4" numeric(10,2) NOT NULL DEFAULT 0.00,
  "float_5" numeric(10,2) NOT NULL DEFAULT 0.00,
  "float_6" numeric(10,2) NOT NULL DEFAULT 0.00,
  "float_7" numeric(10,2) NOT NULL DEFAULT 0.00,
  "float_8" numeric(10,2) NOT NULL DEFAULT 0.00,
  "float_9" numeric(10,2) NOT NULL DEFAULT 0.00,
  "float_10" numeric(10,2) NOT NULL DEFAULT 0.00,
  "time_1" int8 NOT NULL DEFAULT '0'::bigint,
  "time_2" int8 NOT NULL DEFAULT '0'::bigint,
  "time_3" int8 NOT NULL DEFAULT '0'::bigint,
  "time_4" int8 NOT NULL DEFAULT '0'::bigint,
  "time_5" int8 NOT NULL DEFAULT '0'::bigint,
  "time_6" int8 NOT NULL DEFAULT '0'::bigint,
  "time_7" int8 NOT NULL DEFAULT '0'::bigint,
  "time_8" int8 NOT NULL DEFAULT '0'::bigint,
  "time_9" int8 NOT NULL DEFAULT '0'::bigint,
  "time_10" int8 NOT NULL DEFAULT '0'::bigint,
  "file_1" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_2" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_3" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_4" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_5" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_6" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "text_1" text COLLATE "pg_catalog"."default" NOT NULL,
  "text_2" text COLLATE "pg_catalog"."default" NOT NULL,
  "text_3" text COLLATE "pg_catalog"."default" NOT NULL,
  "text_4" text COLLATE "pg_catalog"."default" NOT NULL,
  "text_5" text COLLATE "pg_catalog"."default" NOT NULL,
  "text_6" text COLLATE "pg_catalog"."default" NOT NULL,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "did" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_approve"."name" IS '审批标识';
COMMENT ON COLUMN "public"."oa_approve"."content" IS '内容/说明/理由';
COMMENT ON COLUMN "public"."oa_approve"."types" IS '审批类型';
COMMENT ON COLUMN "public"."oa_approve"."str_1" IS '字符串1';
COMMENT ON COLUMN "public"."oa_approve"."str_2" IS '字符串2';
COMMENT ON COLUMN "public"."oa_approve"."str_3" IS '字符串3';
COMMENT ON COLUMN "public"."oa_approve"."str_4" IS '字符串4';
COMMENT ON COLUMN "public"."oa_approve"."str_5" IS '字符串5';
COMMENT ON COLUMN "public"."oa_approve"."str_6" IS '字符串6';
COMMENT ON COLUMN "public"."oa_approve"."str_7" IS '字符串7';
COMMENT ON COLUMN "public"."oa_approve"."str_8" IS '字符串8';
COMMENT ON COLUMN "public"."oa_approve"."str_9" IS '字符串9';
COMMENT ON COLUMN "public"."oa_approve"."str_10" IS '字符串10';
COMMENT ON COLUMN "public"."oa_approve"."str_11" IS '字符串11';
COMMENT ON COLUMN "public"."oa_approve"."str_12" IS '字符串12';
COMMENT ON COLUMN "public"."oa_approve"."str_13" IS '字符串13';
COMMENT ON COLUMN "public"."oa_approve"."str_14" IS '字符串14';
COMMENT ON COLUMN "public"."oa_approve"."str_15" IS '字符串15';
COMMENT ON COLUMN "public"."oa_approve"."str_16" IS '字符串16';
COMMENT ON COLUMN "public"."oa_approve"."int_1" IS '整数1';
COMMENT ON COLUMN "public"."oa_approve"."int_2" IS '整数2';
COMMENT ON COLUMN "public"."oa_approve"."int_3" IS '整数3';
COMMENT ON COLUMN "public"."oa_approve"."int_4" IS '整数4';
COMMENT ON COLUMN "public"."oa_approve"."int_5" IS '整数5';
COMMENT ON COLUMN "public"."oa_approve"."int_6" IS '整数6';
COMMENT ON COLUMN "public"."oa_approve"."int_7" IS '整数7';
COMMENT ON COLUMN "public"."oa_approve"."int_8" IS '整数8';
COMMENT ON COLUMN "public"."oa_approve"."int_9" IS '整数9';
COMMENT ON COLUMN "public"."oa_approve"."int_10" IS '整数10';
COMMENT ON COLUMN "public"."oa_approve"."float_1" IS '浮点数1(2位小数)';
COMMENT ON COLUMN "public"."oa_approve"."float_2" IS '浮点数2(2位小数)';
COMMENT ON COLUMN "public"."oa_approve"."float_3" IS '浮点数3(2位小数)';
COMMENT ON COLUMN "public"."oa_approve"."float_4" IS '浮点数4(2位小数)';
COMMENT ON COLUMN "public"."oa_approve"."float_5" IS '浮点数5(2位小数)';
COMMENT ON COLUMN "public"."oa_approve"."float_6" IS '浮点数6(2位小数)';
COMMENT ON COLUMN "public"."oa_approve"."float_7" IS '浮点数7(2位小数)';
COMMENT ON COLUMN "public"."oa_approve"."float_8" IS '浮点数8(2位小数)';
COMMENT ON COLUMN "public"."oa_approve"."float_9" IS '浮点数9(2位小数)';
COMMENT ON COLUMN "public"."oa_approve"."float_10" IS '浮点数10(2位小数)';
COMMENT ON COLUMN "public"."oa_approve"."time_1" IS '时间1';
COMMENT ON COLUMN "public"."oa_approve"."time_2" IS '时间2';
COMMENT ON COLUMN "public"."oa_approve"."time_3" IS '时间3';
COMMENT ON COLUMN "public"."oa_approve"."time_4" IS '时间4';
COMMENT ON COLUMN "public"."oa_approve"."time_5" IS '时间5';
COMMENT ON COLUMN "public"."oa_approve"."time_6" IS '时间6';
COMMENT ON COLUMN "public"."oa_approve"."time_7" IS '时间7';
COMMENT ON COLUMN "public"."oa_approve"."time_8" IS '时间8';
COMMENT ON COLUMN "public"."oa_approve"."time_9" IS '时间9';
COMMENT ON COLUMN "public"."oa_approve"."time_10" IS '时间10';
COMMENT ON COLUMN "public"."oa_approve"."file_1" IS '附件1，如:1,2,3';
COMMENT ON COLUMN "public"."oa_approve"."file_2" IS '附件2，如:1,2,3';
COMMENT ON COLUMN "public"."oa_approve"."file_3" IS '附件3，如:1,2,3';
COMMENT ON COLUMN "public"."oa_approve"."file_4" IS '附件4，如:1,2,3';
COMMENT ON COLUMN "public"."oa_approve"."file_5" IS '附件5，如:1,2,3';
COMMENT ON COLUMN "public"."oa_approve"."file_6" IS '附件6，如:1,2,3';
COMMENT ON COLUMN "public"."oa_approve"."text_1" IS '文本1';
COMMENT ON COLUMN "public"."oa_approve"."text_2" IS '文本2';
COMMENT ON COLUMN "public"."oa_approve"."text_3" IS '文本3';
COMMENT ON COLUMN "public"."oa_approve"."text_4" IS '文本4';
COMMENT ON COLUMN "public"."oa_approve"."text_5" IS '文本5';
COMMENT ON COLUMN "public"."oa_approve"."text_6" IS '文本6';
COMMENT ON COLUMN "public"."oa_approve"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_approve"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_approve"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_approve"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_approve"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_approve"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_approve"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_approve"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_approve"."admin_id" IS '创建人ID';
COMMENT ON COLUMN "public"."oa_approve"."did" IS '创建人部门ID';
COMMENT ON COLUMN "public"."oa_approve"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_approve"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_approve"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_approve" IS '日常审批表';

-- ----------------------------
-- Table structure for oa_area
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_area";
CREATE TABLE "public"."oa_area" (
  "id" int8 NOT NULL DEFAULT nextval('oa_area_id_seq'::regclass),
  "pid" int4 NOT NULL DEFAULT 0,
  "name" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "shortname" varchar(30) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "longitude" varchar(30) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "latitude" varchar(30) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "level" int2 NOT NULL DEFAULT '0'::smallint,
  "sort" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint
)
;
COMMENT ON COLUMN "public"."oa_area"."pid" IS '父级';
COMMENT ON COLUMN "public"."oa_area"."name" IS '名称';
COMMENT ON COLUMN "public"."oa_area"."shortname" IS '简称';
COMMENT ON COLUMN "public"."oa_area"."longitude" IS '经度';
COMMENT ON COLUMN "public"."oa_area"."latitude" IS '纬度';
COMMENT ON COLUMN "public"."oa_area"."level" IS '级别';
COMMENT ON COLUMN "public"."oa_area"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_area"."status" IS '状态:默认1有效';
COMMENT ON TABLE "public"."oa_area" IS '中国省市区数据表';

-- ----------------------------
-- Table structure for oa_article
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_article";
CREATE TABLE "public"."oa_article" (
  "id" int8 NOT NULL DEFAULT nextval('oa_article_id_seq'::regclass),
  "tenant_id" int8 NOT NULL,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "origin_url" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default" NOT NULL,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_article"."name" IS '文档标题';
COMMENT ON COLUMN "public"."oa_article"."origin_url" IS '来源地址';
COMMENT ON COLUMN "public"."oa_article"."file_ids" IS '相关附件';
COMMENT ON COLUMN "public"."oa_article"."content" IS '文章内容';
COMMENT ON COLUMN "public"."oa_article"."admin_id" IS '作者';
COMMENT ON TABLE "public"."oa_article" IS '文档表';

-- ----------------------------
-- Table structure for oa_attendance
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_attendance";
CREATE TABLE "public"."oa_attendance" (
  "id" int4 NOT NULL DEFAULT nextval('oa_attendance_id_seq'::regclass),
  "admin_id" int4 NOT NULL,
  "did" int4 NOT NULL,
  "day_time" int8 NOT NULL DEFAULT '0'::bigint,
  "time_in_1" int8 NOT NULL DEFAULT '0'::bigint,
  "time_in_2" int8 NOT NULL DEFAULT '0'::bigint,
  "time_out_1" int8 NOT NULL DEFAULT '0'::bigint,
  "time_out_2" int8 NOT NULL DEFAULT '0'::bigint,
  "late_min" int4 NOT NULL DEFAULT 0,
  "leave_min" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_attendance"."admin_id" IS '员工ID';
COMMENT ON COLUMN "public"."oa_attendance"."did" IS '创建人部门ID';
COMMENT ON COLUMN "public"."oa_attendance"."day_time" IS '考勤日期';
COMMENT ON COLUMN "public"."oa_attendance"."time_in_1" IS '第一次打卡上班时间';
COMMENT ON COLUMN "public"."oa_attendance"."time_in_2" IS '第二次打卡上班时间';
COMMENT ON COLUMN "public"."oa_attendance"."time_out_1" IS '第一次打卡下班时间';
COMMENT ON COLUMN "public"."oa_attendance"."time_out_2" IS '第二次打卡下班时间';
COMMENT ON COLUMN "public"."oa_attendance"."late_min" IS '迟到分钟数';
COMMENT ON COLUMN "public"."oa_attendance"."leave_min" IS '早退分钟数';
COMMENT ON COLUMN "public"."oa_attendance"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_attendance"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_attendance"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_attendance" IS '日常考勤表';

-- ----------------------------
-- Table structure for oa_attendance_punch
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_attendance_punch";
CREATE TABLE "public"."oa_attendance_punch" (
  "id" int8 NOT NULL DEFAULT nextval('oa_attendance_punch_id_seq'::regclass),
  "user_id" int8 NOT NULL DEFAULT '0'::bigint,
  "dept_id" int8 NOT NULL DEFAULT '0'::bigint,
  "rule_id" int8 NOT NULL DEFAULT '0'::bigint,
  "attend_date" int8 NOT NULL DEFAULT '0'::bigint,
  "punch_time" int8 NOT NULL DEFAULT '0'::bigint,
  "punch_type" int2 NOT NULL DEFAULT '1'::smallint,
  "punch_way" int2 NOT NULL DEFAULT '1'::smallint,
  "punch_status" int2 NOT NULL DEFAULT '0'::smallint,
  "late_minutes" int4 NOT NULL DEFAULT 0,
  "early_minutes" int4 NOT NULL DEFAULT 0,
  "address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "longitude" numeric(10,7) NOT NULL DEFAULT 0.0000000,
  "latitude" numeric(10,7) NOT NULL DEFAULT 0.0000000,
  "device_info" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "ip" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "photo_file_id" int4 NOT NULL DEFAULT 0,
  "remark" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_attendance_punch"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_attendance_punch"."user_id" IS '打卡人ID';
COMMENT ON COLUMN "public"."oa_attendance_punch"."dept_id" IS '打卡人部门ID';
COMMENT ON COLUMN "public"."oa_attendance_punch"."rule_id" IS '考勤规则ID';
COMMENT ON COLUMN "public"."oa_attendance_punch"."attend_date" IS '考勤日期（当日零点时间戳）';
COMMENT ON COLUMN "public"."oa_attendance_punch"."punch_time" IS '打卡时间';
COMMENT ON COLUMN "public"."oa_attendance_punch"."punch_type" IS '打卡类型 1上班 2下班 3外出 4补卡';
COMMENT ON COLUMN "public"."oa_attendance_punch"."punch_way" IS '打卡方式 1网页端 2移动端 3考勤机 4管理员补录';
COMMENT ON COLUMN "public"."oa_attendance_punch"."punch_status" IS '打卡结果 0正常 1迟到 2早退 3迟到且早退 4缺卡 5外出';
COMMENT ON COLUMN "public"."oa_attendance_punch"."late_minutes" IS '迟到分钟数';
COMMENT ON COLUMN "public"."oa_attendance_punch"."early_minutes" IS '早退分钟数';
COMMENT ON COLUMN "public"."oa_attendance_punch"."address" IS '打卡地点';
COMMENT ON COLUMN "public"."oa_attendance_punch"."longitude" IS '经度';
COMMENT ON COLUMN "public"."oa_attendance_punch"."latitude" IS '纬度';
COMMENT ON COLUMN "public"."oa_attendance_punch"."device_info" IS '设备信息（APP端上报机型/版本）';
COMMENT ON COLUMN "public"."oa_attendance_punch"."ip" IS '打卡IP';
COMMENT ON COLUMN "public"."oa_attendance_punch"."photo_file_id" IS '拍照打卡文件ID（APP端预留）';
COMMENT ON COLUMN "public"."oa_attendance_punch"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_attendance_punch"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_attendance_punch"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_attendance_punch"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_attendance_punch"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_attendance_punch" IS '打卡记录表';

-- ----------------------------
-- Table structure for oa_attendance_rule
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_attendance_rule";
CREATE TABLE "public"."oa_attendance_rule" (
  "id" int8 NOT NULL DEFAULT nextval('oa_attendance_rule_id_seq'::regclass),
  "name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "dept_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "user_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "work_days" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '1,2,3,4,5'::character varying,
  "work_start" varchar(5) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '09:00'::character varying,
  "work_end" varchar(5) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '18:00'::character varying,
  "rest_start" varchar(5) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '12:00'::character varying,
  "rest_end" varchar(5) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '13:00'::character varying,
  "standard_hours" numeric(4,1) NOT NULL DEFAULT 8.0,
  "late_minutes" int4 NOT NULL DEFAULT 0,
  "early_minutes" int4 NOT NULL DEFAULT 0,
  "punch_ahead" int4 NOT NULL DEFAULT 120,
  "punch_delay" int4 NOT NULL DEFAULT 240,
  "need_location" int2 NOT NULL DEFAULT '0'::smallint,
  "location_name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "longitude" numeric(10,7) NOT NULL DEFAULT 0.0000000,
  "latitude" numeric(10,7) NOT NULL DEFAULT 0.0000000,
  "radius" int4 NOT NULL DEFAULT 500,
  "status" int2 NOT NULL DEFAULT '0'::smallint,
  "is_default" int2 NOT NULL DEFAULT '0'::smallint,
  "remark" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_attendance_rule"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_attendance_rule"."name" IS '规则名称';
COMMENT ON COLUMN "public"."oa_attendance_rule"."dept_ids" IS '适用部门ID，如:1,2,3，空表示全部部门';
COMMENT ON COLUMN "public"."oa_attendance_rule"."user_ids" IS '适用人员ID，如:1,2,3，空表示全部人员';
COMMENT ON COLUMN "public"."oa_attendance_rule"."work_days" IS '工作日，1-7代表周一至周日';
COMMENT ON COLUMN "public"."oa_attendance_rule"."work_start" IS '上班时间 HH:MM';
COMMENT ON COLUMN "public"."oa_attendance_rule"."work_end" IS '下班时间 HH:MM';
COMMENT ON COLUMN "public"."oa_attendance_rule"."rest_start" IS '午休开始 HH:MM';
COMMENT ON COLUMN "public"."oa_attendance_rule"."rest_end" IS '午休结束 HH:MM';
COMMENT ON COLUMN "public"."oa_attendance_rule"."standard_hours" IS '标准工时（小时）';
COMMENT ON COLUMN "public"."oa_attendance_rule"."late_minutes" IS '迟到容忍分钟数';
COMMENT ON COLUMN "public"."oa_attendance_rule"."early_minutes" IS '早退容忍分钟数';
COMMENT ON COLUMN "public"."oa_attendance_rule"."punch_ahead" IS '允许提前打卡分钟数';
COMMENT ON COLUMN "public"."oa_attendance_rule"."punch_delay" IS '允许延后打卡分钟数';
COMMENT ON COLUMN "public"."oa_attendance_rule"."need_location" IS '是否校验打卡定位 0否 1是';
COMMENT ON COLUMN "public"."oa_attendance_rule"."location_name" IS '考勤地点名称';
COMMENT ON COLUMN "public"."oa_attendance_rule"."longitude" IS '经度';
COMMENT ON COLUMN "public"."oa_attendance_rule"."latitude" IS '纬度';
COMMENT ON COLUMN "public"."oa_attendance_rule"."radius" IS '有效打卡半径（米）';
COMMENT ON COLUMN "public"."oa_attendance_rule"."status" IS '状态 0启用 1停用';
COMMENT ON COLUMN "public"."oa_attendance_rule"."is_default" IS '是否默认规则 0否 1是';
COMMENT ON COLUMN "public"."oa_attendance_rule"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_attendance_rule"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_attendance_rule"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_attendance_rule"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_attendance_rule"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_attendance_rule" IS '考勤规则表';

-- ----------------------------
-- Table structure for oa_basic_adm
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_basic_adm";
CREATE TABLE "public"."oa_basic_adm" (
  "id" int8 NOT NULL DEFAULT nextval('oa_basic_adm_id_seq'::regclass),
  "types" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int4 NOT NULL DEFAULT 0,
  "update_time" int4 NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_basic_adm"."types" IS '数据类型:1车辆费用类型,2';
COMMENT ON COLUMN "public"."oa_basic_adm"."title" IS '名称';
COMMENT ON COLUMN "public"."oa_basic_adm"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_basic_adm"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_basic_adm"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_basic_adm" IS '行政模块常规数据';

-- ----------------------------
-- Table structure for oa_basic_customer
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_basic_customer";
CREATE TABLE "public"."oa_basic_customer" (
  "id" int8 NOT NULL DEFAULT nextval('oa_basic_customer_id_seq'::regclass),
  "types" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_basic_customer"."types" IS '数据类型:1客户状态,2客户意向,3跟进方式,4销售阶段，5看后期增加';
COMMENT ON COLUMN "public"."oa_basic_customer"."title" IS '名称';
COMMENT ON COLUMN "public"."oa_basic_customer"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_basic_customer"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_basic_customer"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_basic_customer" IS '客户常规数据';

-- ----------------------------
-- Table structure for oa_basic_user
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_basic_user";
CREATE TABLE "public"."oa_basic_user" (
  "id" int8 NOT NULL DEFAULT nextval('oa_basic_user_id_seq'::regclass),
  "types" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_basic_user"."types" IS '数据类型:1职务,2职级,3看后期增加';
COMMENT ON COLUMN "public"."oa_basic_user"."title" IS '名称';
COMMENT ON COLUMN "public"."oa_basic_user"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_basic_user"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_basic_user"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_basic_user" IS '人事模块常规数据';

-- ----------------------------
-- Table structure for oa_bid_document
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_bid_document";
CREATE TABLE "public"."oa_bid_document" (
  "id" int4 NOT NULL DEFAULT nextval('oa_bid_document_id_seq'::regclass),
  "bid_uuid" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "file_name" varchar(256) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "bid_name" varchar(256) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "bid_code" varchar(128) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "company_name" varchar(256) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "total_pages" int4 NOT NULL DEFAULT 0,
  "resume_count" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_bid_document"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_bid_document"."bid_uuid" IS '投标文件UUID';
COMMENT ON COLUMN "public"."oa_bid_document"."file_name" IS '原始文件名';
COMMENT ON COLUMN "public"."oa_bid_document"."bid_name" IS '投标项目名称';
COMMENT ON COLUMN "public"."oa_bid_document"."bid_code" IS '项目编号';
COMMENT ON COLUMN "public"."oa_bid_document"."company_name" IS '投标公司';
COMMENT ON COLUMN "public"."oa_bid_document"."total_pages" IS '总页数';
COMMENT ON COLUMN "public"."oa_bid_document"."resume_count" IS '包含简历数量';
COMMENT ON COLUMN "public"."oa_bid_document"."status" IS '状态:0删除,1正常';
COMMENT ON COLUMN "public"."oa_bid_document"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_bid_document"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_bid_document"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_bid_document" IS '投标文件信息表';

-- ----------------------------
-- Table structure for oa_bid_personnel_mapping
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_bid_personnel_mapping";
CREATE TABLE "public"."oa_bid_personnel_mapping" (
  "id" int4 NOT NULL DEFAULT nextval('oa_bid_personnel_mapping_id_seq'::regclass),
  "tender_id" int4 NOT NULL,
  "resume_id" int4 NOT NULL,
  "match_score" numeric(5,2) NOT NULL,
  "match_reason" text COLLATE "pg_catalog"."default" NOT NULL,
  "sort_order" int4 NOT NULL,
  "is_selected" int2 NOT NULL,
  "create_time" int8 NOT NULL
)
;
COMMENT ON COLUMN "public"."oa_bid_personnel_mapping"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_bid_personnel_mapping"."tender_id" IS '关联招标文件ID';
COMMENT ON COLUMN "public"."oa_bid_personnel_mapping"."resume_id" IS '简历ID';
COMMENT ON COLUMN "public"."oa_bid_personnel_mapping"."match_score" IS '匹配得分';
COMMENT ON COLUMN "public"."oa_bid_personnel_mapping"."match_reason" IS '匹配原因';
COMMENT ON COLUMN "public"."oa_bid_personnel_mapping"."sort_order" IS '排序序号';
COMMENT ON COLUMN "public"."oa_bid_personnel_mapping"."is_selected" IS '是否选中:1选中,0推荐中';
COMMENT ON COLUMN "public"."oa_bid_personnel_mapping"."create_time" IS '创建时间';
COMMENT ON TABLE "public"."oa_bid_personnel_mapping" IS '投标人员映射表';

-- ----------------------------
-- Table structure for oa_blacklist
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_blacklist";
CREATE TABLE "public"."oa_blacklist" (
  "id" int8 NOT NULL DEFAULT nextval('oa_blacklist_id_seq'::regclass),
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "mobile" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "idcard" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "remark" text COLLATE "pg_catalog"."default",
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_blacklist"."name" IS '姓名';
COMMENT ON COLUMN "public"."oa_blacklist"."mobile" IS '手机号码';
COMMENT ON COLUMN "public"."oa_blacklist"."idcard" IS '身份证';
COMMENT ON COLUMN "public"."oa_blacklist"."remark" IS '备注信息';
COMMENT ON COLUMN "public"."oa_blacklist"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_blacklist"."create_time" IS '申请时间';
COMMENT ON COLUMN "public"."oa_blacklist"."update_time" IS '更新信息时间';
COMMENT ON COLUMN "public"."oa_blacklist"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_blacklist" IS '黑名单表';

-- ----------------------------
-- Table structure for oa_car
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_car";
CREATE TABLE "public"."oa_car" (
  "id" int8 NOT NULL DEFAULT nextval('oa_car_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "oil" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "mileage" numeric(15,2) NOT NULL DEFAULT 0.00,
  "seats" int4 NOT NULL DEFAULT 5,
  "color" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "vin" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "engine" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "buy_time" int8 NOT NULL DEFAULT '0'::bigint,
  "price" numeric(15,2) NOT NULL DEFAULT 0.00,
  "thumb" int4 NOT NULL DEFAULT 5,
  "types" int4 NOT NULL DEFAULT 5,
  "driver" int4 NOT NULL DEFAULT 0,
  "insure_time" int8 NOT NULL DEFAULT '0'::bigint,
  "review_time" int8 NOT NULL DEFAULT '0'::bigint,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int4 NOT NULL DEFAULT 1,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_car"."title" IS '车辆名称';
COMMENT ON COLUMN "public"."oa_car"."name" IS '车辆牌号';
COMMENT ON COLUMN "public"."oa_car"."oil" IS '油耗';
COMMENT ON COLUMN "public"."oa_car"."mileage" IS '开始里程数';
COMMENT ON COLUMN "public"."oa_car"."seats" IS '座位数';
COMMENT ON COLUMN "public"."oa_car"."color" IS '车身颜色';
COMMENT ON COLUMN "public"."oa_car"."vin" IS '车架号';
COMMENT ON COLUMN "public"."oa_car"."engine" IS '发动机号';
COMMENT ON COLUMN "public"."oa_car"."buy_time" IS '购买日期';
COMMENT ON COLUMN "public"."oa_car"."price" IS '购买价格';
COMMENT ON COLUMN "public"."oa_car"."thumb" IS '车辆照片';
COMMENT ON COLUMN "public"."oa_car"."types" IS '车辆类型:1轿车,2面包车,3越野车,4吉普车,5巴士,6工具车,7卡车,8其他';
COMMENT ON COLUMN "public"."oa_car"."driver" IS '驾驶员';
COMMENT ON COLUMN "public"."oa_car"."insure_time" IS '保险到期时间';
COMMENT ON COLUMN "public"."oa_car"."review_time" IS '年审到期时间';
COMMENT ON COLUMN "public"."oa_car"."file_ids" IS '附件ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_car"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_car"."status" IS '当前状态:1可用,停用,维修,报废';
COMMENT ON COLUMN "public"."oa_car"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_car"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_car"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_car" IS '车辆管理';

-- ----------------------------
-- Table structure for oa_car_fee
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_car_fee";
CREATE TABLE "public"."oa_car_fee" (
  "id" int8 NOT NULL DEFAULT nextval('oa_car_fee_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "types" int4 NOT NULL DEFAULT 1,
  "car_id" int4 NOT NULL DEFAULT 0,
  "amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "fee_time" int8 NOT NULL DEFAULT '0'::bigint,
  "handled" int4 NOT NULL DEFAULT 0,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_car_fee"."title" IS '费用主题';
COMMENT ON COLUMN "public"."oa_car_fee"."types" IS '费用类型id';
COMMENT ON COLUMN "public"."oa_car_fee"."car_id" IS '车id';
COMMENT ON COLUMN "public"."oa_car_fee"."amount" IS '金额';
COMMENT ON COLUMN "public"."oa_car_fee"."fee_time" IS '费用日期';
COMMENT ON COLUMN "public"."oa_car_fee"."handled" IS '经手人';
COMMENT ON COLUMN "public"."oa_car_fee"."file_ids" IS '附件ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_car_fee"."content" IS '费用内容';
COMMENT ON COLUMN "public"."oa_car_fee"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_car_fee"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_car_fee"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_car_fee"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_car_fee" IS '车辆费用明细';

-- ----------------------------
-- Table structure for oa_car_mileage
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_car_mileage";
CREATE TABLE "public"."oa_car_mileage" (
  "id" int8 NOT NULL DEFAULT nextval('oa_car_mileage_id_seq'::regclass),
  "car_id" int4 NOT NULL DEFAULT 0,
  "mileage" numeric(15,2) NOT NULL DEFAULT 0.00,
  "handled" int4 NOT NULL DEFAULT 0,
  "mileage_time" int8 NOT NULL DEFAULT '0'::bigint,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_car_mileage"."car_id" IS '车id';
COMMENT ON COLUMN "public"."oa_car_mileage"."mileage" IS '里程数';
COMMENT ON COLUMN "public"."oa_car_mileage"."handled" IS '经手人';
COMMENT ON COLUMN "public"."oa_car_mileage"."mileage_time" IS '里程月份';
COMMENT ON COLUMN "public"."oa_car_mileage"."remark" IS '备注信息';
COMMENT ON COLUMN "public"."oa_car_mileage"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_car_mileage"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_car_mileage"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_car_mileage"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_car_mileage" IS '车辆里程明细';

-- ----------------------------
-- Table structure for oa_car_repair
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_car_repair";
CREATE TABLE "public"."oa_car_repair" (
  "id" int8 NOT NULL DEFAULT nextval('oa_car_repair_id_seq'::regclass),
  "types" int4 NOT NULL DEFAULT 1,
  "car_id" int4 NOT NULL DEFAULT 0,
  "address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "handled" int4 NOT NULL DEFAULT 0,
  "repair_time" int8 NOT NULL DEFAULT '0'::bigint,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_car_repair"."types" IS '类型:1维修,2保养';
COMMENT ON COLUMN "public"."oa_car_repair"."car_id" IS '车id';
COMMENT ON COLUMN "public"."oa_car_repair"."address" IS '维修(保养)地点';
COMMENT ON COLUMN "public"."oa_car_repair"."content" IS '维修(保养)原因&内容';
COMMENT ON COLUMN "public"."oa_car_repair"."amount" IS '维修(保养)金额';
COMMENT ON COLUMN "public"."oa_car_repair"."handled" IS '经手人';
COMMENT ON COLUMN "public"."oa_car_repair"."repair_time" IS '维修(保养)时间';
COMMENT ON COLUMN "public"."oa_car_repair"."file_ids" IS '附件ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_car_repair"."remark" IS '备注信息';
COMMENT ON COLUMN "public"."oa_car_repair"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_car_repair"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_car_repair"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_car_repair"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_car_repair" IS '车辆维修(保养)记录';

-- ----------------------------
-- Table structure for oa_care
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_care";
CREATE TABLE "public"."oa_care" (
  "id" int8 NOT NULL DEFAULT nextval('oa_care_id_seq'::regclass),
  "uid" int4 NOT NULL DEFAULT 0,
  "care_cate" int4 NOT NULL DEFAULT 0,
  "care_time" int8 NOT NULL DEFAULT '0'::bigint,
  "vacation" int4 NOT NULL DEFAULT 0,
  "cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "thing" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int4 NOT NULL DEFAULT 1,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "remark" text COLLATE "pg_catalog"."default",
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_care"."uid" IS '员工ID';
COMMENT ON COLUMN "public"."oa_care"."care_cate" IS '关怀项目';
COMMENT ON COLUMN "public"."oa_care"."care_time" IS '关怀日期';
COMMENT ON COLUMN "public"."oa_care"."vacation" IS '休假天数';
COMMENT ON COLUMN "public"."oa_care"."cost" IS '金额';
COMMENT ON COLUMN "public"."oa_care"."thing" IS '物品';
COMMENT ON COLUMN "public"."oa_care"."status" IS '状态:1未执行2已执行';
COMMENT ON COLUMN "public"."oa_care"."file_ids" IS '附件';
COMMENT ON COLUMN "public"."oa_care"."remark" IS '备注说明';
COMMENT ON COLUMN "public"."oa_care"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_care"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_care"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_care"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_care" IS '员工关怀表';

-- ----------------------------
-- Table structure for oa_care_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_care_cate";
CREATE TABLE "public"."oa_care_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_care_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_care_cate"."title" IS '关怀项目名称';
COMMENT ON COLUMN "public"."oa_care_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_care_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_care_cate"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_care_cate" IS '关怀项目';

-- ----------------------------
-- Table structure for oa_comment
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_comment";
CREATE TABLE "public"."oa_comment" (
  "id" int8 NOT NULL DEFAULT nextval('oa_comment_id_seq'::regclass),
  "module" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "topic_id" int8 NOT NULL DEFAULT '0'::bigint,
  "pid" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "to_uids" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "md_content" text COLLATE "pg_catalog"."default",
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0,
  "delete_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_comment"."module" IS '模块';
COMMENT ON COLUMN "public"."oa_comment"."topic_id" IS '关联主题id';
COMMENT ON COLUMN "public"."oa_comment"."pid" IS '回复内容id';
COMMENT ON COLUMN "public"."oa_comment"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_comment"."to_uids" IS '@用户id';
COMMENT ON COLUMN "public"."oa_comment"."content" IS '评论内容';
COMMENT ON COLUMN "public"."oa_comment"."md_content" IS 'markdown评论内容';
COMMENT ON COLUMN "public"."oa_comment"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_comment"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_comment"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_comment" IS '评论表';

-- ----------------------------
-- Table structure for oa_comment_read
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_comment_read";
CREATE TABLE "public"."oa_comment_read" (
  "id" int8 NOT NULL DEFAULT nextval('oa_comment_read_id_seq'::regclass),
  "comment_id" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_comment_read"."comment_id" IS '关联评论id';
COMMENT ON COLUMN "public"."oa_comment_read"."admin_id" IS '已读人';
COMMENT ON COLUMN "public"."oa_comment_read"."create_time" IS '添加时间';
COMMENT ON TABLE "public"."oa_comment_read" IS '评论已读回执表';

-- ----------------------------
-- Table structure for oa_config
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_config";
CREATE TABLE "public"."oa_config" (
  "id" int8 NOT NULL DEFAULT nextval('oa_config_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_config"."title" IS '配置名称';
COMMENT ON COLUMN "public"."oa_config"."name" IS '配置标识';
COMMENT ON COLUMN "public"."oa_config"."content" IS '配置内容';
COMMENT ON COLUMN "public"."oa_config"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_config"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_config"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_config" IS '系统配置表';

-- ----------------------------
-- Table structure for oa_config_back
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_config_back";
CREATE TABLE "public"."oa_config_back" (
  "id" int8 NOT NULL DEFAULT nextval('oa_config_back_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_config_back"."title" IS '配置名称';
COMMENT ON COLUMN "public"."oa_config_back"."name" IS '配置标识';
COMMENT ON COLUMN "public"."oa_config_back"."content" IS '配置内容';
COMMENT ON COLUMN "public"."oa_config_back"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_config_back"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_config_back"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_config_back" IS '系统配置表';

-- ----------------------------
-- Table structure for oa_contract
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_contract";
CREATE TABLE "public"."oa_contract" (
  "id" int8 NOT NULL DEFAULT nextval('oa_contract_id_seq'::regclass),
  "pid" int8 NOT NULL DEFAULT '0'::bigint,
  "code" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cate_id" int8 NOT NULL DEFAULT '0'::bigint,
  "types" int2 NOT NULL DEFAULT '1'::smallint,
  "subject_id" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "customer_id" int8 NOT NULL DEFAULT '0'::bigint,
  "chance_id" int8 NOT NULL DEFAULT '0'::bigint,
  "customer" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "contact_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "contact_mobile" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "contact_address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "start_time" bigint NOT NULL DEFAULT 0,
  "end_time" bigint NOT NULL DEFAULT 0,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "prepared_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "sign_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "keeper_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "share_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "seal_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sign_time" bigint NOT NULL DEFAULT 0,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "content" text COLLATE "pg_catalog"."default",
  "is_tax" int2 NOT NULL DEFAULT '0'::smallint,
  "tax" numeric(15,2) NOT NULL DEFAULT 0.00,
  "stop_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "stop_time" bigint NOT NULL DEFAULT 0,
  "stop_remark" text COLLATE "pg_catalog"."default",
  "void_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "void_time" bigint NOT NULL DEFAULT 0,
  "void_remark" text COLLATE "pg_catalog"."default",
  "archive_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "archive_time" bigint NOT NULL DEFAULT 0,
  "remark" text COLLATE "pg_catalog"."default",
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_contract"."pid" IS '父协议id';
COMMENT ON COLUMN "public"."oa_contract"."code" IS '合同编号';
COMMENT ON COLUMN "public"."oa_contract"."name" IS '合同名称';
COMMENT ON COLUMN "public"."oa_contract"."cate_id" IS '分类id';
COMMENT ON COLUMN "public"."oa_contract"."types" IS '合同性质:1普通合同2商品合同3服务合同';
COMMENT ON COLUMN "public"."oa_contract"."subject_id" IS '签约主体';
COMMENT ON COLUMN "public"."oa_contract"."customer_id" IS '关联客户ID,预设数据';
COMMENT ON COLUMN "public"."oa_contract"."chance_id" IS '销售机会id';
COMMENT ON COLUMN "public"."oa_contract"."customer" IS '客户名称';
COMMENT ON COLUMN "public"."oa_contract"."contact_name" IS '客户代表';
COMMENT ON COLUMN "public"."oa_contract"."contact_mobile" IS '客户电话';
COMMENT ON COLUMN "public"."oa_contract"."contact_address" IS '客户地址';
COMMENT ON COLUMN "public"."oa_contract"."start_time" IS '合同开始时间';
COMMENT ON COLUMN "public"."oa_contract"."end_time" IS '合同结束时间';
COMMENT ON COLUMN "public"."oa_contract"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_contract"."prepared_uid" IS '合同制定人';
COMMENT ON COLUMN "public"."oa_contract"."sign_uid" IS '合同签订人';
COMMENT ON COLUMN "public"."oa_contract"."keeper_uid" IS '合同保管人';
COMMENT ON COLUMN "public"."oa_contract"."share_ids" IS '共享人员，如:1,2,3';
COMMENT ON COLUMN "public"."oa_contract"."file_ids" IS '相关附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_contract"."seal_ids" IS '盖章合同附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_contract"."sign_time" IS '合同签订时间';
COMMENT ON COLUMN "public"."oa_contract"."did" IS '合同所属部门';
COMMENT ON COLUMN "public"."oa_contract"."cost" IS '合同金额';
COMMENT ON COLUMN "public"."oa_contract"."content" IS '合同内容';
COMMENT ON COLUMN "public"."oa_contract"."is_tax" IS '是否含税：0未含税,1含税';
COMMENT ON COLUMN "public"."oa_contract"."tax" IS '税点';
COMMENT ON COLUMN "public"."oa_contract"."stop_uid" IS '中止人';
COMMENT ON COLUMN "public"."oa_contract"."stop_time" IS '中止时间';
COMMENT ON COLUMN "public"."oa_contract"."stop_remark" IS '中止备注信息';
COMMENT ON COLUMN "public"."oa_contract"."void_uid" IS '作废人';
COMMENT ON COLUMN "public"."oa_contract"."void_time" IS '作废时间';
COMMENT ON COLUMN "public"."oa_contract"."void_remark" IS '作废备注信息';
COMMENT ON COLUMN "public"."oa_contract"."archive_uid" IS '归档人';
COMMENT ON COLUMN "public"."oa_contract"."archive_time" IS '归档时间';
COMMENT ON COLUMN "public"."oa_contract"."remark" IS '备注信息';
COMMENT ON COLUMN "public"."oa_contract"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_contract"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_contract"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_contract"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_contract"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_contract"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_contract"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_contract"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_contract"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_contract"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_contract"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_contract"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_contract" IS '销售合同表';

-- ----------------------------
-- Table structure for oa_contract_attachment
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_contract_attachment";
CREATE TABLE "public"."oa_contract_attachment" (
  "id" int8 NOT NULL DEFAULT nextval('oa_contract_attachment_id_seq'::regclass),
  "contract_id" bigint NOT NULL,
  "file_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "file_path" varchar(500) COLLATE "pg_catalog"."default" NOT NULL,
  "file_size" bigint NOT NULL DEFAULT 0,
  "file_ext" varchar(20) COLLATE "pg_catalog"."default",
  "file_mime" varchar(100) COLLATE "pg_catalog"."default",
  "sort" bigint NOT NULL DEFAULT 0,
  "create_time" timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "update_time" timestamp(6),
  "delete_time" int8 DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_contract_attachment"."id" IS '主键ID';
COMMENT ON COLUMN "public"."oa_contract_attachment"."contract_id" IS '关联的销售合同ID';
COMMENT ON COLUMN "public"."oa_contract_attachment"."file_name" IS '原始文件名';
COMMENT ON COLUMN "public"."oa_contract_attachment"."file_path" IS '文件存储路径(相对路径)';
COMMENT ON COLUMN "public"."oa_contract_attachment"."file_size" IS '文件大小(字节)';
COMMENT ON COLUMN "public"."oa_contract_attachment"."file_ext" IS '文件扩展名';
COMMENT ON COLUMN "public"."oa_contract_attachment"."file_mime" IS '文件MIME类型';
COMMENT ON COLUMN "public"."oa_contract_attachment"."sort" IS '排序值';
COMMENT ON COLUMN "public"."oa_contract_attachment"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_contract_attachment"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_contract_attachment"."delete_time" IS '软删除时间(0表示未删除)';
COMMENT ON TABLE "public"."oa_contract_attachment" IS '销售合同附件表';

-- ----------------------------
-- Table structure for oa_contract_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_contract_cate";
CREATE TABLE "public"."oa_contract_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_contract_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_contract_cate"."title" IS '合同类别名称';
COMMENT ON COLUMN "public"."oa_contract_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_contract_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_contract_cate"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_contract_cate"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_contract_cate" IS '合同类别';

-- ----------------------------
-- Table structure for oa_cost_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_cost_cate";
CREATE TABLE "public"."oa_cost_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_cost_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_cost_cate"."title" IS '费用类型名称';
COMMENT ON COLUMN "public"."oa_cost_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_cost_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_cost_cate"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_cost_cate"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_cost_cate" IS '费用类型';

-- ----------------------------
-- Table structure for oa_customer
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_customer";
CREATE TABLE "public"."oa_customer" (
  "id" int8 NOT NULL DEFAULT nextval('oa_customer_id_seq'::regclass),
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "source_id" int8 NOT NULL DEFAULT '0'::bigint,
  "grade_id" int8 NOT NULL DEFAULT '0'::bigint,
  "industry_id" int8 NOT NULL DEFAULT '0'::bigint,
  "services_id" int8 NOT NULL DEFAULT '0'::bigint,
  "provinceid" int8 NOT NULL DEFAULT '0'::bigint,
  "cityid" int8 NOT NULL DEFAULT '0'::bigint,
  "distid" int8 NOT NULL DEFAULT '0'::bigint,
  "townid" int8 NOT NULL DEFAULT '0'::bigint,
  "address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "customer_status" int8 NOT NULL DEFAULT '0'::bigint,
  "intent_status" int8 NOT NULL DEFAULT '0'::bigint,
  "contact_first" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "belong_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "belong_did" int8 NOT NULL DEFAULT '0'::bigint,
  "belong_time" bigint NOT NULL DEFAULT 0,
  "distribute_time" bigint NOT NULL DEFAULT 0,
  "follow_time" bigint NOT NULL DEFAULT 0,
  "next_time" bigint NOT NULL DEFAULT 0,
  "discard_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_uid" int4 NOT NULL DEFAULT 0,
  "share_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "market" text COLLATE "pg_catalog"."default",
  "remark" text COLLATE "pg_catalog"."default",
  "tax_bank" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "tax_banksn" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "tax_num" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "tax_mobile" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "tax_address" varchar(200) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "is_lock" int2 NOT NULL DEFAULT '0'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_customer"."name" IS '客户名称';
COMMENT ON COLUMN "public"."oa_customer"."source_id" IS '客户来源id';
COMMENT ON COLUMN "public"."oa_customer"."grade_id" IS '客户等级id';
COMMENT ON COLUMN "public"."oa_customer"."industry_id" IS '所属行业id';
COMMENT ON COLUMN "public"."oa_customer"."services_id" IS '客户意向id';
COMMENT ON COLUMN "public"."oa_customer"."provinceid" IS '省份id';
COMMENT ON COLUMN "public"."oa_customer"."cityid" IS '城市id';
COMMENT ON COLUMN "public"."oa_customer"."distid" IS '区县id';
COMMENT ON COLUMN "public"."oa_customer"."townid" IS '城镇id';
COMMENT ON COLUMN "public"."oa_customer"."address" IS '客户联系地址';
COMMENT ON COLUMN "public"."oa_customer"."customer_status" IS '客户状态：0未设置';
COMMENT ON COLUMN "public"."oa_customer"."intent_status" IS '意向状态：0未设置';
COMMENT ON COLUMN "public"."oa_customer"."contact_first" IS '第一联系人id';
COMMENT ON COLUMN "public"."oa_customer"."admin_id" IS '录入人';
COMMENT ON COLUMN "public"."oa_customer"."belong_uid" IS '所属人';
COMMENT ON COLUMN "public"."oa_customer"."belong_did" IS '所属部门';
COMMENT ON COLUMN "public"."oa_customer"."belong_time" IS '获取时间';
COMMENT ON COLUMN "public"."oa_customer"."distribute_time" IS '最新分配时间';
COMMENT ON COLUMN "public"."oa_customer"."follow_time" IS '最新跟进时间';
COMMENT ON COLUMN "public"."oa_customer"."next_time" IS '下次跟进时间';
COMMENT ON COLUMN "public"."oa_customer"."discard_time" IS '废弃时间';
COMMENT ON COLUMN "public"."oa_customer"."delete_uid" IS '删除人/废弃人用户ID';
COMMENT ON COLUMN "public"."oa_customer"."share_ids" IS '共享人员，如:1,2,3';
COMMENT ON COLUMN "public"."oa_customer"."content" IS '客户描述';
COMMENT ON COLUMN "public"."oa_customer"."market" IS '主要经营业务';
COMMENT ON COLUMN "public"."oa_customer"."remark" IS '备注信息';
COMMENT ON COLUMN "public"."oa_customer"."tax_bank" IS '开户银行';
COMMENT ON COLUMN "public"."oa_customer"."tax_banksn" IS '银行帐号';
COMMENT ON COLUMN "public"."oa_customer"."tax_num" IS '纳税人识别号';
COMMENT ON COLUMN "public"."oa_customer"."tax_mobile" IS '开票电话';
COMMENT ON COLUMN "public"."oa_customer"."tax_address" IS '开票地址';
COMMENT ON COLUMN "public"."oa_customer"."is_lock" IS '锁定状态：0未锁,1已锁';
COMMENT ON COLUMN "public"."oa_customer"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_customer"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_customer"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_customer"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_customer" IS '客户表';

-- ----------------------------
-- Table structure for oa_customer_chance
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_customer_chance";
CREATE TABLE "public"."oa_customer_chance" (
  "id" int8 NOT NULL DEFAULT nextval('oa_customer_chance_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cid" int8 NOT NULL DEFAULT '0'::bigint,
  "contact_id" int8 NOT NULL DEFAULT '0'::bigint,
  "services_id" int8 NOT NULL DEFAULT '0'::bigint,
  "stage" int8 NOT NULL DEFAULT '0'::bigint,
  "content" text COLLATE "pg_catalog"."default",
  "discovery_time" bigint NOT NULL DEFAULT 0,
  "expected_time" bigint NOT NULL DEFAULT 0,
  "expected_amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "belong_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "assist_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_customer_chance"."title" IS '销售机会主题';
COMMENT ON COLUMN "public"."oa_customer_chance"."cid" IS '客户ID';
COMMENT ON COLUMN "public"."oa_customer_chance"."contact_id" IS '联系人id';
COMMENT ON COLUMN "public"."oa_customer_chance"."services_id" IS '需求服务id';
COMMENT ON COLUMN "public"."oa_customer_chance"."stage" IS '当前阶段';
COMMENT ON COLUMN "public"."oa_customer_chance"."content" IS '需求描述';
COMMENT ON COLUMN "public"."oa_customer_chance"."discovery_time" IS '发现时间';
COMMENT ON COLUMN "public"."oa_customer_chance"."expected_time" IS '预计签单时间';
COMMENT ON COLUMN "public"."oa_customer_chance"."expected_amount" IS '预计签单金额';
COMMENT ON COLUMN "public"."oa_customer_chance"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_customer_chance"."belong_uid" IS '所属人';
COMMENT ON COLUMN "public"."oa_customer_chance"."assist_ids" IS '协助人员，如:1,2,3';
COMMENT ON COLUMN "public"."oa_customer_chance"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_customer_chance"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_customer_chance"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_customer_chance"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_customer_chance" IS '客户线索机会表';

-- ----------------------------
-- Table structure for oa_customer_contact
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_customer_contact";
CREATE TABLE "public"."oa_customer_contact" (
  "id" int8 NOT NULL DEFAULT nextval('oa_customer_contact_id_seq'::regclass),
  "cid" int8 NOT NULL DEFAULT '0'::bigint,
  "is_default" int8 NOT NULL DEFAULT '0'::bigint,
  "name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sex" int2 NOT NULL DEFAULT '0'::smallint,
  "mobile" char(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::bpchar,
  "qq" char(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::bpchar,
  "wechat" char(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::bpchar,
  "email" char(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::bpchar,
  "nickname" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "department" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "position" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "birthday" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "family" text COLLATE "pg_catalog"."default",
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_customer_contact"."cid" IS '客户ID';
COMMENT ON COLUMN "public"."oa_customer_contact"."is_default" IS '是否是第一联系人';
COMMENT ON COLUMN "public"."oa_customer_contact"."name" IS '姓名';
COMMENT ON COLUMN "public"."oa_customer_contact"."sex" IS '用户性别:0未知,1男,2女';
COMMENT ON COLUMN "public"."oa_customer_contact"."mobile" IS '手机号码';
COMMENT ON COLUMN "public"."oa_customer_contact"."qq" IS 'QQ号';
COMMENT ON COLUMN "public"."oa_customer_contact"."wechat" IS '微信号';
COMMENT ON COLUMN "public"."oa_customer_contact"."email" IS '邮件地址';
COMMENT ON COLUMN "public"."oa_customer_contact"."nickname" IS '称谓';
COMMENT ON COLUMN "public"."oa_customer_contact"."department" IS '部门';
COMMENT ON COLUMN "public"."oa_customer_contact"."position" IS '职位';
COMMENT ON COLUMN "public"."oa_customer_contact"."birthday" IS '生日';
COMMENT ON COLUMN "public"."oa_customer_contact"."address" IS '家庭住址';
COMMENT ON COLUMN "public"."oa_customer_contact"."family" IS '家庭成员';
COMMENT ON COLUMN "public"."oa_customer_contact"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_customer_contact"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_customer_contact"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_customer_contact"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_customer_contact"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_customer_contact" IS '客户联系人表';

-- ----------------------------
-- Table structure for oa_customer_file
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_customer_file";
CREATE TABLE "public"."oa_customer_file" (
  "id" int8 NOT NULL DEFAULT nextval('oa_customer_file_id_seq'::regclass),
  "customer_id" int8 NOT NULL,
  "file_id" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_customer_file"."customer_id" IS '关联客户id';
COMMENT ON COLUMN "public"."oa_customer_file"."file_id" IS '相关联附件id';
COMMENT ON COLUMN "public"."oa_customer_file"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_customer_file"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_customer_file"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_customer_file"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_customer_file" IS '客户附件关联表';

-- ----------------------------
-- Table structure for oa_customer_grade
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_customer_grade";
CREATE TABLE "public"."oa_customer_grade" (
  "id" int8 NOT NULL DEFAULT nextval('oa_customer_grade_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_customer_grade"."title" IS '客户等级名称';
COMMENT ON COLUMN "public"."oa_customer_grade"."sort" IS '排序，越大越靠前';
COMMENT ON COLUMN "public"."oa_customer_grade"."status" IS '状态: 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_customer_grade"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_customer_grade"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_customer_grade"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_customer_grade" IS '客户等级';

-- ----------------------------
-- Table structure for oa_customer_source
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_customer_source";
CREATE TABLE "public"."oa_customer_source" (
  "id" int8 NOT NULL DEFAULT nextval('oa_customer_source_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_customer_source"."title" IS '客户渠道名称';
COMMENT ON COLUMN "public"."oa_customer_source"."sort" IS '排序，越大越靠前';
COMMENT ON COLUMN "public"."oa_customer_source"."status" IS '状态：0禁用 1启用';
COMMENT ON COLUMN "public"."oa_customer_source"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_customer_source"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_customer_source"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_customer_source" IS '客户来源';

-- ----------------------------
-- Table structure for oa_customer_trace
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_customer_trace";
CREATE TABLE "public"."oa_customer_trace" (
  "id" int8 NOT NULL DEFAULT nextval('oa_customer_trace_id_seq'::regclass),
  "cid" int8 NOT NULL DEFAULT '0'::bigint,
  "contact_id" int8 NOT NULL DEFAULT '0'::bigint,
  "chance_id" int8 NOT NULL DEFAULT '0'::bigint,
  "types" int8 NOT NULL DEFAULT '0'::bigint,
  "stage" int8 NOT NULL DEFAULT '0'::bigint,
  "content" text COLLATE "pg_catalog"."default",
  "follow_time" bigint NOT NULL DEFAULT 0,
  "next_time" bigint NOT NULL DEFAULT 0,
  "file_ids" varchar(2000) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_customer_trace"."cid" IS '客户ID';
COMMENT ON COLUMN "public"."oa_customer_trace"."contact_id" IS '联系人id';
COMMENT ON COLUMN "public"."oa_customer_trace"."chance_id" IS '销售机会id';
COMMENT ON COLUMN "public"."oa_customer_trace"."types" IS '跟进方式';
COMMENT ON COLUMN "public"."oa_customer_trace"."stage" IS '当前阶段';
COMMENT ON COLUMN "public"."oa_customer_trace"."content" IS '跟进内容';
COMMENT ON COLUMN "public"."oa_customer_trace"."follow_time" IS '跟进时间';
COMMENT ON COLUMN "public"."oa_customer_trace"."next_time" IS '下次跟进时间';
COMMENT ON COLUMN "public"."oa_customer_trace"."file_ids" IS '附件信息(JSON数组)';
COMMENT ON COLUMN "public"."oa_customer_trace"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_customer_trace"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_customer_trace"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_customer_trace"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_customer_trace"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_customer_trace" IS '客户跟进记录表';

-- ----------------------------
-- Table structure for oa_data_auth
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_data_auth";
CREATE TABLE "public"."oa_data_auth" (
  "id" int8 NOT NULL DEFAULT nextval('oa_data_auth_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "desc" text COLLATE "pg_catalog"."default",
  "module" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "uids" text COLLATE "pg_catalog"."default",
  "conf_1" text COLLATE "pg_catalog"."default",
  "conf_2" text COLLATE "pg_catalog"."default",
  "conf_3" text COLLATE "pg_catalog"."default",
  "conf_4" text COLLATE "pg_catalog"."default",
  "conf_5" text COLLATE "pg_catalog"."default",
  "conf_6" text COLLATE "pg_catalog"."default",
  "conf_7" text COLLATE "pg_catalog"."default",
  "conf_8" text COLLATE "pg_catalog"."default",
  "conf_9" text COLLATE "pg_catalog"."default",
  "conf_10" text COLLATE "pg_catalog"."default",
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_data_auth"."title" IS '权限名称';
COMMENT ON COLUMN "public"."oa_data_auth"."name" IS '权限标识唯一，字母';
COMMENT ON COLUMN "public"."oa_data_auth"."desc" IS '备注描述';
COMMENT ON COLUMN "public"."oa_data_auth"."module" IS '所属模块，唯一，字母';
COMMENT ON COLUMN "public"."oa_data_auth"."uids" IS '权限用户，1,2,3';
COMMENT ON COLUMN "public"."oa_data_auth"."conf_1" IS '配置字段1，可作为预配置内容';
COMMENT ON COLUMN "public"."oa_data_auth"."conf_2" IS '配置字段2，可作为预配置内容';
COMMENT ON COLUMN "public"."oa_data_auth"."conf_3" IS '配置字段3，可作为预配置内容';
COMMENT ON COLUMN "public"."oa_data_auth"."conf_4" IS '配置字段4，可作为预配置内容';
COMMENT ON COLUMN "public"."oa_data_auth"."conf_5" IS '配置字段5，可作为预配置内容';
COMMENT ON COLUMN "public"."oa_data_auth"."conf_6" IS '配置字段6，可作为预配置内容';
COMMENT ON COLUMN "public"."oa_data_auth"."conf_7" IS '配置字段7，可作为预配置内容';
COMMENT ON COLUMN "public"."oa_data_auth"."conf_8" IS '配置字段8，可作为预配置内容';
COMMENT ON COLUMN "public"."oa_data_auth"."conf_9" IS '配置字段9，可作为预配置内容';
COMMENT ON COLUMN "public"."oa_data_auth"."conf_10" IS '配置字段9，可作为预配置内容';
COMMENT ON COLUMN "public"."oa_data_auth"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_data_auth"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_data_auth" IS '数据权限表';

-- ----------------------------
-- Table structure for oa_department
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_department";
CREATE TABLE "public"."oa_department" (
  "id" int8 NOT NULL DEFAULT nextval('oa_department_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pid" int8 NOT NULL DEFAULT '0'::bigint,
  "leader_ids" varchar(500) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "phone" varchar(60) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_department"."title" IS '部门名称';
COMMENT ON COLUMN "public"."oa_department"."pid" IS '上级部门id';
COMMENT ON COLUMN "public"."oa_department"."leader_ids" IS '部门负责人ids';
COMMENT ON COLUMN "public"."oa_department"."phone" IS '部门联系电话';
COMMENT ON COLUMN "public"."oa_department"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_department"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_department"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_department"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_department"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_department" IS '部门组织';

-- ----------------------------
-- Table structure for oa_department_admin
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_department_admin";
CREATE TABLE "public"."oa_department_admin" (
  "id" int8 NOT NULL DEFAULT nextval('oa_department_admin_id_seq'::regclass),
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "department_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_department_admin"."admin_id" IS '员工ID';
COMMENT ON COLUMN "public"."oa_department_admin"."department_id" IS '部门ID';
COMMENT ON COLUMN "public"."oa_department_admin"."create_time" IS '创建时间';
COMMENT ON TABLE "public"."oa_department_admin" IS '次要部门人员关联表';

-- ----------------------------
-- Table structure for oa_department_change
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_department_change";
CREATE TABLE "public"."oa_department_change" (
  "id" int8 NOT NULL DEFAULT nextval('oa_department_change_id_seq'::regclass),
  "uid" int8 NOT NULL DEFAULT '0'::bigint,
  "from_did" int8 NOT NULL DEFAULT '0'::bigint,
  "to_did" int8 NOT NULL DEFAULT '0'::bigint,
  "connect_id" int4 NOT NULL DEFAULT 0,
  "connect_time" int8 NOT NULL DEFAULT '0'::bigint,
  "connect_uids" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "move_time" int8 NOT NULL DEFAULT '0'::bigint,
  "status" int4 NOT NULL DEFAULT 1,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_department_change"."uid" IS '员工ID';
COMMENT ON COLUMN "public"."oa_department_change"."from_did" IS '原部门id';
COMMENT ON COLUMN "public"."oa_department_change"."to_did" IS '调到部门id';
COMMENT ON COLUMN "public"."oa_department_change"."connect_id" IS '资料交接人';
COMMENT ON COLUMN "public"."oa_department_change"."connect_time" IS '资料交接时间';
COMMENT ON COLUMN "public"."oa_department_change"."connect_uids" IS '参与交接人,可多个';
COMMENT ON COLUMN "public"."oa_department_change"."file_ids" IS '档案附件';
COMMENT ON COLUMN "public"."oa_department_change"."move_time" IS '调动时间';
COMMENT ON COLUMN "public"."oa_department_change"."status" IS '状态:1未调动,2已交接调动';
COMMENT ON COLUMN "public"."oa_department_change"."remark" IS '备注信息';
COMMENT ON COLUMN "public"."oa_department_change"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_department_change"."did" IS '创建人所在部门';
COMMENT ON COLUMN "public"."oa_department_change"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_department_change"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_department_change"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_department_change"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_department_change"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_department_change"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_department_change"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_department_change"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_department_change"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_department_change"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_department_change"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_department_change" IS '人事调动申请表';

-- ----------------------------
-- Table structure for oa_disk
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_disk";
CREATE TABLE "public"."oa_disk" (
  "id" int8 NOT NULL DEFAULT nextval('oa_disk_id_seq'::regclass),
  "tenant_id" int8 NOT NULL,
  "pid" int8 NOT NULL DEFAULT '0'::bigint,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "types" int2 NOT NULL DEFAULT '0'::smallint,
  "action_id" int8 NOT NULL DEFAULT '0'::bigint,
  "group_id" int8 NOT NULL DEFAULT '0'::bigint,
  "name" varchar(200) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ext" varchar(200) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_size" int8 NOT NULL DEFAULT '0'::bigint,
  "is_star" int2 NOT NULL DEFAULT '0'::smallint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "clear_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_disk"."pid" IS '所在文件夹目录ID';
COMMENT ON COLUMN "public"."oa_disk"."did" IS '所属部门';
COMMENT ON COLUMN "public"."oa_disk"."types" IS '类型:0文件,1在线文档,2文件夹';
COMMENT ON COLUMN "public"."oa_disk"."action_id" IS '相关联id';
COMMENT ON COLUMN "public"."oa_disk"."group_id" IS '分享空间id';
COMMENT ON COLUMN "public"."oa_disk"."name" IS '文件名称';
COMMENT ON COLUMN "public"."oa_disk"."file_ext" IS '文件后缀名称';
COMMENT ON COLUMN "public"."oa_disk"."file_size" IS '文件大小';
COMMENT ON COLUMN "public"."oa_disk"."is_star" IS '重要与否';
COMMENT ON COLUMN "public"."oa_disk"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_disk"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_disk"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_disk"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_disk"."clear_time" IS '清除时间';
COMMENT ON TABLE "public"."oa_disk" IS '网盘文件表';

-- ----------------------------
-- Table structure for oa_disk_group
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_disk_group";
CREATE TABLE "public"."oa_disk_group" (
  "id" int8 NOT NULL DEFAULT nextval('oa_disk_group_id_seq'::regclass),
  "tenant_id" int8 NOT NULL,
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "director_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "group_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_disk_group"."title" IS '分享空间名称';
COMMENT ON COLUMN "public"."oa_disk_group"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_disk_group"."director_uids" IS '管理人员';
COMMENT ON COLUMN "public"."oa_disk_group"."group_uids" IS '群组成员';
COMMENT ON COLUMN "public"."oa_disk_group"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_disk_group"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_disk_group"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_disk_group" IS '网盘分享空间表';

-- ----------------------------
-- Table structure for oa_edit_log
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_edit_log";
CREATE TABLE "public"."oa_edit_log" (
  "id" int8 NOT NULL DEFAULT nextval('oa_edit_log_id_seq'::regclass),
  "name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "field" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "action_id" int8 NOT NULL DEFAULT '0'::bigint,
  "second_id" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "old_content" text COLLATE "pg_catalog"."default",
  "new_content" text COLLATE "pg_catalog"."default",
  "create_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_edit_log"."name" IS '标识';
COMMENT ON COLUMN "public"."oa_edit_log"."field" IS '字段';
COMMENT ON COLUMN "public"."oa_edit_log"."action_id" IS '关联id';
COMMENT ON COLUMN "public"."oa_edit_log"."second_id" IS '第二关联id';
COMMENT ON COLUMN "public"."oa_edit_log"."admin_id" IS '操作人';
COMMENT ON COLUMN "public"."oa_edit_log"."old_content" IS '修改前的内容';
COMMENT ON COLUMN "public"."oa_edit_log"."new_content" IS '修改后的内容';
COMMENT ON COLUMN "public"."oa_edit_log"."create_time" IS '创建时间';
COMMENT ON TABLE "public"."oa_edit_log" IS '修改记录表';

-- ----------------------------
-- Table structure for oa_enterprise
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_enterprise";
CREATE TABLE "public"."oa_enterprise" (
  "id" int8 NOT NULL DEFAULT nextval('oa_enterprise_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "city" varchar(60) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "bank" varchar(60) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "bank_sn" varchar(60) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "tax_num" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "phone" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "address" varchar(200) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "remark" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_enterprise"."title" IS '企业名称';
COMMENT ON COLUMN "public"."oa_enterprise"."city" IS '所在城市';
COMMENT ON COLUMN "public"."oa_enterprise"."bank" IS '开户银行';
COMMENT ON COLUMN "public"."oa_enterprise"."bank_sn" IS '银行帐号';
COMMENT ON COLUMN "public"."oa_enterprise"."tax_num" IS '纳税人识别号';
COMMENT ON COLUMN "public"."oa_enterprise"."phone" IS '开票电话';
COMMENT ON COLUMN "public"."oa_enterprise"."address" IS '开票地址';
COMMENT ON COLUMN "public"."oa_enterprise"."remark" IS '备注说明';
COMMENT ON COLUMN "public"."oa_enterprise"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_enterprise"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_enterprise"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_enterprise" IS '企业主体';

-- ----------------------------
-- Table structure for oa_expense
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_expense";
CREATE TABLE "public"."oa_expense" (
  "id" int8 NOT NULL DEFAULT nextval('oa_expense_id_seq'::regclass),
  "subject_id" int4 NOT NULL DEFAULT 0,
  "code" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "income_month" bigint NOT NULL DEFAULT 0,
  "expense_time" bigint NOT NULL DEFAULT 0,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "loan_id" int8 NOT NULL DEFAULT '0'::bigint,
  "balance_cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "pay_amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "project_id" int8 NOT NULL DEFAULT '0'::bigint,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pay_status" int2 NOT NULL DEFAULT '0'::smallint,
  "pay_admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "pay_time" bigint NOT NULL DEFAULT 0,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_expense"."subject_id" IS '报销企业主体';
COMMENT ON COLUMN "public"."oa_expense"."code" IS '报销编码';
COMMENT ON COLUMN "public"."oa_expense"."cost" IS '报销总金额';
COMMENT ON COLUMN "public"."oa_expense"."income_month" IS '入账月份';
COMMENT ON COLUMN "public"."oa_expense"."expense_time" IS '原始单据日期';
COMMENT ON COLUMN "public"."oa_expense"."admin_id" IS '报销人';
COMMENT ON COLUMN "public"."oa_expense"."did" IS '报销部门ID';
COMMENT ON COLUMN "public"."oa_expense"."loan_id" IS '关联借支ID';
COMMENT ON COLUMN "public"."oa_expense"."balance_cost" IS '冲账金额';
COMMENT ON COLUMN "public"."oa_expense"."pay_amount" IS '需打款金额';
COMMENT ON COLUMN "public"."oa_expense"."project_id" IS '关联项目ID';
COMMENT ON COLUMN "public"."oa_expense"."file_ids" IS '附件ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_expense"."pay_status" IS '打款状态 0待打款,1已打款';
COMMENT ON COLUMN "public"."oa_expense"."pay_admin_id" IS '打款人ID';
COMMENT ON COLUMN "public"."oa_expense"."pay_time" IS '最后打款时间';
COMMENT ON COLUMN "public"."oa_expense"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_expense"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_expense"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_expense"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_expense"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_expense"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_expense"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_expense"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_expense"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_expense"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_expense"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_expense"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_expense"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_expense" IS '报销表';

-- ----------------------------
-- Table structure for oa_expense_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_expense_cate";
CREATE TABLE "public"."oa_expense_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_expense_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_expense_cate"."title" IS '报销类型名称';
COMMENT ON COLUMN "public"."oa_expense_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_expense_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_expense_cate"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_expense_cate"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_expense_cate" IS '报销类型';

-- ----------------------------
-- Table structure for oa_expense_interfix
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_expense_interfix";
CREATE TABLE "public"."oa_expense_interfix" (
  "id" int8 NOT NULL DEFAULT nextval('oa_expense_interfix_id_seq'::regclass),
  "exid" int8 NOT NULL DEFAULT '0'::bigint,
  "amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "cate_id" int2 DEFAULT '1'::smallint,
  "remarks" text COLLATE "pg_catalog"."default",
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_expense_interfix"."exid" IS '报销ID';
COMMENT ON COLUMN "public"."oa_expense_interfix"."amount" IS '金额';
COMMENT ON COLUMN "public"."oa_expense_interfix"."cate_id" IS '报销类型ID';
COMMENT ON COLUMN "public"."oa_expense_interfix"."remarks" IS '备注';
COMMENT ON COLUMN "public"."oa_expense_interfix"."admin_id" IS '登记人';
COMMENT ON COLUMN "public"."oa_expense_interfix"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_expense_interfix"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_expense_interfix"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_expense_interfix" IS '报销关联数据表';

-- ----------------------------
-- Table structure for oa_file
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_file";
CREATE TABLE "public"."oa_file" (
  "id" int8 NOT NULL DEFAULT nextval('oa_file_id_seq'::regclass),
  "module" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sha1" varchar(60) COLLATE "pg_catalog"."default" NOT NULL,
  "md5" varchar(60) COLLATE "pg_catalog"."default" NOT NULL,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "filename" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "filepath" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "thumbpath" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "filesize" int4 NOT NULL DEFAULT 0,
  "fileext" varchar(10) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "mimetype" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "group_id" int8 NOT NULL DEFAULT '0'::bigint,
  "user_id" int8 NOT NULL DEFAULT '0'::bigint,
  "uploadip" varchar(64) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '0'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int4 NOT NULL,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "audit_time" int8 NOT NULL DEFAULT '0'::bigint,
  "action" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "use" varchar(255) COLLATE "pg_catalog"."default",
  "download" int4 NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_file"."module" IS '所属模块';
COMMENT ON COLUMN "public"."oa_file"."sha1" IS 'sha1';
COMMENT ON COLUMN "public"."oa_file"."md5" IS 'md5';
COMMENT ON COLUMN "public"."oa_file"."name" IS '原始文件名';
COMMENT ON COLUMN "public"."oa_file"."filename" IS '文件名';
COMMENT ON COLUMN "public"."oa_file"."filepath" IS '文件路径+文件名';
COMMENT ON COLUMN "public"."oa_file"."thumbpath" IS '缩略图路径';
COMMENT ON COLUMN "public"."oa_file"."filesize" IS '文件大小';
COMMENT ON COLUMN "public"."oa_file"."fileext" IS '文件后缀';
COMMENT ON COLUMN "public"."oa_file"."mimetype" IS '文件类型';
COMMENT ON COLUMN "public"."oa_file"."group_id" IS '文件分组ID';
COMMENT ON COLUMN "public"."oa_file"."user_id" IS '上传会员ID';
COMMENT ON COLUMN "public"."oa_file"."uploadip" IS '上传IP';
COMMENT ON COLUMN "public"."oa_file"."status" IS '0未审核1已审核-1不通过';
COMMENT ON COLUMN "public"."oa_file"."admin_id" IS '审核者id';
COMMENT ON COLUMN "public"."oa_file"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_file"."audit_time" IS '审核时间';
COMMENT ON COLUMN "public"."oa_file"."action" IS '来源模块功能';
COMMENT ON COLUMN "public"."oa_file"."use" IS '用处';
COMMENT ON COLUMN "public"."oa_file"."download" IS '下载量';
COMMENT ON TABLE "public"."oa_file" IS '文件表';

-- ----------------------------
-- Table structure for oa_file_group
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_file_group";
CREATE TABLE "public"."oa_file_group" (
  "id" int8 NOT NULL DEFAULT nextval('oa_file_group_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_file_group"."title" IS '分组名';
COMMENT ON COLUMN "public"."oa_file_group"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_file_group"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_file_group"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_file_group"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_file_group" IS '文件分组表';

-- ----------------------------
-- Table structure for oa_flow
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_flow";
CREATE TABLE "public"."oa_flow" (
  "id" int4 NOT NULL DEFAULT nextval('oa_flow_id_seq'::regclass),
  "title" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cate_id" int2 NOT NULL DEFAULT '0'::smallint,
  "check_type" int2 NOT NULL,
  "department_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "flow_list" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "remark" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "admin_id" int4 NOT NULL,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_flow"."title" IS '审批流程名称';
COMMENT ON COLUMN "public"."oa_flow"."cate_id" IS '关联审批类型id';
COMMENT ON COLUMN "public"."oa_flow"."check_type" IS '1自由审批流,2固定审批流,3固定可回退的审批流,4固定条件审批流';
COMMENT ON COLUMN "public"."oa_flow"."department_ids" IS '应用部门ID（0为全部）1,2,3';
COMMENT ON COLUMN "public"."oa_flow"."copy_uids" IS '抄送人ID';
COMMENT ON COLUMN "public"."oa_flow"."flow_list" IS '流程数据序列化';
COMMENT ON COLUMN "public"."oa_flow"."status" IS '状态 1启用，0禁用';
COMMENT ON COLUMN "public"."oa_flow"."remark" IS '流程说明';
COMMENT ON COLUMN "public"."oa_flow"."admin_id" IS '创建人ID';
COMMENT ON COLUMN "public"."oa_flow"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_flow"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_flow"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_flow" IS '审批流程表';

-- ----------------------------
-- Table structure for oa_flow_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_flow_cate";
CREATE TABLE "public"."oa_flow_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_flow_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
  "module_id" int4 NOT NULL DEFAULT 0,
  "check_table" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "icon" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "department_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "is_copy" int4 NOT NULL DEFAULT 1,
  "is_file" int4 NOT NULL DEFAULT 0,
  "is_export" int4 NOT NULL DEFAULT 0,
  "is_back" int4 NOT NULL DEFAULT 1,
  "is_reversed" int4 NOT NULL DEFAULT 0,
  "form" int2 NOT NULL DEFAULT '1'::smallint,
  "add_url" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "view_url" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "form_id" int8 NOT NULL DEFAULT '0'::bigint,
  "is_list" int2 NOT NULL DEFAULT '1'::smallint,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "template_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_flow_cate"."title" IS '审批类型名称';
COMMENT ON COLUMN "public"."oa_flow_cate"."name" IS '审批类型标识,唯一';
COMMENT ON COLUMN "public"."oa_flow_cate"."module_id" IS '关联审批模块id';
COMMENT ON COLUMN "public"."oa_flow_cate"."check_table" IS '关联数据库表名';
COMMENT ON COLUMN "public"."oa_flow_cate"."icon" IS '图标';
COMMENT ON COLUMN "public"."oa_flow_cate"."department_ids" IS '应用部门ID（空为全部）1,2,3';
COMMENT ON COLUMN "public"."oa_flow_cate"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_flow_cate"."is_copy" IS '是否支持抄送人';
COMMENT ON COLUMN "public"."oa_flow_cate"."is_file" IS '审批过程是否支持上传附件';
COMMENT ON COLUMN "public"."oa_flow_cate"."is_export" IS '审批通过后是否支持导出PDF打印';
COMMENT ON COLUMN "public"."oa_flow_cate"."is_back" IS '是否支持撤回';
COMMENT ON COLUMN "public"."oa_flow_cate"."is_reversed" IS '是否支持反确认';
COMMENT ON COLUMN "public"."oa_flow_cate"."form" IS '预设字段，表单模式：1固定表单,2自定义表单';
COMMENT ON COLUMN "public"."oa_flow_cate"."add_url" IS '新建链接：固定表单模式必填';
COMMENT ON COLUMN "public"."oa_flow_cate"."view_url" IS '查看链接：固定表单模式必填';
COMMENT ON COLUMN "public"."oa_flow_cate"."form_id" IS '表单id：自定义表单模式必填';
COMMENT ON COLUMN "public"."oa_flow_cate"."is_list" IS '是否列表页显示：0不显示 1显示';
COMMENT ON COLUMN "public"."oa_flow_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_flow_cate"."template_id" IS '审批消息模板id';
COMMENT ON COLUMN "public"."oa_flow_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_flow_cate"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_flow_cate" IS '审批类型';

-- ----------------------------
-- Table structure for oa_flow_module
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_flow_module";
CREATE TABLE "public"."oa_flow_module" (
  "id" int8 NOT NULL DEFAULT nextval('oa_flow_module_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "icon" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "department_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_flow_module"."title" IS '审批模块名称';
COMMENT ON COLUMN "public"."oa_flow_module"."icon" IS '预设字段，图标';
COMMENT ON COLUMN "public"."oa_flow_module"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_flow_module"."department_ids" IS '应用部门ID（空为全部）1,2,3';
COMMENT ON COLUMN "public"."oa_flow_module"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_flow_module"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_flow_module"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_flow_module" IS '审批模块';

-- ----------------------------
-- Table structure for oa_flow_record
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_flow_record";
CREATE TABLE "public"."oa_flow_record" (
  "id" int4 NOT NULL DEFAULT nextval('oa_flow_record_id_seq'::regclass),
  "action_id" int4 NOT NULL DEFAULT 0,
  "check_table" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '审批数据表'::character varying,
  "flow_id" int4 NOT NULL,
  "step_id" int4 NOT NULL DEFAULT 0,
  "check_files" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_uid" int4 NOT NULL DEFAULT 0,
  "check_time" int8 NOT NULL,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "content" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_flow_record"."action_id" IS '审批内容ID';
COMMENT ON COLUMN "public"."oa_flow_record"."flow_id" IS '审批模版流程id';
COMMENT ON COLUMN "public"."oa_flow_record"."step_id" IS '审批步骤ID';
COMMENT ON COLUMN "public"."oa_flow_record"."check_files" IS '审批附件';
COMMENT ON COLUMN "public"."oa_flow_record"."check_uid" IS '审批人ID';
COMMENT ON COLUMN "public"."oa_flow_record"."check_time" IS '审批时间';
COMMENT ON COLUMN "public"."oa_flow_record"."check_status" IS '审批状态:0发起,1通过,2拒绝,3撤销';
COMMENT ON COLUMN "public"."oa_flow_record"."content" IS '审批意见';
COMMENT ON COLUMN "public"."oa_flow_record"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_flow_record" IS '审批记录表';

-- ----------------------------
-- Table structure for oa_flow_step
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_flow_step";
CREATE TABLE "public"."oa_flow_step" (
  "id" int4 NOT NULL DEFAULT nextval('oa_flow_step_id_seq'::regclass),
  "flow_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "action_id" int4 NOT NULL,
  "flow_id" int4 NOT NULL,
  "check_role" int2 NOT NULL DEFAULT '0'::smallint,
  "check_position_id" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_types" int2 NOT NULL DEFAULT '1'::smallint,
  "sort" int2 NOT NULL DEFAULT '0'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_flow_step"."flow_name" IS '流程步骤名称';
COMMENT ON COLUMN "public"."oa_flow_step"."action_id" IS '审批内容ID';
COMMENT ON COLUMN "public"."oa_flow_step"."flow_id" IS '审批流程id';
COMMENT ON COLUMN "public"."oa_flow_step"."check_role" IS '审批角色:0自由指定,1当前部门负责人,2上一级部门负责人,3指定职位,4指定用户,5可回退审批';
COMMENT ON COLUMN "public"."oa_flow_step"."check_position_id" IS '审批角色id';
COMMENT ON COLUMN "public"."oa_flow_step"."check_uids" IS '审批人ids(1,2,3)';
COMMENT ON COLUMN "public"."oa_flow_step"."check_types" IS '审批方式:1会签2或签';
COMMENT ON COLUMN "public"."oa_flow_step"."sort" IS '排序ID';
COMMENT ON COLUMN "public"."oa_flow_step"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_flow_step"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_flow_step" IS '审批步骤表';

-- ----------------------------
-- Table structure for oa_hr_cost
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_hr_cost";
CREATE TABLE "public"."oa_hr_cost" (
  "id" int4 NOT NULL DEFAULT nextval('oa_hr_cost_id_seq'::regclass),
  "stat_month" char(7) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::bpchar,
  "employee_status" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "city_id" int4 NOT NULL DEFAULT 0,
  "city_name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "org_id" int4 NOT NULL DEFAULT 0,
  "org_name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "employee_name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "id_card" varchar(32) COLLATE "pg_catalog"."default" NOT NULL,
  "entry_date" int8 NOT NULL DEFAULT '0'::bigint,
  "entry_record_date" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "project_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "contract_salary" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "salary_ratio" numeric(5,2) NOT NULL DEFAULT 1.00,
  "base_salary" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "performance_salary" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "post_salary" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "attendance_days" numeric(10,2) NOT NULL DEFAULT 0.00,
  "customer_fee_tax_included" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "computer_subsidy" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "meal_subsidy" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "bonus" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "subsidy" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "deduction" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "other_deduction" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "gross_salary" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "pension_personal" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "medical_personal" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "unemployment_personal" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "social_personal_total" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "housing_fund_personal" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "taxable_salary" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "income_tax" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "bank_pay_amount" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "pension_company" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "unemployment_company" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "injury_company" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "medical_maternity_company" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "social_company_total" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "housing_fund_company" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "social_total" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "housing_fund_total" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "company_total_cost" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "social_base" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "housing_fund_base" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "tax_excluded_revenue" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "gross_profit" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "tax_declaration_amount" numeric(18,6) NOT NULL DEFAULT 0.000000,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_hr_cost"."id" IS '主键ID';
COMMENT ON COLUMN "public"."oa_hr_cost"."stat_month" IS '月份 YYYY-MM';
COMMENT ON COLUMN "public"."oa_hr_cost"."employee_status" IS '员工状态';
COMMENT ON COLUMN "public"."oa_hr_cost"."city_id" IS '城市ID，关联 oa_area.id';
COMMENT ON COLUMN "public"."oa_hr_cost"."city_name" IS '城市名称快照';
COMMENT ON COLUMN "public"."oa_hr_cost"."org_id" IS '组织架构ID，关联 sys_dept.dept_id';
COMMENT ON COLUMN "public"."oa_hr_cost"."org_name" IS '组织架构名称快照';
COMMENT ON COLUMN "public"."oa_hr_cost"."employee_name" IS '姓名';
COMMENT ON COLUMN "public"."oa_hr_cost"."id_card" IS '身份证号码';
COMMENT ON COLUMN "public"."oa_hr_cost"."entry_date" IS '入职日期（秒）';
COMMENT ON COLUMN "public"."oa_hr_cost"."entry_record_date" IS '入职记录（新入职/重新入职）';
COMMENT ON COLUMN "public"."oa_hr_cost"."project_name" IS '目前所在项目';
COMMENT ON COLUMN "public"."oa_hr_cost"."contract_salary" IS '合同工资';
COMMENT ON COLUMN "public"."oa_hr_cost"."salary_ratio" IS '100%or80%';
COMMENT ON COLUMN "public"."oa_hr_cost"."base_salary" IS '基本工资';
COMMENT ON COLUMN "public"."oa_hr_cost"."performance_salary" IS '绩效工资';
COMMENT ON COLUMN "public"."oa_hr_cost"."post_salary" IS '岗位工资';
COMMENT ON COLUMN "public"."oa_hr_cost"."attendance_days" IS '考勤（天）';
COMMENT ON COLUMN "public"."oa_hr_cost"."customer_fee_tax_included" IS '客户费用单（含税）';
COMMENT ON COLUMN "public"."oa_hr_cost"."computer_subsidy" IS '电脑补助（加）';
COMMENT ON COLUMN "public"."oa_hr_cost"."meal_subsidy" IS '工作日餐补（加）';
COMMENT ON COLUMN "public"."oa_hr_cost"."bonus" IS '奖金（加）';
COMMENT ON COLUMN "public"."oa_hr_cost"."subsidy" IS '补助（加）';
COMMENT ON COLUMN "public"."oa_hr_cost"."deduction" IS '扣款（减）';
COMMENT ON COLUMN "public"."oa_hr_cost"."other_deduction" IS '其他扣款（减）';
COMMENT ON COLUMN "public"."oa_hr_cost"."gross_salary" IS '未扣五险一金薪资总额（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."pension_personal" IS '养老个人部分';
COMMENT ON COLUMN "public"."oa_hr_cost"."medical_personal" IS '医疗个人部分';
COMMENT ON COLUMN "public"."oa_hr_cost"."unemployment_personal" IS '失业个人部分';
COMMENT ON COLUMN "public"."oa_hr_cost"."social_personal_total" IS '社保个人合计（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."housing_fund_personal" IS '公积金个人部分';
COMMENT ON COLUMN "public"."oa_hr_cost"."taxable_salary" IS '扣除五险一金税前工资（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."income_tax" IS '个税代扣代缴';
COMMENT ON COLUMN "public"."oa_hr_cost"."bank_pay_amount" IS '银行实际支付金额（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."pension_company" IS '养老单位部分';
COMMENT ON COLUMN "public"."oa_hr_cost"."unemployment_company" IS '失业单位部分';
COMMENT ON COLUMN "public"."oa_hr_cost"."injury_company" IS '工伤单位部分';
COMMENT ON COLUMN "public"."oa_hr_cost"."medical_maternity_company" IS '（医疗+生育）单位部分';
COMMENT ON COLUMN "public"."oa_hr_cost"."social_company_total" IS '社保单位合计（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."housing_fund_company" IS '公积金单位部分';
COMMENT ON COLUMN "public"."oa_hr_cost"."social_total" IS '社保总合计（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."housing_fund_total" IS '公积金总合计（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."company_total_cost" IS '企业总成本（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."social_base" IS '社保基数';
COMMENT ON COLUMN "public"."oa_hr_cost"."housing_fund_base" IS '公积金基数';
COMMENT ON COLUMN "public"."oa_hr_cost"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_hr_cost"."tax_excluded_revenue" IS '不含税收入（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."gross_profit" IS '毛利（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."tax_declaration_amount" IS '个税申报金额（计算）';
COMMENT ON COLUMN "public"."oa_hr_cost"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_hr_cost"."create_time" IS '创建时间（秒）';
COMMENT ON COLUMN "public"."oa_hr_cost"."update_time" IS '更新时间（秒）';
COMMENT ON COLUMN "public"."oa_hr_cost"."delete_time" IS '删除时间（秒）';
COMMENT ON COLUMN "public"."oa_hr_cost"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_hr_cost" IS '人力总成本明细表';

-- ----------------------------
-- Table structure for oa_industry
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_industry";
CREATE TABLE "public"."oa_industry" (
  "id" int8 NOT NULL DEFAULT nextval('oa_industry_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_industry"."title" IS '行业名称';
COMMENT ON COLUMN "public"."oa_industry"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_industry"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_industry"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_industry" IS '行业';

-- ----------------------------
-- Table structure for oa_invoice
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_invoice";
CREATE TABLE "public"."oa_invoice" (
  "id" int8 NOT NULL DEFAULT nextval('oa_invoice_id_seq'::regclass),
  "code" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "customer_id" int8 NOT NULL DEFAULT '0'::bigint,
  "contract_id" int8 NOT NULL DEFAULT '0'::bigint,
  "project_id" int8 NOT NULL DEFAULT '0'::bigint,
  "amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "open_status" int2 DEFAULT '0'::smallint,
  "open_admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "open_time" bigint NOT NULL DEFAULT 0,
  "delivery" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "types" int2 DEFAULT '0'::smallint,
  "invoice_type" int2 DEFAULT '0'::smallint,
  "invoice_subject" int8 NOT NULL DEFAULT '0'::bigint,
  "invoice_title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_tax" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_phone" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_address" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_bank" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_account" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_banking" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "other_file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "remark" text COLLATE "pg_catalog"."default",
  "enter_amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "enter_status" int2 DEFAULT '0'::smallint,
  "enter_time" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_invoice"."code" IS '发票号码';
COMMENT ON COLUMN "public"."oa_invoice"."customer_id" IS '关联客户ID';
COMMENT ON COLUMN "public"."oa_invoice"."contract_id" IS '关联合同协议ID';
COMMENT ON COLUMN "public"."oa_invoice"."project_id" IS '关联项目ID';
COMMENT ON COLUMN "public"."oa_invoice"."amount" IS '发票金额';
COMMENT ON COLUMN "public"."oa_invoice"."did" IS '发票申请部门';
COMMENT ON COLUMN "public"."oa_invoice"."admin_id" IS '发票申请人';
COMMENT ON COLUMN "public"."oa_invoice"."open_status" IS '开票状态：0未开票 1已开票 2已作废';
COMMENT ON COLUMN "public"."oa_invoice"."open_admin_id" IS '发票开具人';
COMMENT ON COLUMN "public"."oa_invoice"."open_time" IS '发票开具时间';
COMMENT ON COLUMN "public"."oa_invoice"."delivery" IS '快递单号';
COMMENT ON COLUMN "public"."oa_invoice"."types" IS '抬头类型：1企业2个人';
COMMENT ON COLUMN "public"."oa_invoice"."invoice_type" IS '发票类型：1增值税专用发票,2普通发票,3专用发票';
COMMENT ON COLUMN "public"."oa_invoice"."invoice_subject" IS '关联发票主体ID';
COMMENT ON COLUMN "public"."oa_invoice"."invoice_title" IS '开票抬头';
COMMENT ON COLUMN "public"."oa_invoice"."invoice_tax" IS '纳税人识别号';
COMMENT ON COLUMN "public"."oa_invoice"."invoice_phone" IS '电话号码';
COMMENT ON COLUMN "public"."oa_invoice"."invoice_address" IS '地址';
COMMENT ON COLUMN "public"."oa_invoice"."invoice_bank" IS '开户银行';
COMMENT ON COLUMN "public"."oa_invoice"."invoice_account" IS '银行账号';
COMMENT ON COLUMN "public"."oa_invoice"."invoice_banking" IS '银行营业网点';
COMMENT ON COLUMN "public"."oa_invoice"."file_ids" IS '附件ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_invoice"."other_file_ids" IS '其他附件ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_invoice"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_invoice"."enter_amount" IS '已到账金额';
COMMENT ON COLUMN "public"."oa_invoice"."enter_status" IS '回款状态：0未回款 1部分回款 2全部回款';
COMMENT ON COLUMN "public"."oa_invoice"."enter_time" IS '最新回款时间';
COMMENT ON COLUMN "public"."oa_invoice"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_invoice"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_invoice"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_invoice"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_invoice"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_invoice"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_invoice"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_invoice"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_invoice"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_invoice"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_invoice"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_invoice"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_invoice" IS '发票表';

-- ----------------------------
-- Table structure for oa_invoice_income
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_invoice_income";
CREATE TABLE "public"."oa_invoice_income" (
  "id" int8 NOT NULL DEFAULT nextval('oa_invoice_income_id_seq'::regclass),
  "invoice_id" int8 NOT NULL DEFAULT '0'::bigint,
  "amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "enter_time" int8 NOT NULL DEFAULT '0'::bigint,
  "remarks" text COLLATE "pg_catalog"."default",
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_invoice_income"."invoice_id" IS '发票ID';
COMMENT ON COLUMN "public"."oa_invoice_income"."amount" IS '到账金额';
COMMENT ON COLUMN "public"."oa_invoice_income"."admin_id" IS '到账登记人';
COMMENT ON COLUMN "public"."oa_invoice_income"."enter_time" IS '到账时间';
COMMENT ON COLUMN "public"."oa_invoice_income"."remarks" IS '备注';
COMMENT ON COLUMN "public"."oa_invoice_income"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_invoice_income"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_invoice_income"."status" IS '状态：-1删除 0禁用 1正常 6作废';
COMMENT ON COLUMN "public"."oa_invoice_income"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_invoice_income" IS '发票到账记录表';

-- ----------------------------
-- Table structure for oa_labor_contract
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_labor_contract";
CREATE TABLE "public"."oa_labor_contract" (
  "id" int8 NOT NULL DEFAULT nextval('oa_labor_contract_id_seq'::regclass),
  "renewal_pid" int8 NOT NULL DEFAULT '0'::bigint,
  "change_pid" int8 NOT NULL DEFAULT '0'::bigint,
  "uid" int8 NOT NULL DEFAULT '0'::bigint,
  "cate" int4 NOT NULL DEFAULT 1,
  "types" int4 NOT NULL DEFAULT 1,
  "enterprise_id" int8 NOT NULL DEFAULT '0'::bigint,
  "properties" int4 NOT NULL DEFAULT 1,
  "code" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sign_time" bigint NOT NULL DEFAULT 0,
  "start_time" bigint NOT NULL DEFAULT 0,
  "end_time" bigint NOT NULL DEFAULT 0,
  "secure_time" bigint NOT NULL DEFAULT 0,
  "trial_months" int4 NOT NULL DEFAULT 0,
  "trial_end_time" bigint NOT NULL DEFAULT 0,
  "trial_salary" numeric(15,2) NOT NULL DEFAULT 0.00,
  "worker_salary" numeric(15,2) NOT NULL DEFAULT 0.00,
  "status" int4 NOT NULL DEFAULT 1,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "remark" text COLLATE "pg_catalog"."default",
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0,
  "delete_time" bigint NOT NULL DEFAULT 0,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_labor_contract"."renewal_pid" IS '续签母合同';
COMMENT ON COLUMN "public"."oa_labor_contract"."change_pid" IS '变更母合同';
COMMENT ON COLUMN "public"."oa_labor_contract"."uid" IS '员工ID';
COMMENT ON COLUMN "public"."oa_labor_contract"."cate" IS '合同类别:1劳动合同,2劳务合同,3保密协议';
COMMENT ON COLUMN "public"."oa_labor_contract"."types" IS '合同类型:1新签合同,2续签合同,2变更合同';
COMMENT ON COLUMN "public"."oa_labor_contract"."enterprise_id" IS '关联企业主体ID';
COMMENT ON COLUMN "public"."oa_labor_contract"."properties" IS '合同属性:1初级职称,2中级职称,3高级职称';
COMMENT ON COLUMN "public"."oa_labor_contract"."code" IS '合同编号';
COMMENT ON COLUMN "public"."oa_labor_contract"."title" IS '合同名称';
COMMENT ON COLUMN "public"."oa_labor_contract"."sign_time" IS '签订时间';
COMMENT ON COLUMN "public"."oa_labor_contract"."start_time" IS '生效时间';
COMMENT ON COLUMN "public"."oa_labor_contract"."end_time" IS '失效时间';
COMMENT ON COLUMN "public"."oa_labor_contract"."secure_time" IS '解除时间';
COMMENT ON COLUMN "public"."oa_labor_contract"."trial_months" IS '试用月数';
COMMENT ON COLUMN "public"."oa_labor_contract"."trial_end_time" IS '试用结束时间';
COMMENT ON COLUMN "public"."oa_labor_contract"."trial_salary" IS '试用工资';
COMMENT ON COLUMN "public"."oa_labor_contract"."worker_salary" IS '转正工资';
COMMENT ON COLUMN "public"."oa_labor_contract"."status" IS '合同状态:1正常,2已到期,3已解除';
COMMENT ON COLUMN "public"."oa_labor_contract"."file_ids" IS '附件';
COMMENT ON COLUMN "public"."oa_labor_contract"."remark" IS '备注说明';
COMMENT ON COLUMN "public"."oa_labor_contract"."admin_id" IS '创建人ID';
COMMENT ON COLUMN "public"."oa_labor_contract"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_labor_contract"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_labor_contract"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_labor_contract"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_labor_contract" IS '员工合同表';

-- ----------------------------
-- Table structure for oa_leaves
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_leaves";
CREATE TABLE "public"."oa_leaves" (
  "id" int4 NOT NULL DEFAULT nextval('oa_leaves_id_seq'::regclass),
  "types" int4 NOT NULL DEFAULT 0,
  "start_date" int8 NOT NULL DEFAULT '0'::bigint,
  "end_date" int8 NOT NULL DEFAULT '0'::bigint,
  "start_span" int4 NOT NULL DEFAULT 0,
  "end_span" int4 NOT NULL DEFAULT 0,
  "duration" numeric(10,1) NOT NULL DEFAULT 0.0,
  "reason" text COLLATE "pg_catalog"."default" NOT NULL,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "admin_id" int4 NOT NULL,
  "did" int4 NOT NULL,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_leaves"."types" IS '请假类型:1事假,2年假,3调休假,4病假,5婚假,6丧假,7产假,8陪产假,9其他';
COMMENT ON COLUMN "public"."oa_leaves"."start_date" IS '开始日期';
COMMENT ON COLUMN "public"."oa_leaves"."end_date" IS '结束日期';
COMMENT ON COLUMN "public"."oa_leaves"."start_span" IS '时间段:1上午,2下午';
COMMENT ON COLUMN "public"."oa_leaves"."end_span" IS '时间段:1上午,2下午';
COMMENT ON COLUMN "public"."oa_leaves"."duration" IS '时长(工作日)';
COMMENT ON COLUMN "public"."oa_leaves"."reason" IS '请假原因';
COMMENT ON COLUMN "public"."oa_leaves"."file_ids" IS '附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_leaves"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_leaves"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_leaves"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_leaves"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_leaves"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_leaves"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_leaves"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_leaves"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_leaves"."admin_id" IS '创建人ID';
COMMENT ON COLUMN "public"."oa_leaves"."did" IS '创建人部门ID';
COMMENT ON COLUMN "public"."oa_leaves"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_leaves"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_leaves"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_leaves"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_leaves" IS '请假表';

-- ----------------------------
-- Table structure for oa_links
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_links";
CREATE TABLE "public"."oa_links" (
  "id" int8 NOT NULL DEFAULT nextval('oa_links_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "logo" int4 NOT NULL DEFAULT 0,
  "url" varchar(255) COLLATE "pg_catalog"."default",
  "target" int4 NOT NULL DEFAULT 1,
  "sort" int4 NOT NULL DEFAULT 0,
  "create_time" int4 NOT NULL DEFAULT 0,
  "update_time" int4 NOT NULL DEFAULT 0,
  "delete_time" int4 NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_links"."title" IS '小工具名称';
COMMENT ON COLUMN "public"."oa_links"."logo" IS 'logo';
COMMENT ON COLUMN "public"."oa_links"."url" IS '链接';
COMMENT ON COLUMN "public"."oa_links"."target" IS '是否新窗口打开，1是,0否';
COMMENT ON COLUMN "public"."oa_links"."sort" IS '排序';
COMMENT ON TABLE "public"."oa_links" IS '办公工具';

-- ----------------------------
-- Table structure for oa_loan
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_loan";
CREATE TABLE "public"."oa_loan" (
  "id" int8 NOT NULL DEFAULT nextval('oa_loan_id_seq'::regclass),
  "subject_id" int4 NOT NULL DEFAULT 0,
  "code" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "title" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "types" int2 NOT NULL DEFAULT '1'::smallint,
  "loan_time" bigint NOT NULL DEFAULT 0,
  "plan_time" bigint NOT NULL DEFAULT 0,
  "content" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "balance_cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "balance_status" int2 NOT NULL DEFAULT '0'::smallint,
  "project_id" int8 NOT NULL DEFAULT '0'::bigint,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pay_status" int2 NOT NULL DEFAULT '0'::smallint,
  "pay_admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "pay_time" bigint NOT NULL DEFAULT 0,
  "back_status" int2 NOT NULL DEFAULT '0'::smallint,
  "back_admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "back_time" bigint NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_loan"."subject_id" IS '借支企业主体';
COMMENT ON COLUMN "public"."oa_loan"."code" IS '借支编码';
COMMENT ON COLUMN "public"."oa_loan"."title" IS '借款主题';
COMMENT ON COLUMN "public"."oa_loan"."cost" IS '借支金额';
COMMENT ON COLUMN "public"."oa_loan"."types" IS '借支类型：1日常备用金,2项目预支款';
COMMENT ON COLUMN "public"."oa_loan"."loan_time" IS '预期借支日期';
COMMENT ON COLUMN "public"."oa_loan"."plan_time" IS '预计还款日期';
COMMENT ON COLUMN "public"."oa_loan"."content" IS '借支理由';
COMMENT ON COLUMN "public"."oa_loan"."admin_id" IS '借支人';
COMMENT ON COLUMN "public"."oa_loan"."did" IS '借支部门ID';
COMMENT ON COLUMN "public"."oa_loan"."balance_cost" IS '已冲账金额';
COMMENT ON COLUMN "public"."oa_loan"."balance_status" IS '冲账状态 0待冲账,1部分冲账,2已冲账';
COMMENT ON COLUMN "public"."oa_loan"."project_id" IS '关联项目ID';
COMMENT ON COLUMN "public"."oa_loan"."file_ids" IS '附件ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_loan"."pay_status" IS '打款状态 0待打款,1已打款';
COMMENT ON COLUMN "public"."oa_loan"."pay_admin_id" IS '打款人ID';
COMMENT ON COLUMN "public"."oa_loan"."pay_time" IS '最后打款时间';
COMMENT ON COLUMN "public"."oa_loan"."back_status" IS '还款状态 0待还款,1已还款';
COMMENT ON COLUMN "public"."oa_loan"."back_admin_id" IS '还款操作人ID';
COMMENT ON COLUMN "public"."oa_loan"."back_time" IS '最后还款时间';
COMMENT ON COLUMN "public"."oa_loan"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_loan"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_loan"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_loan"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_loan"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_loan"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_loan"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_loan"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_loan"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_loan"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_loan"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_loan"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_loan" IS '借支表';

-- ----------------------------
-- Table structure for oa_meeting_order
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_meeting_order";
CREATE TABLE "public"."oa_meeting_order" (
  "id" int8 NOT NULL DEFAULT nextval('oa_meeting_order_id_seq'::regclass),
  "title" varchar(225) COLLATE "pg_catalog"."default",
  "start_date" int4 NOT NULL DEFAULT 0,
  "end_date" int4 NOT NULL DEFAULT 0,
  "requirements" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "room_id" int4 NOT NULL DEFAULT 0,
  "num" int4 NOT NULL DEFAULT 0,
  "remark" varchar(225) COLLATE "pg_catalog"."default",
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "join_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "anchor_id" int4 NOT NULL DEFAULT 0,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "did" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_meeting_order"."title" IS '会议主题';
COMMENT ON COLUMN "public"."oa_meeting_order"."start_date" IS '会议开始时间';
COMMENT ON COLUMN "public"."oa_meeting_order"."end_date" IS '会议结束时间';
COMMENT ON COLUMN "public"."oa_meeting_order"."requirements" IS '会议需求';
COMMENT ON COLUMN "public"."oa_meeting_order"."room_id" IS '会议室';
COMMENT ON COLUMN "public"."oa_meeting_order"."num" IS '人数';
COMMENT ON COLUMN "public"."oa_meeting_order"."remark" IS '备注信息';
COMMENT ON COLUMN "public"."oa_meeting_order"."file_ids" IS '相关附件';
COMMENT ON COLUMN "public"."oa_meeting_order"."join_uids" IS '与会人员';
COMMENT ON COLUMN "public"."oa_meeting_order"."anchor_id" IS '主持人id';
COMMENT ON COLUMN "public"."oa_meeting_order"."admin_id" IS '发布人id';
COMMENT ON COLUMN "public"."oa_meeting_order"."did" IS '主办部门';
COMMENT ON COLUMN "public"."oa_meeting_order"."create_time" IS '申请时间';
COMMENT ON COLUMN "public"."oa_meeting_order"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_meeting_order"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_meeting_order"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_meeting_order"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_meeting_order"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_meeting_order"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_meeting_order"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_meeting_order"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_meeting_order"."update_time" IS '更新信息时间';
COMMENT ON COLUMN "public"."oa_meeting_order"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_meeting_order" IS '会议室预定';

-- ----------------------------
-- Table structure for oa_meeting_records
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_meeting_records";
CREATE TABLE "public"."oa_meeting_records" (
  "id" int8 NOT NULL DEFAULT nextval('oa_meeting_records_id_seq'::regclass),
  "title" varchar(225) COLLATE "pg_catalog"."default",
  "meeting_date" int4 NOT NULL DEFAULT 0,
  "room_id" int4 NOT NULL DEFAULT 0,
  "did" int4 NOT NULL DEFAULT 0,
  "content" text COLLATE "pg_catalog"."default" NOT NULL,
  "plans" text COLLATE "pg_catalog"."default" NOT NULL,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "join_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sign_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "share_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "anchor_id" int4 NOT NULL DEFAULT 0,
  "recorder_id" int4 NOT NULL DEFAULT 0,
  "remarks" text COLLATE "pg_catalog"."default" NOT NULL,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_meeting_records"."title" IS '会议主题';
COMMENT ON COLUMN "public"."oa_meeting_records"."meeting_date" IS '会议时间';
COMMENT ON COLUMN "public"."oa_meeting_records"."room_id" IS '会议室';
COMMENT ON COLUMN "public"."oa_meeting_records"."did" IS '主办部门';
COMMENT ON COLUMN "public"."oa_meeting_records"."content" IS '会议内容';
COMMENT ON COLUMN "public"."oa_meeting_records"."plans" IS '下一步实施计划';
COMMENT ON COLUMN "public"."oa_meeting_records"."file_ids" IS '相关附件';
COMMENT ON COLUMN "public"."oa_meeting_records"."join_uids" IS '与会人员';
COMMENT ON COLUMN "public"."oa_meeting_records"."sign_uids" IS '签到人员';
COMMENT ON COLUMN "public"."oa_meeting_records"."share_uids" IS '共享给谁';
COMMENT ON COLUMN "public"."oa_meeting_records"."anchor_id" IS '主持人id';
COMMENT ON COLUMN "public"."oa_meeting_records"."recorder_id" IS '记录人id';
COMMENT ON COLUMN "public"."oa_meeting_records"."remarks" IS '备注内容';
COMMENT ON COLUMN "public"."oa_meeting_records"."admin_id" IS '发布人id';
COMMENT ON TABLE "public"."oa_meeting_records" IS '会议纪要';

-- ----------------------------
-- Table structure for oa_meeting_room
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_meeting_room";
CREATE TABLE "public"."oa_meeting_room" (
  "id" int8 NOT NULL DEFAULT nextval('oa_meeting_room_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "keep_uid" int4 NOT NULL DEFAULT 0,
  "address" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "device" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "num" int4 NOT NULL DEFAULT 10,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_meeting_room"."title" IS '会议室名称';
COMMENT ON COLUMN "public"."oa_meeting_room"."keep_uid" IS '会议室管理员';
COMMENT ON COLUMN "public"."oa_meeting_room"."address" IS '地址楼层';
COMMENT ON COLUMN "public"."oa_meeting_room"."device" IS '会议室设备';
COMMENT ON COLUMN "public"."oa_meeting_room"."num" IS '可容纳人数';
COMMENT ON COLUMN "public"."oa_meeting_room"."remark" IS '会议室描述';
COMMENT ON COLUMN "public"."oa_meeting_room"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_meeting_room"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_meeting_room"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_meeting_room" IS '会议室';

-- ----------------------------
-- Table structure for oa_message
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_message";
CREATE TABLE "public"."oa_message" (
  "id" int8 NOT NULL DEFAULT nextval('oa_message_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "template" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "file_ids" text COLLATE "pg_catalog"."default",
  "from_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "types" int2 DEFAULT '0'::smallint,
  "uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "dids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "msg_id" int8 NOT NULL DEFAULT '0'::bigint,
  "is_draft" int2 NOT NULL DEFAULT '1'::smallint,
  "send_time" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "clear_time" int8 NOT NULL DEFAULT '0'::bigint,
  "action_id" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_message"."title" IS '消息主题';
COMMENT ON COLUMN "public"."oa_message"."template" IS '消息模板,默认是空私人消息,其他则在配置文件查看消息模板';
COMMENT ON COLUMN "public"."oa_message"."content" IS '消息内容';
COMMENT ON COLUMN "public"."oa_message"."file_ids" IS '消息附件';
COMMENT ON COLUMN "public"."oa_message"."from_uid" IS '发送人id，0为系统消息';
COMMENT ON COLUMN "public"."oa_message"."types" IS '接收人类型：1人员,2部门,3岗位,4全部';
COMMENT ON COLUMN "public"."oa_message"."uids" IS '人员ids';
COMMENT ON COLUMN "public"."oa_message"."dids" IS '部门ids';
COMMENT ON COLUMN "public"."oa_message"."pids" IS '岗位ids';
COMMENT ON COLUMN "public"."oa_message"."copy_uids" IS '操送人员ids';
COMMENT ON COLUMN "public"."oa_message"."msg_id" IS '转发、回复关联消息id';
COMMENT ON COLUMN "public"."oa_message"."is_draft" IS '是否是草稿：1正常消息 2草稿消息';
COMMENT ON COLUMN "public"."oa_message"."send_time" IS '发送日期';
COMMENT ON COLUMN "public"."oa_message"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_message"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_message"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_message"."clear_time" IS '清除时间';
COMMENT ON COLUMN "public"."oa_message"."action_id" IS '操作模块数据的id（针对系统消息）';
COMMENT ON COLUMN "public"."oa_message"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_message" IS '发消息表';

-- ----------------------------
-- Table structure for oa_mobile_bar
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_mobile_bar";
CREATE TABLE "public"."oa_mobile_bar" (
  "id" int8 NOT NULL DEFAULT nextval('oa_mobile_bar_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "icon" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "url" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_mobile_bar"."title" IS '名称';
COMMENT ON COLUMN "public"."oa_mobile_bar"."icon" IS '图标';
COMMENT ON COLUMN "public"."oa_mobile_bar"."url" IS '链接';
COMMENT ON COLUMN "public"."oa_mobile_bar"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_mobile_bar"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_mobile_bar"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_mobile_bar"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_mobile_bar" IS '手机端Bar表';

-- ----------------------------
-- Table structure for oa_mobile_menu
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_mobile_menu";
CREATE TABLE "public"."oa_mobile_menu" (
  "id" int8 NOT NULL DEFAULT nextval('oa_mobile_menu_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "icon" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "bgcolor" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "url" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "types" int4 NOT NULL DEFAULT 0,
  "sort" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0,
  "delete_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_mobile_menu"."title" IS '名称';
COMMENT ON COLUMN "public"."oa_mobile_menu"."icon" IS '图标';
COMMENT ON COLUMN "public"."oa_mobile_menu"."bgcolor" IS '背景颜色';
COMMENT ON COLUMN "public"."oa_mobile_menu"."url" IS '链接';
COMMENT ON COLUMN "public"."oa_mobile_menu"."types" IS '关联菜单类型';
COMMENT ON COLUMN "public"."oa_mobile_menu"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_mobile_menu"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_mobile_menu"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_mobile_menu"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_mobile_menu"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_mobile_menu" IS '手机端菜单表';

-- ----------------------------
-- Table structure for oa_mobile_types
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_mobile_types";
CREATE TABLE "public"."oa_mobile_types" (
  "id" int8 NOT NULL DEFAULT nextval('oa_mobile_types_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "icon" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "bgcolor" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_mobile_types"."title" IS '名称';
COMMENT ON COLUMN "public"."oa_mobile_types"."icon" IS '图标';
COMMENT ON COLUMN "public"."oa_mobile_types"."bgcolor" IS '背景颜色';
COMMENT ON COLUMN "public"."oa_mobile_types"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_mobile_types"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_mobile_types"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_mobile_types"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_mobile_types" IS '手机端工作台菜单类型表';

-- ----------------------------
-- Table structure for oa_msg
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_msg";
CREATE TABLE "public"."oa_msg" (
  "id" int8 NOT NULL DEFAULT nextval('oa_msg_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "template" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "file_ids" text COLLATE "pg_catalog"."default",
  "from_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "to_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "message_id" int8 NOT NULL DEFAULT '0'::bigint,
  "msg_id" int8 NOT NULL DEFAULT '0'::bigint,
  "is_star" int2 NOT NULL DEFAULT '0'::smallint,
  "read_time" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "clear_time" int8 NOT NULL DEFAULT '0'::bigint,
  "action_id" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_msg"."title" IS '消息主题';
COMMENT ON COLUMN "public"."oa_msg"."template" IS '消息模板,默认是私人文本消息,其他则在配置文件查看消息模板';
COMMENT ON COLUMN "public"."oa_msg"."content" IS '消息内容';
COMMENT ON COLUMN "public"."oa_msg"."file_ids" IS '消息附件';
COMMENT ON COLUMN "public"."oa_msg"."from_uid" IS '发送人id，0为系统消息';
COMMENT ON COLUMN "public"."oa_msg"."to_uid" IS '接收人id';
COMMENT ON COLUMN "public"."oa_msg"."message_id" IS '来源发件消息id,0为系统消息';
COMMENT ON COLUMN "public"."oa_msg"."msg_id" IS '转发、回复关联消息id';
COMMENT ON COLUMN "public"."oa_msg"."is_star" IS '是否星标信息：1是 0不是';
COMMENT ON COLUMN "public"."oa_msg"."read_time" IS '阅读时间';
COMMENT ON COLUMN "public"."oa_msg"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_msg"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_msg"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_msg"."clear_time" IS '清除时间';
COMMENT ON COLUMN "public"."oa_msg"."action_id" IS '操作模块数据的id（针对系统消息）';
COMMENT ON COLUMN "public"."oa_msg"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_msg" IS '消息表';

-- ----------------------------
-- Table structure for oa_news
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_news";
CREATE TABLE "public"."oa_news" (
  "id" int8 NOT NULL DEFAULT nextval('oa_news_id_seq'::regclass),
  "title" varchar(225) COLLATE "pg_catalog"."default",
  "content" text COLLATE "pg_catalog"."default" NOT NULL,
  "src" varchar(100) COLLATE "pg_catalog"."default",
  "sort" int4 NOT NULL DEFAULT 0,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_news"."title" IS '标题';
COMMENT ON COLUMN "public"."oa_news"."content" IS '新闻内容';
COMMENT ON COLUMN "public"."oa_news"."src" IS '关联链接';
COMMENT ON COLUMN "public"."oa_news"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_news"."file_ids" IS '相关附件';
COMMENT ON COLUMN "public"."oa_news"."admin_id" IS '发布人id';
COMMENT ON COLUMN "public"."oa_news"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_news"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_news" IS '公司新闻表';

-- ----------------------------
-- Table structure for oa_note
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_note";
CREATE TABLE "public"."oa_note" (
  "id" int8 NOT NULL DEFAULT nextval('oa_note_id_seq'::regclass),
  "cate_id" int4 NOT NULL DEFAULT 0,
  "sourse" int2 NOT NULL DEFAULT '1'::smallint,
  "title" varchar(225) COLLATE "pg_catalog"."default",
  "content" text COLLATE "pg_catalog"."default" NOT NULL,
  "src" varchar(100) COLLATE "pg_catalog"."default",
  "status" int4 NOT NULL DEFAULT 1,
  "sort" int4 NOT NULL DEFAULT 0,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "role_type" int2 NOT NULL DEFAULT '0'::smallint,
  "role_dids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "role_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "start_time" int8 NOT NULL DEFAULT '0'::bigint,
  "end_time" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_note"."cate_id" IS '公告分类ID';
COMMENT ON COLUMN "public"."oa_note"."sourse" IS '发布平台:1PC,2手机';
COMMENT ON COLUMN "public"."oa_note"."title" IS '标题';
COMMENT ON COLUMN "public"."oa_note"."content" IS '公告内容';
COMMENT ON COLUMN "public"."oa_note"."src" IS '关联链接';
COMMENT ON COLUMN "public"."oa_note"."status" IS '1可用-1禁用';
COMMENT ON COLUMN "public"."oa_note"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_note"."file_ids" IS '相关附件';
COMMENT ON COLUMN "public"."oa_note"."role_type" IS '查看权限，0所有人,1部门,2人员';
COMMENT ON COLUMN "public"."oa_note"."role_dids" IS '可查看部门';
COMMENT ON COLUMN "public"."oa_note"."role_uids" IS '可查看用户';
COMMENT ON COLUMN "public"."oa_note"."start_time" IS '展示开始时间';
COMMENT ON COLUMN "public"."oa_note"."end_time" IS '展示结束时间';
COMMENT ON COLUMN "public"."oa_note"."admin_id" IS '发布人id';
COMMENT ON COLUMN "public"."oa_note"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_note"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_note" IS '公告表';

-- ----------------------------
-- Table structure for oa_note_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_note_cate";
CREATE TABLE "public"."oa_note_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_note_cate_id_seq'::regclass),
  "pid" int4 NOT NULL DEFAULT 0,
  "sort" int4 NOT NULL DEFAULT 0,
  "title" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int4 NOT NULL DEFAULT 1,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_note_cate"."pid" IS '父类ID';
COMMENT ON COLUMN "public"."oa_note_cate"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_note_cate"."title" IS '标题';
COMMENT ON COLUMN "public"."oa_note_cate"."status" IS '1可用-1禁用';
COMMENT ON COLUMN "public"."oa_note_cate"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_note_cate"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_note_cate"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_note_cate" IS '公告分类';

-- ----------------------------
-- Table structure for oa_official_docs
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_official_docs";
CREATE TABLE "public"."oa_official_docs" (
  "id" int8 NOT NULL DEFAULT nextval('oa_official_docs_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "code" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "secrets" int4 NOT NULL DEFAULT 1,
  "urgency" int4 NOT NULL DEFAULT 1,
  "send_uids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "copy_uids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "share_uids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "file_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "draft_uid" int4 NOT NULL DEFAULT 0,
  "did" int4 NOT NULL DEFAULT 0,
  "draft_time" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_official_docs"."title" IS '公文主题';
COMMENT ON COLUMN "public"."oa_official_docs"."code" IS '公文编号';
COMMENT ON COLUMN "public"."oa_official_docs"."secrets" IS '密级程度:1公开,2秘密,3机密';
COMMENT ON COLUMN "public"."oa_official_docs"."urgency" IS '紧急程度:1普通,2紧急,3加急';
COMMENT ON COLUMN "public"."oa_official_docs"."send_uids" IS '主送uid';
COMMENT ON COLUMN "public"."oa_official_docs"."copy_uids" IS '抄送uid';
COMMENT ON COLUMN "public"."oa_official_docs"."share_uids" IS '分享查阅uid';
COMMENT ON COLUMN "public"."oa_official_docs"."content" IS '公文内容';
COMMENT ON COLUMN "public"."oa_official_docs"."file_ids" IS '附件ids,如:1,2,3';
COMMENT ON COLUMN "public"."oa_official_docs"."draft_uid" IS '拟稿人';
COMMENT ON COLUMN "public"."oa_official_docs"."did" IS '拟稿部门';
COMMENT ON COLUMN "public"."oa_official_docs"."draft_time" IS '拟稿日期';
COMMENT ON COLUMN "public"."oa_official_docs"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_official_docs"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_official_docs"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_official_docs"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_official_docs"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_official_docs"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_official_docs"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_official_docs"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_official_docs"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_official_docs"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_official_docs"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_official_docs"."check_time" IS '审核通过时间';
COMMENT ON TABLE "public"."oa_official_docs" IS '公文表';

-- ----------------------------
-- Table structure for oa_outs
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_outs";
CREATE TABLE "public"."oa_outs" (
  "id" int4 NOT NULL DEFAULT nextval('oa_outs_id_seq'::regclass),
  "start_date" int8 NOT NULL DEFAULT '0'::bigint,
  "end_date" int8 NOT NULL DEFAULT '0'::bigint,
  "start_span" int4 NOT NULL DEFAULT 0,
  "end_span" int4 NOT NULL DEFAULT 0,
  "duration" numeric(10,1) NOT NULL DEFAULT 0.0,
  "reason" text COLLATE "pg_catalog"."default" NOT NULL,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "admin_id" int4 NOT NULL,
  "did" int4 NOT NULL,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_outs"."start_date" IS '开始日期';
COMMENT ON COLUMN "public"."oa_outs"."end_date" IS '结束日期';
COMMENT ON COLUMN "public"."oa_outs"."start_span" IS '时间段:1上午,2下午';
COMMENT ON COLUMN "public"."oa_outs"."end_span" IS '时间段:1上午,2下午';
COMMENT ON COLUMN "public"."oa_outs"."duration" IS '时长(工作日)';
COMMENT ON COLUMN "public"."oa_outs"."reason" IS '出差原因';
COMMENT ON COLUMN "public"."oa_outs"."file_ids" IS '附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_outs"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_outs"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_outs"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_outs"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_outs"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_outs"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_outs"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_outs"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_outs"."admin_id" IS '创建人ID';
COMMENT ON COLUMN "public"."oa_outs"."did" IS '创建人部门ID';
COMMENT ON COLUMN "public"."oa_outs"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_outs"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_outs"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_outs"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_outs" IS '外出表';

-- ----------------------------
-- Table structure for oa_overtimes
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_overtimes";
CREATE TABLE "public"."oa_overtimes" (
  "id" int4 NOT NULL DEFAULT nextval('oa_overtimes_id_seq'::regclass),
  "start_date" int8 NOT NULL DEFAULT '0'::bigint,
  "end_date" int8 NOT NULL DEFAULT '0'::bigint,
  "start_span" int4 NOT NULL DEFAULT 0,
  "end_span" int4 NOT NULL DEFAULT 0,
  "duration" numeric(10,1) NOT NULL DEFAULT 0.0,
  "reason" text COLLATE "pg_catalog"."default" NOT NULL,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "admin_id" int4 NOT NULL,
  "did" int4 NOT NULL,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_overtimes"."start_date" IS '开始日期';
COMMENT ON COLUMN "public"."oa_overtimes"."end_date" IS '结束日期';
COMMENT ON COLUMN "public"."oa_overtimes"."start_span" IS '时间段:1上午,2下午';
COMMENT ON COLUMN "public"."oa_overtimes"."end_span" IS '时间段:1上午,2下午';
COMMENT ON COLUMN "public"."oa_overtimes"."duration" IS '时长(工作日)';
COMMENT ON COLUMN "public"."oa_overtimes"."reason" IS '出差原因';
COMMENT ON COLUMN "public"."oa_overtimes"."file_ids" IS '附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_overtimes"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_overtimes"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_overtimes"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_overtimes"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_overtimes"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_overtimes"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_overtimes"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_overtimes"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_overtimes"."admin_id" IS '创建人ID';
COMMENT ON COLUMN "public"."oa_overtimes"."did" IS '创建人部门ID';
COMMENT ON COLUMN "public"."oa_overtimes"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_overtimes"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_overtimes"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_overtimes"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_overtimes" IS '加班表';

-- ----------------------------
-- Table structure for oa_personal_quit
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_personal_quit";
CREATE TABLE "public"."oa_personal_quit" (
  "id" int8 NOT NULL DEFAULT nextval('oa_personal_quit_id_seq'::regclass),
  "uid" int8 NOT NULL DEFAULT '0'::bigint,
  "lead_admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "connect_id" int4 NOT NULL DEFAULT 0,
  "connect_time" int8 NOT NULL DEFAULT '0'::bigint,
  "connect_uids" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "quit_time" int8 NOT NULL DEFAULT '0'::bigint,
  "status" int4 NOT NULL DEFAULT 1,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_personal_quit"."uid" IS '用户ID';
COMMENT ON COLUMN "public"."oa_personal_quit"."lead_admin_id" IS '上级领导';
COMMENT ON COLUMN "public"."oa_personal_quit"."connect_id" IS '资料交接人';
COMMENT ON COLUMN "public"."oa_personal_quit"."connect_time" IS '资料交接时间';
COMMENT ON COLUMN "public"."oa_personal_quit"."connect_uids" IS '参与交接人,可多个';
COMMENT ON COLUMN "public"."oa_personal_quit"."file_ids" IS '档案附件';
COMMENT ON COLUMN "public"."oa_personal_quit"."quit_time" IS '离职时间';
COMMENT ON COLUMN "public"."oa_personal_quit"."status" IS '状态:1未交接,2已交接离职';
COMMENT ON COLUMN "public"."oa_personal_quit"."remark" IS '备注信息';
COMMENT ON COLUMN "public"."oa_personal_quit"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_personal_quit"."did" IS '创建人所在部门';
COMMENT ON COLUMN "public"."oa_personal_quit"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_personal_quit"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_personal_quit"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_personal_quit"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_personal_quit"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_personal_quit"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_personal_quit"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_personal_quit"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_personal_quit"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_personal_quit"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_personal_quit"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_personal_quit" IS '离职申请表';

-- ----------------------------
-- Table structure for oa_plan
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_plan";
CREATE TABLE "public"."oa_plan" (
  "id" int8 NOT NULL DEFAULT nextval('oa_plan_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "type" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cid" int8 NOT NULL DEFAULT '0'::bigint,
  "cmid" int8 NOT NULL DEFAULT '0'::bigint,
  "ptid" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "start_time" int8 NOT NULL DEFAULT '0'::bigint,
  "end_time" int8 NOT NULL DEFAULT '0'::bigint,
  "remind_type" int8 NOT NULL DEFAULT '0'::bigint,
  "remind_time" int8 NOT NULL DEFAULT '0'::bigint,
  "remark" text COLLATE "pg_catalog"."default" NOT NULL,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_plan"."title" IS '工作安排主题';
COMMENT ON COLUMN "public"."oa_plan"."type" IS '日程优先级';
COMMENT ON COLUMN "public"."oa_plan"."cid" IS '预设字段:关联工作内容类型ID';
COMMENT ON COLUMN "public"."oa_plan"."cmid" IS '预设字段:关联客户ID';
COMMENT ON COLUMN "public"."oa_plan"."ptid" IS '预设字段:关联项目ID';
COMMENT ON COLUMN "public"."oa_plan"."admin_id" IS '关联创建员工ID';
COMMENT ON COLUMN "public"."oa_plan"."did" IS '所属部门';
COMMENT ON COLUMN "public"."oa_plan"."start_time" IS '开始时间';
COMMENT ON COLUMN "public"."oa_plan"."end_time" IS '结束时间';
COMMENT ON COLUMN "public"."oa_plan"."remind_type" IS '提醒类型';
COMMENT ON COLUMN "public"."oa_plan"."remind_time" IS '提醒时间';
COMMENT ON COLUMN "public"."oa_plan"."remark" IS '描述';
COMMENT ON COLUMN "public"."oa_plan"."file_ids" IS '相关附件';
COMMENT ON COLUMN "public"."oa_plan"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_plan"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_plan"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_plan" IS '日程安排';

-- ----------------------------
-- Table structure for oa_position
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_position";
CREATE TABLE "public"."oa_position" (
  "id" int8 NOT NULL DEFAULT nextval('oa_position_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "work_price" int4 NOT NULL DEFAULT 0,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_position"."title" IS '岗位名称';
COMMENT ON COLUMN "public"."oa_position"."work_price" IS '工时单价';
COMMENT ON COLUMN "public"."oa_position"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_position"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_position"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_position"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_position" IS '岗位职称';

-- ----------------------------
-- Table structure for oa_position_group
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_position_group";
CREATE TABLE "public"."oa_position_group" (
  "pid" int8,
  "group_id" int4,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_position_group"."pid" IS '岗位id';
COMMENT ON COLUMN "public"."oa_position_group"."group_id" IS '权限id';
COMMENT ON COLUMN "public"."oa_position_group"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_position_group"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_position_group" IS '权限分组和岗位的关联表';

-- ----------------------------
-- Table structure for oa_product
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_product";
CREATE TABLE "public"."oa_product" (
  "id" int8 NOT NULL DEFAULT nextval('oa_product_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cate_id" int8 NOT NULL DEFAULT '0'::bigint,
  "thumb" int8 NOT NULL DEFAULT '0'::bigint,
  "code" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "barcode" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "unit" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "specs" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "brand" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "producer" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "base_price" numeric(15,2) NOT NULL DEFAULT 0.00,
  "purchase_price" numeric(15,2) NOT NULL DEFAULT 0.00,
  "sale_price" numeric(15,2) NOT NULL DEFAULT 0.00,
  "content" text COLLATE "pg_catalog"."default",
  "album_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "stock" int4 NOT NULL DEFAULT 0,
  "is_object" int2 NOT NULL DEFAULT '1'::smallint,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_product"."title" IS '产品名称';
COMMENT ON COLUMN "public"."oa_product"."cate_id" IS '产品分类id';
COMMENT ON COLUMN "public"."oa_product"."thumb" IS '缩略图id';
COMMENT ON COLUMN "public"."oa_product"."code" IS '产品编码';
COMMENT ON COLUMN "public"."oa_product"."barcode" IS '条形码';
COMMENT ON COLUMN "public"."oa_product"."unit" IS '单位';
COMMENT ON COLUMN "public"."oa_product"."specs" IS '规格';
COMMENT ON COLUMN "public"."oa_product"."brand" IS '品牌';
COMMENT ON COLUMN "public"."oa_product"."producer" IS '生产商';
COMMENT ON COLUMN "public"."oa_product"."base_price" IS '成本价';
COMMENT ON COLUMN "public"."oa_product"."purchase_price" IS '采购价';
COMMENT ON COLUMN "public"."oa_product"."sale_price" IS '销售价';
COMMENT ON COLUMN "public"."oa_product"."content" IS '产品描述';
COMMENT ON COLUMN "public"."oa_product"."album_ids" IS '产品相册ids,如:1,2,3';
COMMENT ON COLUMN "public"."oa_product"."file_ids" IS '产品附件ids,如:1,2,3';
COMMENT ON COLUMN "public"."oa_product"."stock" IS '库存';
COMMENT ON COLUMN "public"."oa_product"."is_object" IS '是否是实物,1是2不是';
COMMENT ON COLUMN "public"."oa_product"."status" IS '状态：0禁用 1启用';
COMMENT ON COLUMN "public"."oa_product"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_product"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_product"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_product" IS '产品表';

-- ----------------------------
-- Table structure for oa_product_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_product_cate";
CREATE TABLE "public"."oa_product_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_product_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pid" int8 NOT NULL DEFAULT '0'::bigint,
  "sort" int4 NOT NULL DEFAULT 0,
  "desc" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_product_cate"."title" IS '分类名称';
COMMENT ON COLUMN "public"."oa_product_cate"."pid" IS '分类id';
COMMENT ON COLUMN "public"."oa_product_cate"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_product_cate"."desc" IS '分类说明';
COMMENT ON COLUMN "public"."oa_product_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_product_cate"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_product_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_product_cate"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_product_cate" IS '产品分类';

-- ----------------------------
-- Table structure for oa_project
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project";
CREATE TABLE "public"."oa_project" (
  "id" int8 NOT NULL DEFAULT nextval('oa_project_id_seq'::regclass),
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "code" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "cate_id" int8 NOT NULL DEFAULT '0'::bigint,
  "customer_id" int8 NOT NULL DEFAULT '0'::bigint,
  "contract_id" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "director_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "start_time" bigint NOT NULL DEFAULT 0,
  "end_time" bigint NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "content" text COLLATE "pg_catalog"."default",
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0,
  "delete_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_project"."name" IS '项目名称';
COMMENT ON COLUMN "public"."oa_project"."code" IS '项目编号';
COMMENT ON COLUMN "public"."oa_project"."amount" IS '项目金额';
COMMENT ON COLUMN "public"."oa_project"."cate_id" IS '分类ID';
COMMENT ON COLUMN "public"."oa_project"."customer_id" IS '关联客户ID';
COMMENT ON COLUMN "public"."oa_project"."contract_id" IS '关联合同协议ID';
COMMENT ON COLUMN "public"."oa_project"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_project"."director_uid" IS '项目负责人';
COMMENT ON COLUMN "public"."oa_project"."did" IS '项目所属部门';
COMMENT ON COLUMN "public"."oa_project"."start_time" IS '项目开始时间';
COMMENT ON COLUMN "public"."oa_project"."end_time" IS '项目结束时间';
COMMENT ON COLUMN "public"."oa_project"."status" IS '状态：0未设置,1未开始,2进行中,3已完成,4已关闭';
COMMENT ON COLUMN "public"."oa_project"."content" IS '项目描述';
COMMENT ON COLUMN "public"."oa_project"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_project"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_project"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_project" IS '项目表';

-- ----------------------------
-- Table structure for oa_project_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project_cate";
CREATE TABLE "public"."oa_project_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_project_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_project_cate"."title" IS '项目类别名称';
COMMENT ON COLUMN "public"."oa_project_cate"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_project_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_project_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_project_cate"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_project_cate"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_project_cate" IS '项目类别';

-- ----------------------------
-- Table structure for oa_project_document
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project_document";
CREATE TABLE "public"."oa_project_document" (
  "id" int8 NOT NULL DEFAULT nextval('oa_project_document_id_seq'::regclass),
  "project_id" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "md_content" text COLLATE "pg_catalog"."default",
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0,
  "delete_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_project_document"."project_id" IS '关联项目id';
COMMENT ON COLUMN "public"."oa_project_document"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_project_document"."title" IS '标题';
COMMENT ON COLUMN "public"."oa_project_document"."did" IS '所属部门';
COMMENT ON COLUMN "public"."oa_project_document"."file_ids" IS '附件ids';
COMMENT ON COLUMN "public"."oa_project_document"."content" IS '文档内容';
COMMENT ON COLUMN "public"."oa_project_document"."md_content" IS 'markdown文档内容';
COMMENT ON COLUMN "public"."oa_project_document"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_project_document"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_project_document"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_project_document" IS '项目文档表';

-- ----------------------------
-- Table structure for oa_project_file
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project_file";
CREATE TABLE "public"."oa_project_file" (
  "id" int8 NOT NULL DEFAULT nextval('oa_project_file_id_seq'::regclass),
  "module" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "topic_id" int8 NOT NULL,
  "file_id" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0,
  "delete_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_project_file"."module" IS '模块';
COMMENT ON COLUMN "public"."oa_project_file"."topic_id" IS '关联主题id';
COMMENT ON COLUMN "public"."oa_project_file"."file_id" IS '相关联附件id';
COMMENT ON COLUMN "public"."oa_project_file"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_project_file"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_project_file"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_project_file"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_project_file" IS '项目附件关联表';

-- ----------------------------
-- Table structure for oa_project_monthly
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project_monthly";
CREATE TABLE "public"."oa_project_monthly" (
  "id" int4 NOT NULL DEFAULT nextval('oa_project_monthly_id_seq'::regclass),
  "stat_month" char(7) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::bpchar,
  "customer_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "project_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "contract_signed" int2 NOT NULL DEFAULT '0'::smallint,
  "planned_cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "actual_cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "planned_profit" numeric(15,2) NOT NULL DEFAULT 0.00,
  "actual_profit" numeric(15,2) NOT NULL DEFAULT 0.00,
  "collection_agreement" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "invoiced_amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "received_amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "project_closed" int2 NOT NULL DEFAULT '0'::smallint,
  "project_id" int4 NOT NULL DEFAULT 0,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_project_monthly"."id" IS '主键ID';
COMMENT ON COLUMN "public"."oa_project_monthly"."stat_month" IS '年度/统计月份 YYYY-MM';
COMMENT ON COLUMN "public"."oa_project_monthly"."customer_name" IS '客户名称';
COMMENT ON COLUMN "public"."oa_project_monthly"."project_name" IS '项目名称';
COMMENT ON COLUMN "public"."oa_project_monthly"."contract_signed" IS '合同是否签订：0否 1是';
COMMENT ON COLUMN "public"."oa_project_monthly"."planned_cost" IS '预计投入成本';
COMMENT ON COLUMN "public"."oa_project_monthly"."actual_cost" IS '实际投入成本';
COMMENT ON COLUMN "public"."oa_project_monthly"."planned_profit" IS '预计项目利润';
COMMENT ON COLUMN "public"."oa_project_monthly"."actual_profit" IS '实际项目利润';
COMMENT ON COLUMN "public"."oa_project_monthly"."collection_agreement" IS '合同收款约定';
COMMENT ON COLUMN "public"."oa_project_monthly"."invoiced_amount" IS '实际开票金额';
COMMENT ON COLUMN "public"."oa_project_monthly"."received_amount" IS '实际收款金额';
COMMENT ON COLUMN "public"."oa_project_monthly"."project_closed" IS '是否结项：0否 1是';
COMMENT ON COLUMN "public"."oa_project_monthly"."project_id" IS '关联旧项目ID（可选）';
COMMENT ON COLUMN "public"."oa_project_monthly"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_project_monthly"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_project_monthly"."create_time" IS '创建/上传/新增时间';
COMMENT ON COLUMN "public"."oa_project_monthly"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_project_monthly"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_project_monthly"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_project_monthly" IS '项目月度台账表';

-- ----------------------------
-- Table structure for oa_project_step
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project_step";
CREATE TABLE "public"."oa_project_step" (
  "id" int4 NOT NULL DEFAULT nextval('oa_project_step_id_seq'::regclass),
  "project_id" int4 NOT NULL,
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "director_uid" int4 NOT NULL DEFAULT 0,
  "uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int2 NOT NULL DEFAULT '0'::smallint,
  "is_current" int2 NOT NULL DEFAULT '0'::smallint,
  "start_time" int8 NOT NULL DEFAULT '0'::bigint,
  "end_time" int8 NOT NULL DEFAULT '0'::bigint,
  "remark" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" bigint NOT NULL DEFAULT 0,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_project_step"."project_id" IS '关联ID';
COMMENT ON COLUMN "public"."oa_project_step"."title" IS '阶段名称';
COMMENT ON COLUMN "public"."oa_project_step"."director_uid" IS '阶段负责人ID';
COMMENT ON COLUMN "public"."oa_project_step"."uids" IS '阶段成员ID (使用逗号隔开) 1,2,3';
COMMENT ON COLUMN "public"."oa_project_step"."sort" IS '排序ID';
COMMENT ON COLUMN "public"."oa_project_step"."is_current" IS '是否是当前阶段';
COMMENT ON COLUMN "public"."oa_project_step"."start_time" IS '开始时间';
COMMENT ON COLUMN "public"."oa_project_step"."end_time" IS '结束时间';
COMMENT ON COLUMN "public"."oa_project_step"."remark" IS '阶段说明';
COMMENT ON COLUMN "public"."oa_project_step"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_project_step"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_project_step"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_project_step" IS '项目阶段步骤表';

-- ----------------------------
-- Table structure for oa_project_step_record
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project_step_record";
CREATE TABLE "public"."oa_project_step_record" (
  "id" int4 NOT NULL DEFAULT nextval('oa_project_step_record_id_seq'::regclass),
  "project_id" int4 NOT NULL DEFAULT 0,
  "step_id" int4 NOT NULL DEFAULT 0,
  "check_uid" int4 NOT NULL DEFAULT 0,
  "check_time" int8 NOT NULL,
  "status" int2 NOT NULL DEFAULT '0'::smallint,
  "content" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_project_step_record"."project_id" IS '关联项目ID';
COMMENT ON COLUMN "public"."oa_project_step_record"."step_id" IS '阶段步骤ID';
COMMENT ON COLUMN "public"."oa_project_step_record"."check_uid" IS '确认人ID';
COMMENT ON COLUMN "public"."oa_project_step_record"."check_time" IS '确认时间';
COMMENT ON COLUMN "public"."oa_project_step_record"."status" IS '1审核通过2审核拒绝3撤销';
COMMENT ON COLUMN "public"."oa_project_step_record"."content" IS '操作意见';
COMMENT ON COLUMN "public"."oa_project_step_record"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_project_step_record" IS '项目阶段步骤记录表';

-- ----------------------------
-- Table structure for oa_project_task
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project_task";
CREATE TABLE "public"."oa_project_task" (
  "id" int8 NOT NULL DEFAULT nextval('oa_project_task_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pid" int8 NOT NULL DEFAULT '0'::bigint,
  "before_task" int8 NOT NULL DEFAULT '0'::bigint,
  "project_id" int8 NOT NULL DEFAULT '0'::bigint,
  "work_id" int4 NOT NULL DEFAULT 0,
  "step_id" int4 NOT NULL DEFAULT 0,
  "plan_hours" numeric(10,1) NOT NULL DEFAULT 0.0,
  "end_time" bigint NOT NULL DEFAULT 0,
  "over_time" bigint NOT NULL DEFAULT 0,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "director_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "assist_admin_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "priority" int2 NOT NULL DEFAULT '1'::smallint,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "done_ratio" int4 NOT NULL DEFAULT 0,
  "content" text COLLATE "pg_catalog"."default",
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0,
  "delete_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_project_task"."title" IS '主题';
COMMENT ON COLUMN "public"."oa_project_task"."pid" IS '父级任务id';
COMMENT ON COLUMN "public"."oa_project_task"."before_task" IS '前置任务id';
COMMENT ON COLUMN "public"."oa_project_task"."project_id" IS '关联项目id';
COMMENT ON COLUMN "public"."oa_project_task"."work_id" IS '关联工作类型';
COMMENT ON COLUMN "public"."oa_project_task"."step_id" IS '关联项目阶段';
COMMENT ON COLUMN "public"."oa_project_task"."plan_hours" IS '预估工时';
COMMENT ON COLUMN "public"."oa_project_task"."end_time" IS '预计结束时间';
COMMENT ON COLUMN "public"."oa_project_task"."over_time" IS '实际结束时间';
COMMENT ON COLUMN "public"."oa_project_task"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_project_task"."director_uid" IS '指派给(负责人)';
COMMENT ON COLUMN "public"."oa_project_task"."did" IS '所属部门';
COMMENT ON COLUMN "public"."oa_project_task"."assist_admin_ids" IS '协助人员，如:1,2,3';
COMMENT ON COLUMN "public"."oa_project_task"."priority" IS '优先级:1低,2中,3高,4紧急';
COMMENT ON COLUMN "public"."oa_project_task"."status" IS '任务状态：1待办的,2进行中,3已完成,4已拒绝,5已关闭';
COMMENT ON COLUMN "public"."oa_project_task"."done_ratio" IS '完成进度：0,20,40,50,60,80';
COMMENT ON COLUMN "public"."oa_project_task"."content" IS '任务描述';
COMMENT ON COLUMN "public"."oa_project_task"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_project_task"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_project_task"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_project_task" IS '项目任务表';

-- ----------------------------
-- Table structure for oa_project_tender
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project_tender";
CREATE TABLE "public"."oa_project_tender" (
  "id" int8 NOT NULL DEFAULT nextval('oa_project_tender_id_seq'::regclass),
  "tenant_id" int8 NOT NULL,
  "month" varchar(10) COLLATE "pg_catalog"."default",
  "tender_leader" varchar(50) COLLATE "pg_catalog"."default",
  "purchase_date" date,
  "customer_name" varchar(100) COLLATE "pg_catalog"."default",
  "project_name" varchar(200) COLLATE "pg_catalog"."default",
  "tender_agency" varchar(100) COLLATE "pg_catalog"."default",
  "project_cycle" varchar(50) COLLATE "pg_catalog"."default",
  "shortlisted_countries" varchar(20) COLLATE "pg_catalog"."default",
  "budget_amount" numeric(18,2),
  "bid_opening_date" date,
  "is_tender_submitted" varchar(255) COLLATE "pg_catalog"."default",
  "non_tender_reason" varchar(200) COLLATE "pg_catalog"."default",
  "tender_document_fee" numeric(10,2),
  "has_tender_invoice" varchar(255) COLLATE "pg_catalog"."default",
  "is_deposit_paid" varchar(255) COLLATE "pg_catalog"."default",
  "tender_deposit" numeric(18,2),
  "deposit_paid_time" timestamp(6),
  "deposit_account_name" varchar(100) COLLATE "pg_catalog"."default",
  "deposit_bank" varchar(100) COLLATE "pg_catalog"."default",
  "deposit_account_no" varchar(50) COLLATE "pg_catalog"."default",
  "is_deposit_refunded" varchar(255) COLLATE "pg_catalog"."default",
  "bid_result" varchar(20) COLLATE "pg_catalog"."default",
  "bid_service_fee" numeric(10,2),
  "create_time" timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "update_time" timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "delete_time" int8 DEFAULT '0'::bigint,
  "sort" int8,
  "tender_leader_id" varchar(100) COLLATE "pg_catalog"."default",
  "project_cycle_num" int4,
  "remark" text COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "public"."oa_project_tender"."id" IS '主键ID';
COMMENT ON COLUMN "public"."oa_project_tender"."month" IS '月份';
COMMENT ON COLUMN "public"."oa_project_tender"."tender_leader" IS '标书负责人';
COMMENT ON COLUMN "public"."oa_project_tender"."purchase_date" IS '购买日期';
COMMENT ON COLUMN "public"."oa_project_tender"."customer_name" IS '客户名称';
COMMENT ON COLUMN "public"."oa_project_tender"."project_name" IS '项目名称';
COMMENT ON COLUMN "public"."oa_project_tender"."tender_agency" IS '招标机构';
COMMENT ON COLUMN "public"."oa_project_tender"."project_cycle" IS '项目周期';
COMMENT ON COLUMN "public"."oa_project_tender"."shortlisted_countries" IS '入围家数';
COMMENT ON COLUMN "public"."oa_project_tender"."budget_amount" IS '预算金额（元）';
COMMENT ON COLUMN "public"."oa_project_tender"."bid_opening_date" IS '开标日期';
COMMENT ON COLUMN "public"."oa_project_tender"."is_tender_submitted" IS '是否投标';
COMMENT ON COLUMN "public"."oa_project_tender"."non_tender_reason" IS '未投原因';
COMMENT ON COLUMN "public"."oa_project_tender"."tender_document_fee" IS '标书款（元）';
COMMENT ON COLUMN "public"."oa_project_tender"."has_tender_invoice" IS '标书款发票';
COMMENT ON COLUMN "public"."oa_project_tender"."is_deposit_paid" IS '是否缴纳保证金';
COMMENT ON COLUMN "public"."oa_project_tender"."tender_deposit" IS '投标保证金（元）';
COMMENT ON COLUMN "public"."oa_project_tender"."deposit_paid_time" IS '投标保证金缴纳时间';
COMMENT ON COLUMN "public"."oa_project_tender"."deposit_account_name" IS '保证金账户名';
COMMENT ON COLUMN "public"."oa_project_tender"."deposit_bank" IS '保证金开户行';
COMMENT ON COLUMN "public"."oa_project_tender"."deposit_account_no" IS '保证金账号';
COMMENT ON COLUMN "public"."oa_project_tender"."is_deposit_refunded" IS '是否退回保证';
COMMENT ON COLUMN "public"."oa_project_tender"."bid_result" IS '中标结果';
COMMENT ON COLUMN "public"."oa_project_tender"."bid_service_fee" IS '中标服务费';
COMMENT ON COLUMN "public"."oa_project_tender"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_project_tender"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_project_tender"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_project_tender"."tender_leader_id" IS '标书负责人id';
COMMENT ON COLUMN "public"."oa_project_tender"."project_cycle_num" IS '项目周期(X)月';
COMMENT ON COLUMN "public"."oa_project_tender"."remark" IS '备注';
COMMENT ON TABLE "public"."oa_project_tender" IS '项目投标信息表';

-- ----------------------------
-- Table structure for oa_project_tender_attachment
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project_tender_attachment";
CREATE TABLE "public"."oa_project_tender_attachment" (
  "id" int8 NOT NULL DEFAULT nextval('oa_project_tender_attachment_id_seq'::regclass),
  "tenant_id" int8 NOT NULL,
  "project_tender_id" bigint NOT NULL,
  "file_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "file_path" varchar(500) COLLATE "pg_catalog"."default" NOT NULL,
  "file_size" int8 NOT NULL DEFAULT '0'::bigint,
  "file_ext" varchar(20) COLLATE "pg_catalog"."default",
  "file_mime" varchar(100) COLLATE "pg_catalog"."default",
  "sort" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "update_time" timestamp(6),
  "delete_time" int8
)
;
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."id" IS '主键ID';
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."project_tender_id" IS '关联的项目投标记录ID';
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."file_name" IS '原始文件名';
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."file_path" IS '文件存储路径（相对路径）';
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."file_size" IS '文件大小（字节）';
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."file_ext" IS '文件扩展名';
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."file_mime" IS '文件MIME类型';
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."sort" IS '排序值';
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_project_tender_attachment"."delete_time" IS '软删除时间';
COMMENT ON TABLE "public"."oa_project_tender_attachment" IS '项目投标附件表';

-- ----------------------------
-- Table structure for oa_project_user
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_project_user";
CREATE TABLE "public"."oa_project_user" (
  "id" int8 NOT NULL DEFAULT nextval('oa_project_user_id_seq'::regclass),
  "uid" int8 NOT NULL DEFAULT '0'::bigint,
  "project_id" int8 NOT NULL,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" bigint NOT NULL DEFAULT 0,
  "delete_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_project_user"."uid" IS '项目成员id';
COMMENT ON COLUMN "public"."oa_project_user"."project_id" IS '关联项目id';
COMMENT ON COLUMN "public"."oa_project_user"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_project_user"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_project_user"."delete_time" IS '移除时间';
COMMENT ON TABLE "public"."oa_project_user" IS '项目成员表';

-- ----------------------------
-- Table structure for oa_property
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_property";
CREATE TABLE "public"."oa_property" (
  "id" int8 NOT NULL DEFAULT nextval('oa_property_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "code" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "thumb" int8 NOT NULL DEFAULT '0'::bigint,
  "cate_id" int8 NOT NULL DEFAULT '0'::bigint,
  "brand_id" int8 NOT NULL DEFAULT '0'::bigint,
  "unit_id" int8 NOT NULL DEFAULT '0'::bigint,
  "quality_time" int8 NOT NULL DEFAULT '0'::bigint,
  "buy_time" int8 NOT NULL DEFAULT '0'::bigint,
  "price" numeric(15,2) NOT NULL DEFAULT 0.00,
  "rate" numeric(15,2) NOT NULL DEFAULT 0.00,
  "model" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "user_dids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "user_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "file_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "source" int2 NOT NULL DEFAULT '1'::smallint,
  "purchase_id" int8 NOT NULL DEFAULT '0'::bigint,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_id" int4 NOT NULL DEFAULT 0,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_property"."title" IS '名称';
COMMENT ON COLUMN "public"."oa_property"."code" IS '编号';
COMMENT ON COLUMN "public"."oa_property"."thumb" IS '缩略图';
COMMENT ON COLUMN "public"."oa_property"."cate_id" IS '资产分类id';
COMMENT ON COLUMN "public"."oa_property"."brand_id" IS '品牌名称';
COMMENT ON COLUMN "public"."oa_property"."unit_id" IS '单位';
COMMENT ON COLUMN "public"."oa_property"."quality_time" IS '质保到期日期';
COMMENT ON COLUMN "public"."oa_property"."buy_time" IS '购进日期';
COMMENT ON COLUMN "public"."oa_property"."price" IS '价格';
COMMENT ON COLUMN "public"."oa_property"."rate" IS '年折旧率';
COMMENT ON COLUMN "public"."oa_property"."model" IS '规格型号';
COMMENT ON COLUMN "public"."oa_property"."address" IS '所放位置';
COMMENT ON COLUMN "public"."oa_property"."user_dids" IS '使用部门';
COMMENT ON COLUMN "public"."oa_property"."user_ids" IS '使用人员';
COMMENT ON COLUMN "public"."oa_property"."content" IS '资产描述';
COMMENT ON COLUMN "public"."oa_property"."file_ids" IS '资产附件ids,如:1,2,3';
COMMENT ON COLUMN "public"."oa_property"."source" IS '来源：1采购,2赠与,3自产,4其他';
COMMENT ON COLUMN "public"."oa_property"."purchase_id" IS '采购单ID';
COMMENT ON COLUMN "public"."oa_property"."status" IS '状态：-1删除 0闲置,1在用,2维修,3报废,4丢失';
COMMENT ON COLUMN "public"."oa_property"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_property"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_property"."update_id" IS '编辑人';
COMMENT ON COLUMN "public"."oa_property"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_property" IS '资产表';

-- ----------------------------
-- Table structure for oa_property_brand
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_property_brand";
CREATE TABLE "public"."oa_property_brand" (
  "id" int8 NOT NULL DEFAULT nextval('oa_property_brand_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "desc" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_property_brand"."title" IS '品牌名称';
COMMENT ON COLUMN "public"."oa_property_brand"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_property_brand"."desc" IS '描述';
COMMENT ON COLUMN "public"."oa_property_brand"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_property_brand"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_property_brand"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_property_brand" IS '资产品牌';

-- ----------------------------
-- Table structure for oa_property_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_property_cate";
CREATE TABLE "public"."oa_property_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_property_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pid" int8 NOT NULL DEFAULT '0'::bigint,
  "sort" int4 NOT NULL DEFAULT 0,
  "desc" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_property_cate"."title" IS '分类名称';
COMMENT ON COLUMN "public"."oa_property_cate"."pid" IS '分类id';
COMMENT ON COLUMN "public"."oa_property_cate"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_property_cate"."desc" IS '分类说明';
COMMENT ON COLUMN "public"."oa_property_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_property_cate"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_property_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_property_cate"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_property_cate" IS '资产分类';

-- ----------------------------
-- Table structure for oa_property_repair
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_property_repair";
CREATE TABLE "public"."oa_property_repair" (
  "id" int8 NOT NULL DEFAULT nextval('oa_property_repair_id_seq'::regclass),
  "property_id" int8 NOT NULL DEFAULT '0'::bigint,
  "repair_time" int8 NOT NULL DEFAULT '0'::bigint,
  "cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "content" text COLLATE "pg_catalog"."default",
  "file_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "director_id" int4 NOT NULL DEFAULT 0,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_property_repair"."property_id" IS '资产id';
COMMENT ON COLUMN "public"."oa_property_repair"."repair_time" IS '维修日期';
COMMENT ON COLUMN "public"."oa_property_repair"."cost" IS '维修费用';
COMMENT ON COLUMN "public"."oa_property_repair"."content" IS '维修原因';
COMMENT ON COLUMN "public"."oa_property_repair"."file_ids" IS '附件ids,如:1,2,3';
COMMENT ON COLUMN "public"."oa_property_repair"."director_id" IS '跟进人';
COMMENT ON COLUMN "public"."oa_property_repair"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_property_repair"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_property_repair"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_property_repair"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_property_repair" IS '资产维修记录表';

-- ----------------------------
-- Table structure for oa_property_unit
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_property_unit";
CREATE TABLE "public"."oa_property_unit" (
  "id" int8 NOT NULL DEFAULT nextval('oa_property_unit_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "desc" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_property_unit"."title" IS '单位名称';
COMMENT ON COLUMN "public"."oa_property_unit"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_property_unit"."desc" IS '描述';
COMMENT ON COLUMN "public"."oa_property_unit"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_property_unit"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_property_unit"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_property_unit" IS '资产单位';

-- ----------------------------
-- Table structure for oa_purchase
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_purchase";
CREATE TABLE "public"."oa_purchase" (
  "id" int8 NOT NULL DEFAULT nextval('oa_purchase_id_seq'::regclass),
  "pid" int8 NOT NULL DEFAULT '0'::bigint,
  "code" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cate_id" int8 NOT NULL DEFAULT '0'::bigint,
  "types" int2 NOT NULL DEFAULT '1'::smallint,
  "subject_id" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "supplier_id" int8 NOT NULL DEFAULT '0'::bigint,
  "supplier" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "contact_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "contact_mobile" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "contact_address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "start_time" bigint NOT NULL DEFAULT 0,
  "end_time" bigint NOT NULL DEFAULT 0,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "prepared_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "sign_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "keeper_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "share_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "seal_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sign_time" bigint NOT NULL DEFAULT 0,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "content" text COLLATE "pg_catalog"."default",
  "stop_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "stop_time" bigint NOT NULL DEFAULT 0,
  "stop_remark" text COLLATE "pg_catalog"."default",
  "void_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "void_time" bigint NOT NULL DEFAULT 0,
  "void_remark" text COLLATE "pg_catalog"."default",
  "archive_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "archive_time" bigint NOT NULL DEFAULT 0,
  "remark" text COLLATE "pg_catalog"."default",
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_purchase"."pid" IS '父协议id';
COMMENT ON COLUMN "public"."oa_purchase"."code" IS '合同编号';
COMMENT ON COLUMN "public"."oa_purchase"."name" IS '合同名称';
COMMENT ON COLUMN "public"."oa_purchase"."cate_id" IS '分类id';
COMMENT ON COLUMN "public"."oa_purchase"."types" IS '合同性质:1普通采购2物品采购3服务采购';
COMMENT ON COLUMN "public"."oa_purchase"."subject_id" IS '签约主体';
COMMENT ON COLUMN "public"."oa_purchase"."supplier_id" IS '关联供应商ID';
COMMENT ON COLUMN "public"."oa_purchase"."supplier" IS '供应商名称';
COMMENT ON COLUMN "public"."oa_purchase"."contact_name" IS '供应商代表';
COMMENT ON COLUMN "public"."oa_purchase"."contact_mobile" IS '供应商电话';
COMMENT ON COLUMN "public"."oa_purchase"."contact_address" IS '供应商地址';
COMMENT ON COLUMN "public"."oa_purchase"."start_time" IS '合同开始时间';
COMMENT ON COLUMN "public"."oa_purchase"."end_time" IS '合同结束时间';
COMMENT ON COLUMN "public"."oa_purchase"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_purchase"."prepared_uid" IS '合同制定人';
COMMENT ON COLUMN "public"."oa_purchase"."sign_uid" IS '合同签订人';
COMMENT ON COLUMN "public"."oa_purchase"."keeper_uid" IS '合同保管人';
COMMENT ON COLUMN "public"."oa_purchase"."share_ids" IS '共享人员，如:1,2,3';
COMMENT ON COLUMN "public"."oa_purchase"."file_ids" IS '相关附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_purchase"."seal_ids" IS '盖章合同附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_purchase"."sign_time" IS '合同签订时间';
COMMENT ON COLUMN "public"."oa_purchase"."did" IS '合同所属部门';
COMMENT ON COLUMN "public"."oa_purchase"."cost" IS '合同金额';
COMMENT ON COLUMN "public"."oa_purchase"."content" IS '合同内容';
COMMENT ON COLUMN "public"."oa_purchase"."stop_uid" IS '中止人';
COMMENT ON COLUMN "public"."oa_purchase"."stop_time" IS '中止时间';
COMMENT ON COLUMN "public"."oa_purchase"."stop_remark" IS '中止备注信息';
COMMENT ON COLUMN "public"."oa_purchase"."void_uid" IS '作废人';
COMMENT ON COLUMN "public"."oa_purchase"."void_time" IS '作废时间';
COMMENT ON COLUMN "public"."oa_purchase"."void_remark" IS '作废备注信息';
COMMENT ON COLUMN "public"."oa_purchase"."archive_uid" IS '归档人';
COMMENT ON COLUMN "public"."oa_purchase"."archive_time" IS '归档时间';
COMMENT ON COLUMN "public"."oa_purchase"."remark" IS '备注信息';
COMMENT ON COLUMN "public"."oa_purchase"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_purchase"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_purchase"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_purchase"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_purchase"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_purchase"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_purchase"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_purchase"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_purchase"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_purchase"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_purchase"."check_time" IS '审核通过时间';
COMMENT ON TABLE "public"."oa_purchase" IS '采购合同表';

-- ----------------------------
-- Table structure for oa_purchased
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_purchased";
CREATE TABLE "public"."oa_purchased" (
  "id" int8 NOT NULL DEFAULT nextval('oa_purchased_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cate_id" int8 NOT NULL DEFAULT '0'::bigint,
  "thumb" int8 NOT NULL DEFAULT '0'::bigint,
  "code" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "barcode" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "unit" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "specs" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "brand" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "producer" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "purchase_price" numeric(15,2) NOT NULL DEFAULT 0.00,
  "sale_price" numeric(15,2) NOT NULL DEFAULT 0.00,
  "content" text COLLATE "pg_catalog"."default",
  "album_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "stock" int4 NOT NULL DEFAULT 0,
  "is_object" int2 NOT NULL DEFAULT '1'::smallint,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_purchased"."title" IS '采购品名称';
COMMENT ON COLUMN "public"."oa_purchased"."cate_id" IS '采购分类id';
COMMENT ON COLUMN "public"."oa_purchased"."thumb" IS '缩略图id';
COMMENT ON COLUMN "public"."oa_purchased"."code" IS '产品编码';
COMMENT ON COLUMN "public"."oa_purchased"."barcode" IS '条形码';
COMMENT ON COLUMN "public"."oa_purchased"."unit" IS '单位';
COMMENT ON COLUMN "public"."oa_purchased"."specs" IS '规格';
COMMENT ON COLUMN "public"."oa_purchased"."brand" IS '品牌';
COMMENT ON COLUMN "public"."oa_purchased"."producer" IS '生产商';
COMMENT ON COLUMN "public"."oa_purchased"."purchase_price" IS '采购价';
COMMENT ON COLUMN "public"."oa_purchased"."sale_price" IS '销售价';
COMMENT ON COLUMN "public"."oa_purchased"."content" IS '商品描述';
COMMENT ON COLUMN "public"."oa_purchased"."album_ids" IS '采购品相册ids,如:1,2,3';
COMMENT ON COLUMN "public"."oa_purchased"."file_ids" IS '采购品附件ids,如:1,2,3';
COMMENT ON COLUMN "public"."oa_purchased"."stock" IS '库存';
COMMENT ON COLUMN "public"."oa_purchased"."is_object" IS '是否是实物,1是2不是';
COMMENT ON COLUMN "public"."oa_purchased"."status" IS '状态：0禁用 1启用';
COMMENT ON COLUMN "public"."oa_purchased"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_purchased"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_purchased"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_purchased" IS '采购品表';

-- ----------------------------
-- Table structure for oa_purchased_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_purchased_cate";
CREATE TABLE "public"."oa_purchased_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_purchased_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pid" int8 NOT NULL DEFAULT '0'::bigint,
  "sort" int4 NOT NULL DEFAULT 0,
  "desc" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_purchased_cate"."title" IS '分类名称';
COMMENT ON COLUMN "public"."oa_purchased_cate"."pid" IS '分类id';
COMMENT ON COLUMN "public"."oa_purchased_cate"."sort" IS '排序：越大越靠前';
COMMENT ON COLUMN "public"."oa_purchased_cate"."desc" IS '分类说明';
COMMENT ON COLUMN "public"."oa_purchased_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_purchased_cate"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_purchased_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_purchased_cate"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_purchased_cate" IS '采购品分类';

-- ----------------------------
-- Table structure for oa_resume
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_resume";
CREATE TABLE "public"."oa_resume" (
  "id" int4 NOT NULL DEFAULT nextval('oa_resume_id_seq'::regclass),
  "resume_uuid" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "file_name" varchar(256) COLLATE "pg_catalog"."default" NOT NULL,
  "name" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "gender" varchar(16) COLLATE "pg_catalog"."default" NOT NULL,
  "age" int4 NOT NULL,
  "birth_date" varchar(32) COLLATE "pg_catalog"."default" NOT NULL,
  "phone" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "email" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "education" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "major" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "school" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "graduation_date" varchar(32) COLLATE "pg_catalog"."default" NOT NULL,
  "work_years" int4 NOT NULL,
  "current_company" varchar(256) COLLATE "pg_catalog"."default" NOT NULL,
  "current_position" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "technical_skills" text COLLATE "pg_catalog"."default" NOT NULL,
  "certifications" text COLLATE "pg_catalog"."default" NOT NULL,
  "tags" text COLLATE "pg_catalog"."default" NOT NULL,
  "full_text" text COLLATE "pg_catalog"."default" NOT NULL,
  "parse_time" int8 NOT NULL,
  "status" int2 NOT NULL,
  "source_type" int2 NOT NULL DEFAULT '1'::smallint,
  "source_id" int4 NOT NULL DEFAULT 0,
  "source_name" varchar(256) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "admin_id" int4 NOT NULL,
  "create_time" int8 NOT NULL,
  "update_time" int8 NOT NULL,
  "id_card_number" varchar(18) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "degree" varchar(32) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "school_system" varchar(16) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "study_form" varchar(32) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "id_card_address" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying
)
;
COMMENT ON COLUMN "public"."oa_resume"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_resume"."resume_uuid" IS '简历唯一UUID';
COMMENT ON COLUMN "public"."oa_resume"."file_name" IS '原始文件名';
COMMENT ON COLUMN "public"."oa_resume"."name" IS '姓名';
COMMENT ON COLUMN "public"."oa_resume"."gender" IS '性别';
COMMENT ON COLUMN "public"."oa_resume"."age" IS '年龄';
COMMENT ON COLUMN "public"."oa_resume"."birth_date" IS '出生日期';
COMMENT ON COLUMN "public"."oa_resume"."phone" IS '联系电话';
COMMENT ON COLUMN "public"."oa_resume"."email" IS '邮箱';
COMMENT ON COLUMN "public"."oa_resume"."education" IS '学历';
COMMENT ON COLUMN "public"."oa_resume"."major" IS '专业';
COMMENT ON COLUMN "public"."oa_resume"."school" IS '毕业院校';
COMMENT ON COLUMN "public"."oa_resume"."graduation_date" IS '毕业时间';
COMMENT ON COLUMN "public"."oa_resume"."work_years" IS '工作年限';
COMMENT ON COLUMN "public"."oa_resume"."current_company" IS '当前公司';
COMMENT ON COLUMN "public"."oa_resume"."current_position" IS '当前职位';
COMMENT ON COLUMN "public"."oa_resume"."technical_skills" IS '技术技能（JSON数组）';
COMMENT ON COLUMN "public"."oa_resume"."certifications" IS '证书（JSON数组）';
COMMENT ON COLUMN "public"."oa_resume"."tags" IS '标签（逗号分隔）';
COMMENT ON COLUMN "public"."oa_resume"."full_text" IS '简历全文';
COMMENT ON COLUMN "public"."oa_resume"."parse_time" IS '解析耗时(ms)';
COMMENT ON COLUMN "public"."oa_resume"."status" IS '状态:0删除,1正常';
COMMENT ON COLUMN "public"."oa_resume"."source_type" IS '来源类型:1独立简历,2投标文件简历';
COMMENT ON COLUMN "public"."oa_resume"."source_id" IS '来源ID（投标文件ID）';
COMMENT ON COLUMN "public"."oa_resume"."source_name" IS '来源名称';
COMMENT ON COLUMN "public"."oa_resume"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_resume"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_resume"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_resume"."id_card_number" IS '身份证号';
COMMENT ON COLUMN "public"."oa_resume"."degree" IS '学位（学士/硕士/博士）';
COMMENT ON COLUMN "public"."oa_resume"."school_system" IS '学制';
COMMENT ON COLUMN "public"."oa_resume"."study_form" IS '学习形式（全日制/非全日制等）';
COMMENT ON COLUMN "public"."oa_resume"."id_card_address" IS '身份证地址';
COMMENT ON TABLE "public"."oa_resume" IS '简历信息表';

-- ----------------------------
-- Table structure for oa_resume_project
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_resume_project";
CREATE TABLE "public"."oa_resume_project" (
  "id" int4 NOT NULL DEFAULT nextval('oa_resume_project_id_seq'::regclass),
  "resume_id" int4 NOT NULL,
  "project_name" varchar(256) COLLATE "pg_catalog"."default" NOT NULL,
  "role" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "start_date" varchar(32) COLLATE "pg_catalog"."default" NOT NULL,
  "end_date" varchar(32) COLLATE "pg_catalog"."default" NOT NULL,
  "description" text COLLATE "pg_catalog"."default" NOT NULL,
  "technologies" text COLLATE "pg_catalog"."default" NOT NULL,
  "sort" int4 NOT NULL,
  "create_time" int8 NOT NULL
)
;
COMMENT ON COLUMN "public"."oa_resume_project"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_resume_project"."resume_id" IS '简历ID';
COMMENT ON COLUMN "public"."oa_resume_project"."project_name" IS '项目名称';
COMMENT ON COLUMN "public"."oa_resume_project"."role" IS '项目角色';
COMMENT ON COLUMN "public"."oa_resume_project"."start_date" IS '开始时间';
COMMENT ON COLUMN "public"."oa_resume_project"."end_date" IS '结束时间';
COMMENT ON COLUMN "public"."oa_resume_project"."description" IS '项目描述';
COMMENT ON COLUMN "public"."oa_resume_project"."technologies" IS '使用技术（JSON数组）';
COMMENT ON COLUMN "public"."oa_resume_project"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_resume_project"."create_time" IS '创建时间';
COMMENT ON TABLE "public"."oa_resume_project" IS '简历项目经验表';

-- ----------------------------
-- Table structure for oa_resume_work
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_resume_work";
CREATE TABLE "public"."oa_resume_work" (
  "id" int4 NOT NULL DEFAULT nextval('oa_resume_work_id_seq'::regclass),
  "resume_id" int4 NOT NULL,
  "company" varchar(256) COLLATE "pg_catalog"."default" NOT NULL,
  "position" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "start_date" varchar(32) COLLATE "pg_catalog"."default" NOT NULL,
  "end_date" varchar(32) COLLATE "pg_catalog"."default" NOT NULL,
  "description" text COLLATE "pg_catalog"."default" NOT NULL,
  "sort" int4 NOT NULL,
  "create_time" int8 NOT NULL
)
;
COMMENT ON COLUMN "public"."oa_resume_work"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_resume_work"."resume_id" IS '简历ID';
COMMENT ON COLUMN "public"."oa_resume_work"."company" IS '公司名称';
COMMENT ON COLUMN "public"."oa_resume_work"."position" IS '职位';
COMMENT ON COLUMN "public"."oa_resume_work"."start_date" IS '开始时间';
COMMENT ON COLUMN "public"."oa_resume_work"."end_date" IS '结束时间';
COMMENT ON COLUMN "public"."oa_resume_work"."description" IS '工作描述';
COMMENT ON COLUMN "public"."oa_resume_work"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_resume_work"."create_time" IS '创建时间';
COMMENT ON TABLE "public"."oa_resume_work" IS '简历工作经历表';

-- ----------------------------
-- Table structure for oa_rewards
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_rewards";
CREATE TABLE "public"."oa_rewards" (
  "id" int8 NOT NULL DEFAULT nextval('oa_rewards_id_seq'::regclass),
  "uid" int4 NOT NULL DEFAULT 0,
  "types" int4 NOT NULL DEFAULT 0,
  "rewards_cate" int4 NOT NULL DEFAULT 0,
  "rewards_time" int8 NOT NULL DEFAULT '0'::bigint,
  "cost" numeric(15,2) NOT NULL DEFAULT 0.00,
  "thing" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int4 NOT NULL DEFAULT 1,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "remark" text COLLATE "pg_catalog"."default",
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_rewards"."uid" IS '员工ID';
COMMENT ON COLUMN "public"."oa_rewards"."types" IS '奖罚类型:1奖励2惩罚';
COMMENT ON COLUMN "public"."oa_rewards"."rewards_cate" IS '奖罚项目';
COMMENT ON COLUMN "public"."oa_rewards"."rewards_time" IS '奖罚日期';
COMMENT ON COLUMN "public"."oa_rewards"."cost" IS '金额';
COMMENT ON COLUMN "public"."oa_rewards"."thing" IS '物品';
COMMENT ON COLUMN "public"."oa_rewards"."status" IS '状态:1未执行2已执行';
COMMENT ON COLUMN "public"."oa_rewards"."file_ids" IS '附件';
COMMENT ON COLUMN "public"."oa_rewards"."remark" IS '备注说明';
COMMENT ON COLUMN "public"."oa_rewards"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_rewards"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_rewards"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_rewards"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_rewards" IS '员工奖罚表';

-- ----------------------------
-- Table structure for oa_rewards_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_rewards_cate";
CREATE TABLE "public"."oa_rewards_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_rewards_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" bigint NOT NULL DEFAULT 0,
  "update_time" bigint NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_rewards_cate"."title" IS '奖罚项目名称';
COMMENT ON COLUMN "public"."oa_rewards_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_rewards_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_rewards_cate"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_rewards_cate" IS '奖罚项目';

-- ----------------------------
-- Table structure for oa_schedule
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_schedule";
CREATE TABLE "public"."oa_schedule" (
  "id" int8 NOT NULL DEFAULT nextval('oa_schedule_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cid" int8 NOT NULL DEFAULT '1'::bigint,
  "cmid" int8 NOT NULL DEFAULT '0'::bigint,
  "ptid" int8 NOT NULL DEFAULT '0'::bigint,
  "tid" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "start_time" int8 NOT NULL DEFAULT '0'::bigint,
  "end_time" int8 NOT NULL DEFAULT '0'::bigint,
  "labor_time" numeric(15,2) NOT NULL DEFAULT 0.00,
  "labor_type" int4 NOT NULL DEFAULT 0,
  "remark" text COLLATE "pg_catalog"."default" NOT NULL,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_schedule"."title" IS '工作记录主题';
COMMENT ON COLUMN "public"."oa_schedule"."cid" IS '预设字段:关联工作内容类型ID';
COMMENT ON COLUMN "public"."oa_schedule"."cmid" IS '预设字段:关联客户ID';
COMMENT ON COLUMN "public"."oa_schedule"."ptid" IS '预设字段:关联项目ID';
COMMENT ON COLUMN "public"."oa_schedule"."tid" IS '预设字段:关联任务ID';
COMMENT ON COLUMN "public"."oa_schedule"."admin_id" IS '关联创建员工ID';
COMMENT ON COLUMN "public"."oa_schedule"."did" IS '所属部门';
COMMENT ON COLUMN "public"."oa_schedule"."start_time" IS '开始时间';
COMMENT ON COLUMN "public"."oa_schedule"."end_time" IS '结束时间';
COMMENT ON COLUMN "public"."oa_schedule"."labor_time" IS '工时';
COMMENT ON COLUMN "public"."oa_schedule"."labor_type" IS '工作类型:1案头2外勤';
COMMENT ON COLUMN "public"."oa_schedule"."remark" IS '描述';
COMMENT ON COLUMN "public"."oa_schedule"."file_ids" IS '相关附件';
COMMENT ON COLUMN "public"."oa_schedule"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_schedule"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_schedule"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_schedule" IS '工作记录';

-- ----------------------------
-- Table structure for oa_seal
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_seal";
CREATE TABLE "public"."oa_seal" (
  "id" int8 NOT NULL DEFAULT nextval('oa_seal_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "seal_cate_id" int4 NOT NULL DEFAULT 0,
  "content" text COLLATE "pg_catalog"."default",
  "file_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "did" int4 NOT NULL DEFAULT 0,
  "num" int4 NOT NULL DEFAULT 0,
  "use_time" int8 NOT NULL DEFAULT '0'::bigint,
  "is_borrow" int4 NOT NULL DEFAULT 0,
  "start_time" int8 NOT NULL DEFAULT '0'::bigint,
  "end_time" int8 NOT NULL DEFAULT '0'::bigint,
  "status" int2 NOT NULL DEFAULT '0'::smallint,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "seal_status" int2 NOT NULL DEFAULT '0'::smallint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_seal"."title" IS '用章申请主题';
COMMENT ON COLUMN "public"."oa_seal"."seal_cate_id" IS '印章类型';
COMMENT ON COLUMN "public"."oa_seal"."content" IS '盖章内容';
COMMENT ON COLUMN "public"."oa_seal"."file_ids" IS '附件ids,如:1,2,3';
COMMENT ON COLUMN "public"."oa_seal"."did" IS '用印部门';
COMMENT ON COLUMN "public"."oa_seal"."num" IS '盖章次数';
COMMENT ON COLUMN "public"."oa_seal"."use_time" IS '预期用印日期';
COMMENT ON COLUMN "public"."oa_seal"."is_borrow" IS '印章是否外借:0,1';
COMMENT ON COLUMN "public"."oa_seal"."start_time" IS '印章借用日期';
COMMENT ON COLUMN "public"."oa_seal"."end_time" IS '结束借用日期';
COMMENT ON COLUMN "public"."oa_seal"."status" IS '状态:0待使用,1已使用(已外借),2已结束归还';
COMMENT ON COLUMN "public"."oa_seal"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_seal"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_seal"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_seal"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_seal"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_seal"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_seal"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_seal"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_seal"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_seal"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_seal"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_seal"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_seal"."seal_status" IS '用章状态:空闲:0,在用:1';
COMMENT ON COLUMN "public"."oa_seal"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_seal" IS '用章申请表';

-- ----------------------------
-- Table structure for oa_seal_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_seal_cate";
CREATE TABLE "public"."oa_seal_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_seal_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "dids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "keep_uid" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_seal_cate"."title" IS '印章名称';
COMMENT ON COLUMN "public"."oa_seal_cate"."dids" IS '应用部门';
COMMENT ON COLUMN "public"."oa_seal_cate"."keep_uid" IS '保管人';
COMMENT ON COLUMN "public"."oa_seal_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_seal_cate"."remark" IS '用途简述';
COMMENT ON COLUMN "public"."oa_seal_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_seal_cate"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_seal_cate" IS '印章类型';

-- ----------------------------
-- Table structure for oa_service_customer_settlement
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_service_customer_settlement";
CREATE TABLE "public"."oa_service_customer_settlement" (
  "id" int4 NOT NULL DEFAULT nextval('oa_service_customer_settlement_id_seq'::regclass),
  "stat_year" int2 NOT NULL DEFAULT '0'::smallint,
  "stat_month" int2 NOT NULL DEFAULT '0'::smallint,
  "customer_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "employee_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "position_name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "level_name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "unit_price" numeric(15,2) NOT NULL DEFAULT 0.00,
  "actual_attendance_days" numeric(10,2) NOT NULL DEFAULT 0.00,
  "leave_days" numeric(10,2) NOT NULL DEFAULT 0.00,
  "overtime_days" numeric(10,2) NOT NULL DEFAULT 0.00,
  "comp_off_days" numeric(10,2) NOT NULL DEFAULT 0.00,
  "payable_amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "settled_amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "is_settled" int2 NOT NULL DEFAULT '0'::smallint,
  "remark" varchar(1000) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''''''::character varying,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."id" IS '主键ID';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."stat_year" IS '年度，如 2026';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."stat_month" IS '月份，1-12';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."customer_name" IS '客户名称';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."employee_name" IS '姓名';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."position_name" IS '职位';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."level_name" IS '级别';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."unit_price" IS '单价（元）';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."actual_attendance_days" IS '实际出勤（天）';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."leave_days" IS '请假（天）';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."overtime_days" IS '加班（天）';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."comp_off_days" IS '调休（天）';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."payable_amount" IS '实际应结算费用（元）';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."settled_amount" IS '实际结算费用（元）';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."is_settled" IS '是否结算：0否 1是';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."create_time" IS '创建时间（秒）';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."update_time" IS '更新时间（秒）';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."delete_time" IS '删除时间（秒）';
COMMENT ON COLUMN "public"."oa_service_customer_settlement"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_service_customer_settlement" IS '服务客户结算表';

-- ----------------------------
-- Table structure for oa_services
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_services";
CREATE TABLE "public"."oa_services" (
  "id" int8 NOT NULL DEFAULT nextval('oa_services_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "cate_id" int8 NOT NULL DEFAULT '0'::bigint,
  "price" numeric(15,2) NOT NULL DEFAULT 0.00,
  "content" text COLLATE "pg_catalog"."default",
  "sort" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_services"."title" IS '服务名称';
COMMENT ON COLUMN "public"."oa_services"."cate_id" IS '服务分类id';
COMMENT ON COLUMN "public"."oa_services"."price" IS '服务费用';
COMMENT ON COLUMN "public"."oa_services"."content" IS '服务描述';
COMMENT ON COLUMN "public"."oa_services"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_services"."status" IS '状态：0禁用 1启用';
COMMENT ON COLUMN "public"."oa_services"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_services"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_services"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_services" IS '服务表';

-- ----------------------------
-- Table structure for oa_social_security
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_social_security";
CREATE TABLE "public"."oa_social_security" (
  "id" int4 NOT NULL DEFAULT nextval('oa_social_security_id_seq'::regclass),
  "city" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "project_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "social_date" int4 NOT NULL DEFAULT 15,
  "create_by" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "create_by_id" int4 NOT NULL DEFAULT 0,
  "manager" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "manager_id" int4 NOT NULL DEFAULT 0,
  "status" int4 NOT NULL DEFAULT 1,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "city_id" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "remark" text COLLATE "pg_catalog"."default",
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_social_security"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_social_security"."city" IS '所在城市';
COMMENT ON COLUMN "public"."oa_social_security"."project_name" IS '项目名称';
COMMENT ON COLUMN "public"."oa_social_security"."social_date" IS '社保日期(每月几号)';
COMMENT ON COLUMN "public"."oa_social_security"."create_by" IS '创建人';
COMMENT ON COLUMN "public"."oa_social_security"."create_by_id" IS '创建人ID';
COMMENT ON COLUMN "public"."oa_social_security"."manager" IS '负责人';
COMMENT ON COLUMN "public"."oa_social_security"."manager_id" IS '负责人ID';
COMMENT ON COLUMN "public"."oa_social_security"."status" IS '状态：1正常，0终止';
COMMENT ON COLUMN "public"."oa_social_security"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_social_security"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_social_security"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_social_security"."city_id" IS '城市ID(多ID逗号分隔)';
COMMENT ON COLUMN "public"."oa_social_security"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_social_security"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_social_security" IS '社保信息表';

-- ----------------------------
-- Table structure for oa_social_security_user
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_social_security_user";
CREATE TABLE "public"."oa_social_security_user" (
  "id" int4 NOT NULL DEFAULT nextval('oa_social_security_user_id_seq'::regclass),
  "social_id" int4 NOT NULL DEFAULT 0,
  "user_id" int4 NOT NULL DEFAULT 0,
  "status" int4 NOT NULL DEFAULT 1,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_social_security_user"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_social_security_user"."social_id" IS '社保信息ID';
COMMENT ON COLUMN "public"."oa_social_security_user"."user_id" IS '员工ID';
COMMENT ON COLUMN "public"."oa_social_security_user"."status" IS '状态：1参保，0减员';
COMMENT ON COLUMN "public"."oa_social_security_user"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_social_security_user"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_social_security_user"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_social_security_user"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_social_security_user" IS '社保关联人员表';

-- ----------------------------
-- Table structure for oa_step
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_step";
CREATE TABLE "public"."oa_step" (
  "id" int8 NOT NULL DEFAULT nextval('oa_step_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_step"."title" IS '步骤名称';
COMMENT ON COLUMN "public"."oa_step"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_step"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_step"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_step"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_step"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_step" IS '步骤表';

-- ----------------------------
-- Table structure for oa_supplier
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_supplier";
CREATE TABLE "public"."oa_supplier" (
  "id" int8 NOT NULL DEFAULT nextval('oa_supplier_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "code" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "phone" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "email" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "products" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "tax_num" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "tax_mobile" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "tax_address" varchar(200) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "tax_bank" varchar(60) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "tax_banksn" varchar(60) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_license_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_idcard_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_bankcard_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_openbank_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "tax_rate" numeric(15,2) NOT NULL DEFAULT 0.00,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "sort" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int4 NOT NULL DEFAULT 0,
  "update_time" int4 NOT NULL DEFAULT 0,
  "delete_time" int4 NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_supplier"."title" IS '供应商名称';
COMMENT ON COLUMN "public"."oa_supplier"."code" IS '供应商编号';
COMMENT ON COLUMN "public"."oa_supplier"."phone" IS '供应商电话';
COMMENT ON COLUMN "public"."oa_supplier"."email" IS '供应商邮箱';
COMMENT ON COLUMN "public"."oa_supplier"."address" IS '供应商联系地址';
COMMENT ON COLUMN "public"."oa_supplier"."file_ids" IS '附件ids,如:1,2,3';
COMMENT ON COLUMN "public"."oa_supplier"."products" IS '供应商商品';
COMMENT ON COLUMN "public"."oa_supplier"."content" IS '供应商描述';
COMMENT ON COLUMN "public"."oa_supplier"."status" IS '供应商状态：0禁用,1启用';
COMMENT ON COLUMN "public"."oa_supplier"."tax_num" IS '纳税人识别号';
COMMENT ON COLUMN "public"."oa_supplier"."tax_mobile" IS '开票电话';
COMMENT ON COLUMN "public"."oa_supplier"."tax_address" IS '开票地址';
COMMENT ON COLUMN "public"."oa_supplier"."tax_bank" IS '开户银行';
COMMENT ON COLUMN "public"."oa_supplier"."tax_banksn" IS '银行帐号';
COMMENT ON COLUMN "public"."oa_supplier"."file_license_ids" IS '营业执照附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_supplier"."file_idcard_ids" IS '身份证附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_supplier"."file_bankcard_ids" IS '银行卡附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_supplier"."file_openbank_ids" IS '开户行附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_supplier"."tax_rate" IS '税率';
COMMENT ON COLUMN "public"."oa_supplier"."admin_id" IS '录入人';
COMMENT ON COLUMN "public"."oa_supplier"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_supplier"."create_time" IS '添加时间';
COMMENT ON COLUMN "public"."oa_supplier"."update_time" IS '修改时间';
COMMENT ON COLUMN "public"."oa_supplier"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_supplier" IS '供应商表';

-- ----------------------------
-- Table structure for oa_supplier_contact
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_supplier_contact";
CREATE TABLE "public"."oa_supplier_contact" (
  "id" int8 NOT NULL DEFAULT nextval('oa_supplier_contact_id_seq'::regclass),
  "sid" int8 NOT NULL DEFAULT '0'::bigint,
  "is_default" int8 NOT NULL DEFAULT '0'::bigint,
  "name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sex" int2 NOT NULL DEFAULT '0'::smallint,
  "mobile" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "qq" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "wechat" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "email" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "nickname" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "department" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "position" varchar(50) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int4 NOT NULL DEFAULT 0,
  "update_time" int4 NOT NULL DEFAULT 0,
  "delete_time" int4 NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_supplier_contact"."sid" IS '供应商ID';
COMMENT ON COLUMN "public"."oa_supplier_contact"."is_default" IS '是否是第一联系人';
COMMENT ON COLUMN "public"."oa_supplier_contact"."name" IS '姓名';
COMMENT ON COLUMN "public"."oa_supplier_contact"."sex" IS '用户性别:0未知,1男,2女';
COMMENT ON COLUMN "public"."oa_supplier_contact"."mobile" IS '手机号码';
COMMENT ON COLUMN "public"."oa_supplier_contact"."qq" IS 'QQ号';
COMMENT ON COLUMN "public"."oa_supplier_contact"."wechat" IS '微信号';
COMMENT ON COLUMN "public"."oa_supplier_contact"."email" IS '邮件地址';
COMMENT ON COLUMN "public"."oa_supplier_contact"."nickname" IS '称谓';
COMMENT ON COLUMN "public"."oa_supplier_contact"."department" IS '部门';
COMMENT ON COLUMN "public"."oa_supplier_contact"."position" IS '职务';
COMMENT ON COLUMN "public"."oa_supplier_contact"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_supplier_contact"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_supplier_contact"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_supplier_contact"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_supplier_contact" IS '供应商联系人表';

-- ----------------------------
-- Table structure for oa_talent
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_talent";
CREATE TABLE "public"."oa_talent" (
  "id" int8 NOT NULL DEFAULT nextval('oa_talent_id_seq'::regclass),
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "email" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "mobile" int8 NOT NULL DEFAULT '0'::bigint,
  "sex" int4 NOT NULL DEFAULT 0,
  "to_did" int4 NOT NULL DEFAULT 0,
  "to_dids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "thumb" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "position_id" int4 NOT NULL DEFAULT 0,
  "type" int4 NOT NULL DEFAULT 0,
  "position_name" int4 NOT NULL DEFAULT 0,
  "position_rank" int4 NOT NULL DEFAULT 0,
  "job_number" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "birthday" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pid" int4 NOT NULL DEFAULT 0,
  "work_date" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "work_location" int4 NOT NULL DEFAULT 0,
  "native_place" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "nation" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "home_address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "current_address" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "contact" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "contact_mobile" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "resident_type" int4 NOT NULL DEFAULT 0,
  "resident_place" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "graduate_school" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "graduate_day" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '毕业日期'::character varying,
  "political" int4 NOT NULL DEFAULT 1,
  "marital_status" int4 NOT NULL DEFAULT 1,
  "idcard" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "education" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "speciality" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "bank_account" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "social_account" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "salary" int4 NOT NULL DEFAULT 0,
  "salary_remark" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "reference_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "reference_rel" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "reference_mobile" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "desc" text COLLATE "pg_catalog"."default",
  "remark" varchar(1000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "entry_time" int8 NOT NULL DEFAULT '0'::bigint,
  "is_staff" int4 NOT NULL DEFAULT 1,
  "status" int4 NOT NULL DEFAULT 1,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "did" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "talent_id" int4 NOT NULL DEFAULT 0
)
;
COMMENT ON COLUMN "public"."oa_talent"."name" IS '姓名';
COMMENT ON COLUMN "public"."oa_talent"."email" IS '电子邮箱';
COMMENT ON COLUMN "public"."oa_talent"."mobile" IS '手机号码';
COMMENT ON COLUMN "public"."oa_talent"."sex" IS '性别:1男,2女';
COMMENT ON COLUMN "public"."oa_talent"."to_did" IS '所属部门';
COMMENT ON COLUMN "public"."oa_talent"."to_dids" IS '次部门';
COMMENT ON COLUMN "public"."oa_talent"."thumb" IS '头像';
COMMENT ON COLUMN "public"."oa_talent"."position_id" IS '职位id';
COMMENT ON COLUMN "public"."oa_talent"."type" IS '员工类型:0未设置,1正式,2试用,3实习';
COMMENT ON COLUMN "public"."oa_talent"."position_name" IS '应聘职务';
COMMENT ON COLUMN "public"."oa_talent"."position_rank" IS '应聘职级';
COMMENT ON COLUMN "public"."oa_talent"."job_number" IS '工号';
COMMENT ON COLUMN "public"."oa_talent"."birthday" IS '生日';
COMMENT ON COLUMN "public"."oa_talent"."pid" IS '上级领导';
COMMENT ON COLUMN "public"."oa_talent"."work_date" IS '开始工作时间';
COMMENT ON COLUMN "public"."oa_talent"."work_location" IS '工作地点';
COMMENT ON COLUMN "public"."oa_talent"."native_place" IS '籍贯';
COMMENT ON COLUMN "public"."oa_talent"."nation" IS '民族';
COMMENT ON COLUMN "public"."oa_talent"."home_address" IS '家庭地址';
COMMENT ON COLUMN "public"."oa_talent"."current_address" IS '现居地址';
COMMENT ON COLUMN "public"."oa_talent"."contact" IS '紧急联系人';
COMMENT ON COLUMN "public"."oa_talent"."contact_mobile" IS '紧急联系人电话';
COMMENT ON COLUMN "public"."oa_talent"."resident_type" IS '户口性质:1农村户口,2城镇户口';
COMMENT ON COLUMN "public"."oa_talent"."resident_place" IS '户口所在地';
COMMENT ON COLUMN "public"."oa_talent"."graduate_school" IS '毕业学校';
COMMENT ON COLUMN "public"."oa_talent"."political" IS '政治面貌:1中共党员,2团员';
COMMENT ON COLUMN "public"."oa_talent"."marital_status" IS '婚姻状况:1未婚,2已婚,3离异';
COMMENT ON COLUMN "public"."oa_talent"."idcard" IS '身份证';
COMMENT ON COLUMN "public"."oa_talent"."education" IS '学位';
COMMENT ON COLUMN "public"."oa_talent"."speciality" IS '专业';
COMMENT ON COLUMN "public"."oa_talent"."bank_account" IS '银行卡号';
COMMENT ON COLUMN "public"."oa_talent"."social_account" IS '社保账号';
COMMENT ON COLUMN "public"."oa_talent"."salary" IS '期望薪资';
COMMENT ON COLUMN "public"."oa_talent"."salary_remark" IS '薪资备注';
COMMENT ON COLUMN "public"."oa_talent"."reference_name" IS '推荐人姓名';
COMMENT ON COLUMN "public"."oa_talent"."reference_rel" IS '推荐人关系';
COMMENT ON COLUMN "public"."oa_talent"."reference_mobile" IS '推荐人联系方式';
COMMENT ON COLUMN "public"."oa_talent"."file_ids" IS '档案附件';
COMMENT ON COLUMN "public"."oa_talent"."desc" IS '个人简介';
COMMENT ON COLUMN "public"."oa_talent"."remark" IS '入职评语';
COMMENT ON COLUMN "public"."oa_talent"."entry_time" IS '入职时间';
COMMENT ON COLUMN "public"."oa_talent"."is_staff" IS '身份类型:1普通员工,2劳务派遣';
COMMENT ON COLUMN "public"."oa_talent"."status" IS '状态:1正常,2已入职';
COMMENT ON COLUMN "public"."oa_talent"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_talent"."did" IS '创建部门';
COMMENT ON COLUMN "public"."oa_talent"."create_time" IS '申请时间';
COMMENT ON COLUMN "public"."oa_talent"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_talent"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_talent"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_talent"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_talent"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_talent"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_talent"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_talent"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_talent"."update_time" IS '更新信息时间';
COMMENT ON COLUMN "public"."oa_talent"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_talent"."talent_id" IS '入职申请id';
COMMENT ON TABLE "public"."oa_talent" IS '入职申请表';

-- ----------------------------
-- Table structure for oa_template
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_template";
CREATE TABLE "public"."oa_template" (
  "id" int8 NOT NULL DEFAULT nextval('oa_template_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "types" int2 NOT NULL DEFAULT '1'::smallint,
  "check_types" int4 NOT NULL DEFAULT 0,
  "remark" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "msg_link" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "msg_title_0" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "msg_content_0" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "msg_title_1" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "msg_content_1" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "msg_title_2" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "msg_content_2" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "msg_title_3" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "msg_content_3" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "email_link" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "admin_id" int4 NOT NULL DEFAULT 0,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_template"."title" IS '消息模板名称';
COMMENT ON COLUMN "public"."oa_template"."name" IS '权限标识唯一，字母';
COMMENT ON COLUMN "public"."oa_template"."types" IS '类型:1普通消息,2审批消息';
COMMENT ON COLUMN "public"."oa_template"."check_types" IS '审批类型:0';
COMMENT ON COLUMN "public"."oa_template"."remark" IS '备注描述，使用场景等';
COMMENT ON COLUMN "public"."oa_template"."msg_link" IS '消息模板链接(审批申请)';
COMMENT ON COLUMN "public"."oa_template"."msg_title_0" IS '消息模板标题(审批申请发审批人)';
COMMENT ON COLUMN "public"."oa_template"."msg_content_0" IS '消息模板内容(审批申请发审批人)';
COMMENT ON COLUMN "public"."oa_template"."msg_title_1" IS '消息模板标题(审批通过发申请人)';
COMMENT ON COLUMN "public"."oa_template"."msg_content_1" IS '消息模板内容(审批通过发申请人)';
COMMENT ON COLUMN "public"."oa_template"."msg_title_2" IS '消息模板标题(审批拒绝发申请人)';
COMMENT ON COLUMN "public"."oa_template"."msg_content_2" IS '消息模板内容(审批拒绝发申请人)';
COMMENT ON COLUMN "public"."oa_template"."msg_title_3" IS '消息模板标题(审批通过发抄送人)';
COMMENT ON COLUMN "public"."oa_template"."msg_content_3" IS '消息模板内容(审批通过发抄送人)';
COMMENT ON COLUMN "public"."oa_template"."email_link" IS '邮箱消息模板链接';
COMMENT ON COLUMN "public"."oa_template"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_template"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_template"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_template"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_template"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_template" IS '消息模板表';

-- ----------------------------
-- Table structure for oa_tender_document
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_tender_document";
CREATE TABLE "public"."oa_tender_document" (
  "id" int4 NOT NULL DEFAULT nextval('oa_tender_document_id_seq'::regclass),
  "tender_uuid" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "file_name" varchar(256) COLLATE "pg_catalog"."default" NOT NULL,
  "tender_name" varchar(256) COLLATE "pg_catalog"."default" NOT NULL,
  "tender_code" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "company_name" varchar(256) COLLATE "pg_catalog"."default" NOT NULL,
  "total_pages" int4 NOT NULL,
  "status" int2 NOT NULL,
  "requirements_json" text COLLATE "pg_catalog"."default" NOT NULL,
  "score_standard_json" text COLLATE "pg_catalog"."default" NOT NULL,
  "file_path" varchar(500) COLLATE "pg_catalog"."default" NOT NULL,
  "generated_file_path" varchar(500) COLLATE "pg_catalog"."default" NOT NULL,
  "admin_id" int4 NOT NULL,
  "create_time" int8 NOT NULL,
  "update_time" int8 NOT NULL
)
;
COMMENT ON COLUMN "public"."oa_tender_document"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_tender_document"."tender_uuid" IS '招标文件UUID';
COMMENT ON COLUMN "public"."oa_tender_document"."file_name" IS '原始文件名';
COMMENT ON COLUMN "public"."oa_tender_document"."tender_name" IS '招标项目名称';
COMMENT ON COLUMN "public"."oa_tender_document"."tender_code" IS '招标编号';
COMMENT ON COLUMN "public"."oa_tender_document"."company_name" IS '招标单位';
COMMENT ON COLUMN "public"."oa_tender_document"."total_pages" IS '总页数';
COMMENT ON COLUMN "public"."oa_tender_document"."status" IS '状态:0已解析,1匹配中,2已完成';
COMMENT ON COLUMN "public"."oa_tender_document"."requirements_json" IS '人员配置要求JSON';
COMMENT ON COLUMN "public"."oa_tender_document"."score_standard_json" IS '评标标准JSON';
COMMENT ON COLUMN "public"."oa_tender_document"."file_path" IS '原始文件路径';
COMMENT ON COLUMN "public"."oa_tender_document"."generated_file_path" IS '生成的投标文件路径';
COMMENT ON COLUMN "public"."oa_tender_document"."admin_id" IS '创建人';
COMMENT ON COLUMN "public"."oa_tender_document"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_tender_document"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_tender_document" IS '招标文件信息表';

-- ----------------------------
-- Table structure for oa_tender_requirement
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_tender_requirement";
CREATE TABLE "public"."oa_tender_requirement" (
  "id" int4 NOT NULL DEFAULT nextval('oa_tender_requirement_id_seq'::regclass),
  "tender_id" int4 NOT NULL,
  "requirement_type" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "requirement_key" varchar(128) COLLATE "pg_catalog"."default" NOT NULL,
  "operator" varchar(32) COLLATE "pg_catalog"."default" NOT NULL,
  "requirement_value" varchar(500) COLLATE "pg_catalog"."default" NOT NULL,
  "score_weight" numeric(5,2) NOT NULL,
  "description" text COLLATE "pg_catalog"."default" NOT NULL,
  "create_time" int8 NOT NULL
)
;
COMMENT ON COLUMN "public"."oa_tender_requirement"."id" IS 'ID';
COMMENT ON COLUMN "public"."oa_tender_requirement"."tender_id" IS '关联招标文件ID';
COMMENT ON COLUMN "public"."oa_tender_requirement"."requirement_type" IS '要求类型:学历/工作/技能/证书/业绩';
COMMENT ON COLUMN "public"."oa_tender_requirement"."requirement_key" IS '要求键:education/work_years/skills/certificates';
COMMENT ON COLUMN "public"."oa_tender_requirement"."operator" IS '运算符:eq/gte/lte/contains/in';
COMMENT ON COLUMN "public"."oa_tender_requirement"."requirement_value" IS '要求值';
COMMENT ON COLUMN "public"."oa_tender_requirement"."score_weight" IS '评分权重(0-100)';
COMMENT ON COLUMN "public"."oa_tender_requirement"."description" IS '要求描述';
COMMENT ON COLUMN "public"."oa_tender_requirement"."create_time" IS '创建时间';
COMMENT ON TABLE "public"."oa_tender_requirement" IS '招标要求明细表';

-- ----------------------------
-- Table structure for oa_third_message
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_third_message";
CREATE TABLE "public"."oa_third_message" (
  "id" int8 NOT NULL DEFAULT nextval('oa_third_message_id_seq'::regclass),
  "msgtype" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "types" int2 DEFAULT '0'::smallint,
  "uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "dids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "pids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "content" text COLLATE "pg_catalog"."default",
  "send_time" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_third_message"."msgtype" IS '消息类型,email,weixin,mobile';
COMMENT ON COLUMN "public"."oa_third_message"."types" IS '接收人类型：1人员,2部门,3岗位,4全部';
COMMENT ON COLUMN "public"."oa_third_message"."uids" IS '人员ids';
COMMENT ON COLUMN "public"."oa_third_message"."dids" IS '部门ids';
COMMENT ON COLUMN "public"."oa_third_message"."pids" IS '岗位ids';
COMMENT ON COLUMN "public"."oa_third_message"."content" IS '消息内容';
COMMENT ON COLUMN "public"."oa_third_message"."send_time" IS '发送日期';
COMMENT ON COLUMN "public"."oa_third_message"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_third_message"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_third_message"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_third_message" IS '第三方发消息表';

-- ----------------------------
-- Table structure for oa_ticket
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_ticket";
CREATE TABLE "public"."oa_ticket" (
  "id" int8 NOT NULL DEFAULT nextval('oa_ticket_id_seq'::regclass),
  "code" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "supplier_id" int8 NOT NULL DEFAULT '0'::bigint,
  "purchase_id" int8 NOT NULL DEFAULT '0'::bigint,
  "customer_id" int8 NOT NULL DEFAULT '0'::bigint,
  "project_id" int8 NOT NULL DEFAULT '0'::bigint,
  "amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "did" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "open_status" int2 DEFAULT '1'::smallint,
  "open_time" bigint NOT NULL DEFAULT 0,
  "invoice_type" int2 DEFAULT '0'::smallint,
  "invoice_subject" int8 NOT NULL DEFAULT '0'::bigint,
  "invoice_title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_tax" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_phone" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_address" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_bank" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_account" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "invoice_banking" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "other_file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "remark" text COLLATE "pg_catalog"."default",
  "pay_amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "cash_type" int8 DEFAULT '1'::bigint,
  "pay_status" int2 DEFAULT '0'::smallint,
  "pay_time" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_ticket"."code" IS '发票号码';
COMMENT ON COLUMN "public"."oa_ticket"."supplier_id" IS '关联供应商ID';
COMMENT ON COLUMN "public"."oa_ticket"."purchase_id" IS '关联采购合同协议ID';
COMMENT ON COLUMN "public"."oa_ticket"."customer_id" IS '关联客户ID';
COMMENT ON COLUMN "public"."oa_ticket"."project_id" IS '关联项目ID';
COMMENT ON COLUMN "public"."oa_ticket"."amount" IS '发票金额';
COMMENT ON COLUMN "public"."oa_ticket"."did" IS '发票接受部门';
COMMENT ON COLUMN "public"."oa_ticket"."admin_id" IS '发票接受人';
COMMENT ON COLUMN "public"."oa_ticket"."open_status" IS '开票状态：1正常 2已作废';
COMMENT ON COLUMN "public"."oa_ticket"."open_time" IS '发票开具时间';
COMMENT ON COLUMN "public"."oa_ticket"."invoice_type" IS '发票类型：1增值税专用发票,2普通发票,3专用发票';
COMMENT ON COLUMN "public"."oa_ticket"."invoice_subject" IS '关联发票主体ID';
COMMENT ON COLUMN "public"."oa_ticket"."invoice_title" IS '开票抬头';
COMMENT ON COLUMN "public"."oa_ticket"."invoice_tax" IS '纳税人识别号';
COMMENT ON COLUMN "public"."oa_ticket"."invoice_phone" IS '电话号码';
COMMENT ON COLUMN "public"."oa_ticket"."invoice_address" IS '地址';
COMMENT ON COLUMN "public"."oa_ticket"."invoice_bank" IS '开户银行';
COMMENT ON COLUMN "public"."oa_ticket"."invoice_account" IS '银行账号';
COMMENT ON COLUMN "public"."oa_ticket"."invoice_banking" IS '银行营业网点';
COMMENT ON COLUMN "public"."oa_ticket"."file_ids" IS '附件ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_ticket"."other_file_ids" IS '其他附件ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_ticket"."remark" IS '备注';
COMMENT ON COLUMN "public"."oa_ticket"."pay_amount" IS '已付款金额';
COMMENT ON COLUMN "public"."oa_ticket"."cash_type" IS '付款类型：1银行,2现金,3支付宝,4微信,5汇票,6支票,7托收,8其他';
COMMENT ON COLUMN "public"."oa_ticket"."pay_status" IS '付款状态：0未付款 1部分付款 2全部付款';
COMMENT ON COLUMN "public"."oa_ticket"."pay_time" IS '最新回款时间';
COMMENT ON COLUMN "public"."oa_ticket"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_ticket"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_ticket"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_ticket"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_ticket"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_ticket"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_ticket"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_ticket"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_ticket"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_ticket"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_ticket"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_ticket"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_ticket" IS '收票表';

-- ----------------------------
-- Table structure for oa_ticket_payment
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_ticket_payment";
CREATE TABLE "public"."oa_ticket_payment" (
  "id" int8 NOT NULL DEFAULT nextval('oa_ticket_payment_id_seq'::regclass),
  "ticket_id" int8 NOT NULL DEFAULT '0'::bigint,
  "amount" numeric(15,2) NOT NULL DEFAULT 0.00,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "pay_time" int8 NOT NULL DEFAULT '0'::bigint,
  "remarks" text COLLATE "pg_catalog"."default",
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_ticket_payment"."ticket_id" IS '发票ID';
COMMENT ON COLUMN "public"."oa_ticket_payment"."amount" IS '付款金额';
COMMENT ON COLUMN "public"."oa_ticket_payment"."admin_id" IS '付款登记人';
COMMENT ON COLUMN "public"."oa_ticket_payment"."pay_time" IS '到账时间';
COMMENT ON COLUMN "public"."oa_ticket_payment"."remarks" IS '备注';
COMMENT ON COLUMN "public"."oa_ticket_payment"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_ticket_payment"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_ticket_payment"."status" IS '状态：-1删除 0禁用 1正常 6作废';
COMMENT ON COLUMN "public"."oa_ticket_payment"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_ticket_payment" IS '收票付款记录表';

-- ----------------------------
-- Table structure for oa_timing_task
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_timing_task";
CREATE TABLE "public"."oa_timing_task" (
  "id" int8 NOT NULL DEFAULT nextval('oa_timing_task_id_seq'::regclass),
  "title" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "link" varchar(255) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "types" int4 NOT NULL DEFAULT 3,
  "desc" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_timing_task"."title" IS '任务名称';
COMMENT ON COLUMN "public"."oa_timing_task"."name" IS '任务标识，唯一';
COMMENT ON COLUMN "public"."oa_timing_task"."link" IS '执行链接';
COMMENT ON COLUMN "public"."oa_timing_task"."types" IS '状态:1系统任务,2普通任务,3自定义任务';
COMMENT ON COLUMN "public"."oa_timing_task"."desc" IS '任务描述';
COMMENT ON COLUMN "public"."oa_timing_task"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_timing_task"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_timing_task"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_timing_task" IS '定时任务表';

-- ----------------------------
-- Table structure for oa_trips
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_trips";
CREATE TABLE "public"."oa_trips" (
  "id" int4 NOT NULL DEFAULT nextval('oa_trips_id_seq'::regclass),
  "start_date" int8 NOT NULL DEFAULT '0'::bigint,
  "end_date" int8 NOT NULL DEFAULT '0'::bigint,
  "start_span" int4 NOT NULL DEFAULT 0,
  "end_span" int4 NOT NULL DEFAULT 0,
  "duration" numeric(10,1) NOT NULL DEFAULT 0.0,
  "reason" text COLLATE "pg_catalog"."default" NOT NULL,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_status" int2 NOT NULL DEFAULT '0'::smallint,
  "check_flow_id" int4 NOT NULL DEFAULT 0,
  "check_step_sort" int4 NOT NULL DEFAULT 0,
  "check_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_last_uid" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_history_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_copy_uids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "check_time" bigint NOT NULL DEFAULT 0,
  "admin_id" int4 NOT NULL,
  "did" int4 NOT NULL,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."oa_trips"."start_date" IS '开始日期';
COMMENT ON COLUMN "public"."oa_trips"."end_date" IS '结束日期';
COMMENT ON COLUMN "public"."oa_trips"."start_span" IS '时间段:1上午,2下午';
COMMENT ON COLUMN "public"."oa_trips"."end_span" IS '时间段:1上午,2下午';
COMMENT ON COLUMN "public"."oa_trips"."duration" IS '时长(工作日)';
COMMENT ON COLUMN "public"."oa_trips"."reason" IS '出差原因';
COMMENT ON COLUMN "public"."oa_trips"."file_ids" IS '附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_trips"."check_status" IS '审核状态:0待审核,1审核中,2审核通过,3审核不通过,4撤销审核';
COMMENT ON COLUMN "public"."oa_trips"."check_flow_id" IS '审核流程id';
COMMENT ON COLUMN "public"."oa_trips"."check_step_sort" IS '当前审批步骤';
COMMENT ON COLUMN "public"."oa_trips"."check_uids" IS '当前审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_trips"."check_last_uid" IS '上一审批人';
COMMENT ON COLUMN "public"."oa_trips"."check_history_uids" IS '历史审批人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_trips"."check_copy_uids" IS '抄送人ID，如:1,2,3';
COMMENT ON COLUMN "public"."oa_trips"."check_time" IS '审核通过时间';
COMMENT ON COLUMN "public"."oa_trips"."admin_id" IS '创建人ID';
COMMENT ON COLUMN "public"."oa_trips"."did" IS '创建人部门ID';
COMMENT ON COLUMN "public"."oa_trips"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_trips"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_trips"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."oa_trips"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."oa_trips" IS '出差表';

-- ----------------------------
-- Table structure for oa_website_account
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_website_account";
CREATE TABLE "public"."oa_website_account" (
  "id" int8 NOT NULL DEFAULT nextval('oa_website_account_id_seq'::regclass),
  "tenant_id" int8 NOT NULL,
  "website_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "website_url" varchar(1512) COLLATE "pg_catalog"."default" NOT NULL,
  "username" varchar(100) COLLATE "pg_catalog"."default",
  "password" varchar(100) COLLATE "pg_catalog"."default",
  "has_uk" varchar(200) COLLATE "pg_catalog"."default",
  "remark" text COLLATE "pg_catalog"."default",
  "sort" int4 DEFAULT 0,
  "created_at" timestamp(6) DEFAULT CURRENT_TIMESTAMP,
  "updated_at" timestamp(6) DEFAULT CURRENT_TIMESTAMP,
  "delete_time" int8 DEFAULT '0'::bigint,
  "status" varchar(100) COLLATE "pg_catalog"."default",
  "create_time" int8,
  "update_time" int8
)
;
COMMENT ON COLUMN "public"."oa_website_account"."id" IS '主键ID';
COMMENT ON COLUMN "public"."oa_website_account"."website_name" IS '网站名称';
COMMENT ON COLUMN "public"."oa_website_account"."website_url" IS '网址';
COMMENT ON COLUMN "public"."oa_website_account"."username" IS '用户名';
COMMENT ON COLUMN "public"."oa_website_account"."password" IS '密码';
COMMENT ON COLUMN "public"."oa_website_account"."has_uk" IS '是否有UK';
COMMENT ON COLUMN "public"."oa_website_account"."remark" IS '说明';
COMMENT ON COLUMN "public"."oa_website_account"."sort" IS '排序字段，值越小越靠前';
COMMENT ON COLUMN "public"."oa_website_account"."created_at" IS '创建时间';
COMMENT ON COLUMN "public"."oa_website_account"."updated_at" IS '更新时间';
COMMENT ON TABLE "public"."oa_website_account" IS '网站账号信息表';

-- ----------------------------
-- Table structure for oa_work
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_work";
CREATE TABLE "public"."oa_work" (
  "id" int8 NOT NULL DEFAULT nextval('oa_work_id_seq'::regclass),
  "types" int2 DEFAULT '0'::smallint,
  "start_date" int8 NOT NULL DEFAULT '0'::bigint,
  "end_date" int8 NOT NULL DEFAULT '0'::bigint,
  "to_uids" text COLLATE "pg_catalog"."default",
  "works" text COLLATE "pg_catalog"."default",
  "plans" text COLLATE "pg_catalog"."default",
  "remark" text COLLATE "pg_catalog"."default",
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "send_time" int8 NOT NULL DEFAULT '0'::bigint,
  "admin_id" int8 NOT NULL DEFAULT '0'::bigint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_work"."types" IS '类型：1 日报 2周报 3月报';
COMMENT ON COLUMN "public"."oa_work"."start_date" IS '开始日期';
COMMENT ON COLUMN "public"."oa_work"."end_date" IS '结束日期';
COMMENT ON COLUMN "public"."oa_work"."to_uids" IS '接受人员ID';
COMMENT ON COLUMN "public"."oa_work"."works" IS '汇报工作内容';
COMMENT ON COLUMN "public"."oa_work"."plans" IS '计划工作内容';
COMMENT ON COLUMN "public"."oa_work"."remark" IS '其他事项';
COMMENT ON COLUMN "public"."oa_work"."file_ids" IS '附件，如:1,2,3';
COMMENT ON COLUMN "public"."oa_work"."send_time" IS '发送时间';
COMMENT ON COLUMN "public"."oa_work"."admin_id" IS '创建人id';
COMMENT ON COLUMN "public"."oa_work"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_work"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."oa_work"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_work" IS '汇报工作表';

-- ----------------------------
-- Table structure for oa_work_cate
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_work_cate";
CREATE TABLE "public"."oa_work_cate" (
  "id" int8 NOT NULL DEFAULT nextval('oa_work_cate_id_seq'::regclass),
  "title" varchar(100) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "sort" int4 NOT NULL DEFAULT 0,
  "status" int2 NOT NULL DEFAULT '1'::smallint,
  "create_time" int8 NOT NULL DEFAULT '0'::bigint,
  "update_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_work_cate"."title" IS '工作类型名称';
COMMENT ON COLUMN "public"."oa_work_cate"."sort" IS '排序';
COMMENT ON COLUMN "public"."oa_work_cate"."status" IS '状态：-1删除 0禁用 1启用';
COMMENT ON COLUMN "public"."oa_work_cate"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."oa_work_cate"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."oa_work_cate" IS '工作类型';

-- ----------------------------
-- Table structure for oa_work_record
-- ----------------------------
DROP TABLE IF EXISTS "public"."oa_work_record";
CREATE TABLE "public"."oa_work_record" (
  "id" int8 NOT NULL DEFAULT nextval('oa_work_record_id_seq'::regclass),
  "work_id" int8 NOT NULL,
  "from_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "to_uid" int8 NOT NULL DEFAULT '0'::bigint,
  "send_time" int8 NOT NULL DEFAULT '0'::bigint,
  "read_time" int8 NOT NULL DEFAULT '0'::bigint,
  "delete_time" int8 NOT NULL DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."oa_work_record"."work_id" IS '汇报工作id';
COMMENT ON COLUMN "public"."oa_work_record"."from_uid" IS '发送人id';
COMMENT ON COLUMN "public"."oa_work_record"."to_uid" IS '接收人id';
COMMENT ON COLUMN "public"."oa_work_record"."send_time" IS '发送日期';
COMMENT ON COLUMN "public"."oa_work_record"."read_time" IS '阅读时间';
COMMENT ON COLUMN "public"."oa_work_record"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."oa_work_record" IS '汇报工作发送记录表';

-- ----------------------------
-- Table structure for resume_attachment
-- ----------------------------
DROP TABLE IF EXISTS "public"."resume_attachment";
CREATE TABLE "public"."resume_attachment" (
  "id" int4 NOT NULL DEFAULT nextval('resume_attachment_id_seq'::regclass),
  "resume_id" int4 NOT NULL,
  "file_name" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "file_path" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "file_size" int8,
  "file_ext" varchar(20) COLLATE "pg_catalog"."default",
  "file_mime" varchar(100) COLLATE "pg_catalog"."default",
  "sort" int4 DEFAULT 0,
  "delete_time" int8 DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."resume_attachment"."id" IS '附件ID';
COMMENT ON COLUMN "public"."resume_attachment"."resume_id" IS '简历ID';
COMMENT ON COLUMN "public"."resume_attachment"."file_name" IS '文件名';
COMMENT ON COLUMN "public"."resume_attachment"."file_path" IS '文件路径';
COMMENT ON COLUMN "public"."resume_attachment"."file_size" IS '文件大小';
COMMENT ON COLUMN "public"."resume_attachment"."file_ext" IS '文件扩展名';
COMMENT ON COLUMN "public"."resume_attachment"."file_mime" IS '文件MIME类型';
COMMENT ON COLUMN "public"."resume_attachment"."sort" IS '排序';
COMMENT ON COLUMN "public"."resume_attachment"."delete_time" IS '删除时间';
COMMENT ON TABLE "public"."resume_attachment" IS '简历附件表';

-- ----------------------------
-- Table structure for resume_email_template
-- ----------------------------
DROP TABLE IF EXISTS "public"."resume_email_template";
CREATE TABLE "public"."resume_email_template" (
  "id" int4 NOT NULL DEFAULT nextval('resume_email_template_id_seq'::regclass),
  "template_name" varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
  "template_content" text COLLATE "pg_catalog"."default" NOT NULL,
  "subject" varchar(200) COLLATE "pg_catalog"."default",
  "is_default" int4 DEFAULT 0,
  "create_time" timestamp(6) DEFAULT CURRENT_TIMESTAMP,
  "update_time" timestamp(6) DEFAULT CURRENT_TIMESTAMP
)
;
COMMENT ON COLUMN "public"."resume_email_template"."id" IS '模板ID';
COMMENT ON COLUMN "public"."resume_email_template"."template_name" IS '模板名称';
COMMENT ON COLUMN "public"."resume_email_template"."template_content" IS '模板内容';
COMMENT ON COLUMN "public"."resume_email_template"."subject" IS '邮件主题';
COMMENT ON COLUMN "public"."resume_email_template"."is_default" IS '是否默认';
COMMENT ON COLUMN "public"."resume_email_template"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."resume_email_template"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."resume_email_template" IS '简历邮件模板表';

-- ----------------------------
-- Table structure for resume_info
-- ----------------------------
DROP TABLE IF EXISTS "public"."resume_info";
CREATE TABLE "public"."resume_info" (
  "id" int4 NOT NULL DEFAULT nextval('resume_info_id_seq'::regclass),
  "name" varchar(50) COLLATE "pg_catalog"."default" NOT NULL,
  "phone" varchar(11) COLLATE "pg_catalog"."default" NOT NULL,
  "sex" varchar(1) COLLATE "pg_catalog"."default" DEFAULT '0'::character varying,
  "idcard" varchar(18) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "email" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "city" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "remark" text COLLATE "pg_catalog"."default",
  "status" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '0'::character varying,
  "user_id" int8,
  "delete_time" int8 DEFAULT '0'::bigint,
  "create_time" timestamp(6) DEFAULT CURRENT_TIMESTAMP,
  "update_time" timestamp(6) DEFAULT CURRENT_TIMESTAMP,
  "recommender_id" int8,
  "recommender_name" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "recommend_time" timestamp(6),
  "recommend_project_id" int4,
  "education" varchar(20) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "graduate_school" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "graduate_year" int4,
  "age" int4,
  "is_entry" int4 DEFAULT 0,
  "entry_project_id" int4,
  "entry_time" timestamp(6),
  "city_id" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "entry_project_name" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "recommend_customer_id" int4,
  "recommend_customer_name" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying
)
;
COMMENT ON COLUMN "public"."resume_info"."id" IS '简历ID';
COMMENT ON COLUMN "public"."resume_info"."name" IS '姓名';
COMMENT ON COLUMN "public"."resume_info"."phone" IS '手机号码';
COMMENT ON COLUMN "public"."resume_info"."sex" IS '性别（0男 1女 2未知）';
COMMENT ON COLUMN "public"."resume_info"."idcard" IS '身份证号';
COMMENT ON COLUMN "public"."resume_info"."email" IS '邮箱';
COMMENT ON COLUMN "public"."resume_info"."city" IS '所在城市';
COMMENT ON COLUMN "public"."resume_info"."remark" IS '备注';
COMMENT ON COLUMN "public"."resume_info"."status" IS '状态：1、已投递,2、已通过,3、未通过,4、已入职(已入场),5、已释放';
COMMENT ON COLUMN "public"."resume_info"."user_id" IS '关联用户ID';
COMMENT ON COLUMN "public"."resume_info"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."resume_info"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."resume_info"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."resume_info"."recommender_id" IS '推荐人ID';
COMMENT ON COLUMN "public"."resume_info"."recommender_name" IS '推荐人姓名';
COMMENT ON COLUMN "public"."resume_info"."recommend_time" IS '推荐时间';
COMMENT ON COLUMN "public"."resume_info"."recommend_project_id" IS '推荐项目ID';
COMMENT ON COLUMN "public"."resume_info"."education" IS '最高学历';
COMMENT ON COLUMN "public"."resume_info"."graduate_school" IS '毕业院校';
COMMENT ON COLUMN "public"."resume_info"."graduate_year" IS '毕业年份';
COMMENT ON COLUMN "public"."resume_info"."age" IS '年龄';
COMMENT ON COLUMN "public"."resume_info"."is_entry" IS '是否入场';
COMMENT ON COLUMN "public"."resume_info"."entry_project_id" IS '入场项目ID';
COMMENT ON COLUMN "public"."resume_info"."entry_time" IS '入场时间';
COMMENT ON COLUMN "public"."resume_info"."city_id" IS '城市ID';
COMMENT ON COLUMN "public"."resume_info"."entry_project_name" IS '入场项目名称';
COMMENT ON COLUMN "public"."resume_info"."recommend_customer_id" IS '推荐客户ID';
COMMENT ON COLUMN "public"."resume_info"."recommend_customer_name" IS '推荐客户名称';
COMMENT ON TABLE "public"."resume_info" IS '简历信息表';

-- ----------------------------
-- Table structure for resume_recommend
-- ----------------------------
DROP TABLE IF EXISTS "public"."resume_recommend";
CREATE TABLE "public"."resume_recommend" (
  "id" int4 NOT NULL DEFAULT nextval('resume_recommend_id_seq'::regclass),
  "resume_id" int4 NOT NULL,
  "project_id" int4,
  "project_name" varchar(255) COLLATE "pg_catalog"."default",
  "recommender_id" int8 NOT NULL,
  "recommender_name" varchar(50) COLLATE "pg_catalog"."default",
  "recommend_time" timestamp(6) DEFAULT CURRENT_TIMESTAMP,
  "status" varchar(20) COLLATE "pg_catalog"."default" DEFAULT '推荐中'::character varying,
  "remark" text COLLATE "pg_catalog"."default",
  "delete_time" int8 DEFAULT '0'::bigint,
  "customer_id" int4,
  "customer_name" varchar(255) COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "public"."resume_recommend"."id" IS '推荐记录ID';
COMMENT ON COLUMN "public"."resume_recommend"."resume_id" IS '简历ID';
COMMENT ON COLUMN "public"."resume_recommend"."project_id" IS '推荐项目ID';
COMMENT ON COLUMN "public"."resume_recommend"."project_name" IS '项目名称';
COMMENT ON COLUMN "public"."resume_recommend"."recommender_id" IS '推荐人ID';
COMMENT ON COLUMN "public"."resume_recommend"."recommender_name" IS '推荐人姓名';
COMMENT ON COLUMN "public"."resume_recommend"."recommend_time" IS '推荐时间';
COMMENT ON COLUMN "public"."resume_recommend"."status" IS '推荐状态';
COMMENT ON COLUMN "public"."resume_recommend"."remark" IS '备注';
COMMENT ON COLUMN "public"."resume_recommend"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."resume_recommend"."customer_id" IS '推荐客户ID';
COMMENT ON COLUMN "public"."resume_recommend"."customer_name" IS '推荐客户名称';
COMMENT ON TABLE "public"."resume_recommend" IS '简历推荐记录表';

-- ----------------------------
-- Table structure for sys_account
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_account";
CREATE TABLE "public"."sys_account" (
  "account_id" int8 NOT NULL DEFAULT nextval('sys_account_account_id_seq'::regclass),
  "user_name" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "password_hash" varchar(255) COLLATE "pg_catalog"."default" NOT NULL,
  "status" char(1) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '0'::bpchar,
  "is_platform_admin" char(1) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '0'::bpchar,
  "create_time" timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "update_time" timestamp(6)
)
;
COMMENT ON COLUMN "public"."sys_account"."account_id" IS '全局账号ID';
COMMENT ON COLUMN "public"."sys_account"."user_name" IS '全局唯一登录账号';
COMMENT ON COLUMN "public"."sys_account"."password_hash" IS '密码哈希';
COMMENT ON COLUMN "public"."sys_account"."status" IS '状态：0正常 1停用';
COMMENT ON COLUMN "public"."sys_account"."is_platform_admin" IS '是否平台超级管理员：0否 1是';
COMMENT ON COLUMN "public"."sys_account"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_account"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."sys_account" IS '全局账号表';

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_config";
CREATE TABLE "public"."sys_config" (
  "config_id" int4 NOT NULL DEFAULT nextval('sys_config_config_id_seq'::regclass),
  "config_name" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "config_key" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "config_value" varchar(500) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "config_type" char(1) COLLATE "pg_catalog"."default" DEFAULT 'N'::bpchar,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(500) COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "public"."sys_config"."config_id" IS '参数主键';
COMMENT ON COLUMN "public"."sys_config"."config_name" IS '参数名称';
COMMENT ON COLUMN "public"."sys_config"."config_key" IS '参数键名';
COMMENT ON COLUMN "public"."sys_config"."config_value" IS '参数键值';
COMMENT ON COLUMN "public"."sys_config"."config_type" IS '系统内置（Y是 N否）';
COMMENT ON COLUMN "public"."sys_config"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_config"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_config"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_config"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."sys_config"."remark" IS '备注';
COMMENT ON TABLE "public"."sys_config" IS '参数配置表';

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_dept";
CREATE TABLE "public"."sys_dept" (
  "dept_id" int8 NOT NULL DEFAULT nextval('sys_dept_dept_id_seq'::regclass),
  "parent_id" int8 DEFAULT '0'::bigint,
  "ancestors" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "dept_name" varchar(30) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "order_num" int4 DEFAULT 0,
  "leader_id" varchar(500) COLLATE "pg_catalog"."default",
  "leader" varchar(500) COLLATE "pg_catalog"."default",
  "phone" varchar(11) COLLATE "pg_catalog"."default",
  "email" varchar(50) COLLATE "pg_catalog"."default",
  "status" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "del_flag" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint
)
;
COMMENT ON COLUMN "public"."sys_dept"."dept_id" IS '部门id';
COMMENT ON COLUMN "public"."sys_dept"."parent_id" IS '父部门id';
COMMENT ON COLUMN "public"."sys_dept"."ancestors" IS '祖级列表';
COMMENT ON COLUMN "public"."sys_dept"."dept_name" IS '部门名称';
COMMENT ON COLUMN "public"."sys_dept"."order_num" IS '显示顺序';
COMMENT ON COLUMN "public"."sys_dept"."leader_id" IS '部门主管id';
COMMENT ON COLUMN "public"."sys_dept"."leader" IS '负责人';
COMMENT ON COLUMN "public"."sys_dept"."phone" IS '联系电话';
COMMENT ON COLUMN "public"."sys_dept"."email" IS '邮箱';
COMMENT ON COLUMN "public"."sys_dept"."status" IS '部门状态（0正常 1停用）';
COMMENT ON COLUMN "public"."sys_dept"."del_flag" IS '删除标志（0代表存在 2代表删除）';
COMMENT ON COLUMN "public"."sys_dept"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_dept"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_dept"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_dept"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."sys_dept"."tenant_id" IS '租户ID';
COMMENT ON TABLE "public"."sys_dept" IS '部门表';

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_dict_data";
CREATE TABLE "public"."sys_dict_data" (
  "dict_code" int8 NOT NULL DEFAULT nextval('sys_dict_data_dict_code_seq'::regclass),
  "dict_sort" int4 DEFAULT 0,
  "dict_label" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "dict_value" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "dict_type" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "css_class" varchar(100) COLLATE "pg_catalog"."default",
  "list_class" varchar(100) COLLATE "pg_catalog"."default",
  "is_default" char(1) COLLATE "pg_catalog"."default" DEFAULT 'N'::bpchar,
  "status" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(500) COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "public"."sys_dict_data"."dict_code" IS '字典编码';
COMMENT ON COLUMN "public"."sys_dict_data"."dict_sort" IS '字典排序';
COMMENT ON COLUMN "public"."sys_dict_data"."dict_label" IS '字典标签';
COMMENT ON COLUMN "public"."sys_dict_data"."dict_value" IS '字典键值';
COMMENT ON COLUMN "public"."sys_dict_data"."dict_type" IS '字典类型';
COMMENT ON COLUMN "public"."sys_dict_data"."css_class" IS '样式属性（其他样式扩展）';
COMMENT ON COLUMN "public"."sys_dict_data"."list_class" IS '表格回显样式';
COMMENT ON COLUMN "public"."sys_dict_data"."is_default" IS '是否默认（Y是 N否）';
COMMENT ON COLUMN "public"."sys_dict_data"."status" IS '状态（0正常 1停用）';
COMMENT ON COLUMN "public"."sys_dict_data"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_dict_data"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_dict_data"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_dict_data"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."sys_dict_data"."remark" IS '备注';
COMMENT ON TABLE "public"."sys_dict_data" IS '字典数据表';

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_dict_type";
CREATE TABLE "public"."sys_dict_type" (
  "dict_id" int8 NOT NULL DEFAULT nextval('sys_dict_type_dict_id_seq'::regclass),
  "dict_name" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "dict_type" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(500) COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "public"."sys_dict_type"."dict_id" IS '字典主键';
COMMENT ON COLUMN "public"."sys_dict_type"."dict_name" IS '字典名称';
COMMENT ON COLUMN "public"."sys_dict_type"."dict_type" IS '字典类型';
COMMENT ON COLUMN "public"."sys_dict_type"."status" IS '状态（0正常 1停用）';
COMMENT ON COLUMN "public"."sys_dict_type"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_dict_type"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_dict_type"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_dict_type"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."sys_dict_type"."remark" IS '备注';
COMMENT ON TABLE "public"."sys_dict_type" IS '字典类型表';

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_job";
CREATE TABLE "public"."sys_job" (
  "job_id" int8 NOT NULL DEFAULT nextval('sys_job_job_id_seq'::regclass),
  "job_name" varchar(64) COLLATE "pg_catalog"."default" NOT NULL DEFAULT ''::character varying,
  "job_group" varchar(64) COLLATE "pg_catalog"."default" NOT NULL DEFAULT 'default'::character varying,
  "job_executor" varchar(64) COLLATE "pg_catalog"."default" DEFAULT 'default'::character varying,
  "invoke_target" varchar(500) COLLATE "pg_catalog"."default" NOT NULL,
  "job_args" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "job_kwargs" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "cron_expression" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "misfire_policy" varchar(20) COLLATE "pg_catalog"."default" DEFAULT '3'::character varying,
  "concurrent" char(1) COLLATE "pg_catalog"."default" DEFAULT '1'::bpchar,
  "status" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(500) COLLATE "pg_catalog"."default" DEFAULT ''::character varying
)
;
COMMENT ON COLUMN "public"."sys_job"."job_id" IS '任务ID';
COMMENT ON COLUMN "public"."sys_job"."job_name" IS '任务名称';
COMMENT ON COLUMN "public"."sys_job"."job_group" IS '任务组名';
COMMENT ON COLUMN "public"."sys_job"."job_executor" IS '任务执行器';
COMMENT ON COLUMN "public"."sys_job"."invoke_target" IS '调用目标字符串';
COMMENT ON COLUMN "public"."sys_job"."job_args" IS '位置参数';
COMMENT ON COLUMN "public"."sys_job"."job_kwargs" IS '关键字参数';
COMMENT ON COLUMN "public"."sys_job"."cron_expression" IS 'cron执行表达式';
COMMENT ON COLUMN "public"."sys_job"."misfire_policy" IS '计划执行错误策略（1立即执行 2执行一次 3放弃执行）';
COMMENT ON COLUMN "public"."sys_job"."concurrent" IS '是否并发执行（0允许 1禁止）';
COMMENT ON COLUMN "public"."sys_job"."status" IS '状态（0正常 1暂停）';
COMMENT ON COLUMN "public"."sys_job"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_job"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_job"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_job"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."sys_job"."remark" IS '备注信息';
COMMENT ON TABLE "public"."sys_job" IS '定时任务调度表';

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_job_log";
CREATE TABLE "public"."sys_job_log" (
  "job_log_id" int8 NOT NULL DEFAULT nextval('sys_job_log_job_log_id_seq'::regclass),
  "job_name" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "job_group" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "job_executor" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "invoke_target" varchar(500) COLLATE "pg_catalog"."default" NOT NULL,
  "job_args" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "job_kwargs" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "job_trigger" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "job_message" varchar(500) COLLATE "pg_catalog"."default",
  "status" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "exception_info" varchar(2000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6)
)
;
COMMENT ON COLUMN "public"."sys_job_log"."job_log_id" IS '任务日志ID';
COMMENT ON COLUMN "public"."sys_job_log"."job_name" IS '任务名称';
COMMENT ON COLUMN "public"."sys_job_log"."job_group" IS '任务组名';
COMMENT ON COLUMN "public"."sys_job_log"."job_executor" IS '任务执行器';
COMMENT ON COLUMN "public"."sys_job_log"."invoke_target" IS '调用目标字符串';
COMMENT ON COLUMN "public"."sys_job_log"."job_args" IS '位置参数';
COMMENT ON COLUMN "public"."sys_job_log"."job_kwargs" IS '关键字参数';
COMMENT ON COLUMN "public"."sys_job_log"."job_trigger" IS '任务触发器';
COMMENT ON COLUMN "public"."sys_job_log"."job_message" IS '日志信息';
COMMENT ON COLUMN "public"."sys_job_log"."status" IS '执行状态（0正常 1失败）';
COMMENT ON COLUMN "public"."sys_job_log"."exception_info" IS '异常信息';
COMMENT ON COLUMN "public"."sys_job_log"."create_time" IS '创建时间';
COMMENT ON TABLE "public"."sys_job_log" IS '定时任务调度日志表';

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_logininfor";
CREATE TABLE "public"."sys_logininfor" (
  "info_id" int8 NOT NULL DEFAULT nextval('sys_logininfor_info_id_seq'::regclass),
  "user_name" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "ipaddr" varchar(128) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "login_location" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "browser" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "os" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "msg" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "login_time" timestamp(6)
)
;
COMMENT ON COLUMN "public"."sys_logininfor"."info_id" IS '访问ID';
COMMENT ON COLUMN "public"."sys_logininfor"."user_name" IS '用户账号';
COMMENT ON COLUMN "public"."sys_logininfor"."ipaddr" IS '登录IP地址';
COMMENT ON COLUMN "public"."sys_logininfor"."login_location" IS '登录地点';
COMMENT ON COLUMN "public"."sys_logininfor"."browser" IS '浏览器类型';
COMMENT ON COLUMN "public"."sys_logininfor"."os" IS '操作系统';
COMMENT ON COLUMN "public"."sys_logininfor"."status" IS '登录状态（0成功 1失败）';
COMMENT ON COLUMN "public"."sys_logininfor"."msg" IS '提示消息';
COMMENT ON COLUMN "public"."sys_logininfor"."login_time" IS '访问时间';
COMMENT ON TABLE "public"."sys_logininfor" IS '系统访问记录';

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_menu";
CREATE TABLE "public"."sys_menu" (
  "menu_id" int8 NOT NULL DEFAULT nextval('sys_menu_menu_id_seq'::regclass),
  "menu_name" varchar(50) COLLATE "pg_catalog"."default" NOT NULL,
  "parent_id" int8 DEFAULT '0'::bigint,
  "order_num" int4 DEFAULT 0,
  "path" varchar(200) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "component" varchar(255) COLLATE "pg_catalog"."default",
  "query" varchar(255) COLLATE "pg_catalog"."default",
  "route_name" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "is_frame" int4 DEFAULT 1,
  "is_cache" int4 DEFAULT 0,
  "menu_type" char(1) COLLATE "pg_catalog"."default" DEFAULT ''::bpchar,
  "visible" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "status" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "perms" varchar(100) COLLATE "pg_catalog"."default",
  "icon" varchar(100) COLLATE "pg_catalog"."default" DEFAULT '#'::character varying,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(500) COLLATE "pg_catalog"."default" DEFAULT ''::character varying
)
;
COMMENT ON COLUMN "public"."sys_menu"."menu_id" IS '菜单ID';
COMMENT ON COLUMN "public"."sys_menu"."menu_name" IS '菜单名称';
COMMENT ON COLUMN "public"."sys_menu"."parent_id" IS '父菜单ID';
COMMENT ON COLUMN "public"."sys_menu"."order_num" IS '显示顺序';
COMMENT ON COLUMN "public"."sys_menu"."path" IS '路由地址';
COMMENT ON COLUMN "public"."sys_menu"."component" IS '组件路径';
COMMENT ON COLUMN "public"."sys_menu"."query" IS '路由参数';
COMMENT ON COLUMN "public"."sys_menu"."route_name" IS '路由名称';
COMMENT ON COLUMN "public"."sys_menu"."is_frame" IS '是否为外链（0是 1否）';
COMMENT ON COLUMN "public"."sys_menu"."is_cache" IS '是否缓存（0缓存 1不缓存）';
COMMENT ON COLUMN "public"."sys_menu"."menu_type" IS '菜单类型（M目录 C菜单 F按钮）';
COMMENT ON COLUMN "public"."sys_menu"."visible" IS '菜单状态（0显示 1隐藏）';
COMMENT ON COLUMN "public"."sys_menu"."status" IS '菜单状态（0正常 1停用）';
COMMENT ON COLUMN "public"."sys_menu"."perms" IS '权限标识';
COMMENT ON COLUMN "public"."sys_menu"."icon" IS '菜单图标';
COMMENT ON COLUMN "public"."sys_menu"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_menu"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_menu"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_menu"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."sys_menu"."remark" IS '备注';
COMMENT ON TABLE "public"."sys_menu" IS '菜单权限表';

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_notice";
CREATE TABLE "public"."sys_notice" (
  "notice_id" int4 NOT NULL DEFAULT nextval('sys_notice_notice_id_seq'::regclass),
  "notice_title" varchar(50) COLLATE "pg_catalog"."default" NOT NULL,
  "notice_type" char(1) COLLATE "pg_catalog"."default" NOT NULL,
  "notice_content" bytea,
  "status" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(255) COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "public"."sys_notice"."notice_id" IS '公告ID';
COMMENT ON COLUMN "public"."sys_notice"."notice_title" IS '公告标题';
COMMENT ON COLUMN "public"."sys_notice"."notice_type" IS '公告类型（1通知 2公告）';
COMMENT ON COLUMN "public"."sys_notice"."notice_content" IS '公告内容';
COMMENT ON COLUMN "public"."sys_notice"."status" IS '公告状态（0正常 1关闭）';
COMMENT ON COLUMN "public"."sys_notice"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_notice"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_notice"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_notice"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."sys_notice"."remark" IS '备注';
COMMENT ON TABLE "public"."sys_notice" IS '通知公告表';

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_oper_log";
CREATE TABLE "public"."sys_oper_log" (
  "oper_id" int8 NOT NULL DEFAULT nextval('sys_oper_log_oper_id_seq'::regclass),
  "tenant_id" int8,
  "title" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "business_type" int4 DEFAULT 0,
  "method" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "request_method" varchar(10) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "operator_type" int4 DEFAULT 0,
  "oper_name" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "dept_name" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "oper_url" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "oper_ip" varchar(128) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "oper_location" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "oper_param" varchar(2000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "json_result" varchar(5000) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" int4 DEFAULT 0,
  "error_msg" text COLLATE "pg_catalog"."default",
  "oper_time" timestamp(6),
  "cost_time" int8 DEFAULT '0'::bigint
)
;
COMMENT ON COLUMN "public"."sys_oper_log"."oper_id" IS '日志主键';
COMMENT ON COLUMN "public"."sys_oper_log"."tenant_id" IS '企业租户ID';
COMMENT ON COLUMN "public"."sys_oper_log"."title" IS '模块标题';
COMMENT ON COLUMN "public"."sys_oper_log"."business_type" IS '业务类型（0其它 1新增 2修改 3删除）';
COMMENT ON COLUMN "public"."sys_oper_log"."method" IS '方法名称';
COMMENT ON COLUMN "public"."sys_oper_log"."request_method" IS '请求方式';
COMMENT ON COLUMN "public"."sys_oper_log"."operator_type" IS '操作类别（0其它 1后台用户 2手机端用户）';
COMMENT ON COLUMN "public"."sys_oper_log"."oper_name" IS '操作人员';
COMMENT ON COLUMN "public"."sys_oper_log"."dept_name" IS '部门名称';
COMMENT ON COLUMN "public"."sys_oper_log"."oper_url" IS '请求URL';
COMMENT ON COLUMN "public"."sys_oper_log"."oper_ip" IS '主机地址';
COMMENT ON COLUMN "public"."sys_oper_log"."oper_location" IS '操作地点';
COMMENT ON COLUMN "public"."sys_oper_log"."oper_param" IS '请求参数';
COMMENT ON COLUMN "public"."sys_oper_log"."json_result" IS '返回参数';
COMMENT ON COLUMN "public"."sys_oper_log"."status" IS '操作状态（0正常 1异常）';
COMMENT ON COLUMN "public"."sys_oper_log"."oper_time" IS '操作时间';
COMMENT ON COLUMN "public"."sys_oper_log"."cost_time" IS '消耗时间';
COMMENT ON TABLE "public"."sys_oper_log" IS '操作日志记录';

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_post";
CREATE TABLE "public"."sys_post" (
  "post_id" int8 NOT NULL DEFAULT nextval('sys_post_post_id_seq'::regclass),
  "post_code" varchar(64) COLLATE "pg_catalog"."default" NOT NULL,
  "post_name" varchar(50) COLLATE "pg_catalog"."default" NOT NULL,
  "post_sort" int4 NOT NULL,
  "work_price" int4,
  "status" char(1) COLLATE "pg_catalog"."default" NOT NULL,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(500) COLLATE "pg_catalog"."default"
)
;
COMMENT ON COLUMN "public"."sys_post"."post_id" IS '岗位ID';
COMMENT ON COLUMN "public"."sys_post"."post_code" IS '岗位编码';
COMMENT ON COLUMN "public"."sys_post"."post_name" IS '岗位名称';
COMMENT ON COLUMN "public"."sys_post"."post_sort" IS '显示顺序';
COMMENT ON COLUMN "public"."sys_post"."work_price" IS '工时单价';
COMMENT ON COLUMN "public"."sys_post"."status" IS '状态（0正常 1停用）';
COMMENT ON COLUMN "public"."sys_post"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_post"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_post"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_post"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."sys_post"."remark" IS '备注';
COMMENT ON TABLE "public"."sys_post" IS '岗位信息表';

-- ----------------------------
-- Table structure for sys_post_role
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_post_role";
CREATE TABLE "public"."sys_post_role" (
  "post_id" int8 NOT NULL,
  "role_id" int8 NOT NULL,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6)
)
;
COMMENT ON COLUMN "public"."sys_post_role"."post_id" IS '岗位ID';
COMMENT ON COLUMN "public"."sys_post_role"."role_id" IS '角色ID';
COMMENT ON COLUMN "public"."sys_post_role"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_post_role"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_post_role"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_post_role"."update_time" IS '更新时间';
COMMENT ON TABLE "public"."sys_post_role" IS '岗位和角色关联表';

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_role";
CREATE TABLE "public"."sys_role" (
  "role_id" int8 NOT NULL DEFAULT nextval('sys_role_role_id_seq'::regclass),
  "role_name" varchar(30) COLLATE "pg_catalog"."default" NOT NULL,
  "role_key" varchar(100) COLLATE "pg_catalog"."default" NOT NULL,
  "role_sort" int4 NOT NULL,
  "data_scope" char(1) COLLATE "pg_catalog"."default" DEFAULT '1'::bpchar,
  "menu_check_strictly" int2 DEFAULT '1'::smallint,
  "dept_check_strictly" int2 DEFAULT '1'::smallint,
  "status" char(1) COLLATE "pg_catalog"."default" NOT NULL,
  "del_flag" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(500) COLLATE "pg_catalog"."default",
  "tenant_id" int8,
  "role_type" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT 'normal'::character varying
)
;
COMMENT ON COLUMN "public"."sys_role"."role_id" IS '角色ID';
COMMENT ON COLUMN "public"."sys_role"."role_name" IS '角色名称';
COMMENT ON COLUMN "public"."sys_role"."role_key" IS '角色权限字符串';
COMMENT ON COLUMN "public"."sys_role"."role_sort" IS '显示顺序';
COMMENT ON COLUMN "public"."sys_role"."data_scope" IS '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）';
COMMENT ON COLUMN "public"."sys_role"."menu_check_strictly" IS '菜单树选择项是否关联显示';
COMMENT ON COLUMN "public"."sys_role"."dept_check_strictly" IS '部门树选择项是否关联显示';
COMMENT ON COLUMN "public"."sys_role"."status" IS '角色状态（0正常 1停用）';
COMMENT ON COLUMN "public"."sys_role"."del_flag" IS '删除标志（0代表存在 2代表删除）';
COMMENT ON COLUMN "public"."sys_role"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_role"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_role"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_role"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."sys_role"."remark" IS '备注';
COMMENT ON COLUMN "public"."sys_role"."tenant_id" IS '租户ID';
COMMENT ON COLUMN "public"."sys_role"."role_type" IS '角色类型：platform_admin/tenant_admin/normal';
COMMENT ON TABLE "public"."sys_role" IS '角色信息表';

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_role_dept";
CREATE TABLE "public"."sys_role_dept" (
  "role_id" int8 NOT NULL,
  "dept_id" int8 NOT NULL
)
;
COMMENT ON COLUMN "public"."sys_role_dept"."role_id" IS '角色ID';
COMMENT ON COLUMN "public"."sys_role_dept"."dept_id" IS '部门ID';
COMMENT ON TABLE "public"."sys_role_dept" IS '角色和部门关联表';

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_role_menu";
CREATE TABLE "public"."sys_role_menu" (
  "role_id" int8 NOT NULL,
  "menu_id" int8 NOT NULL
)
;
COMMENT ON COLUMN "public"."sys_role_menu"."role_id" IS '角色ID';
COMMENT ON COLUMN "public"."sys_role_menu"."menu_id" IS '菜单ID';
COMMENT ON TABLE "public"."sys_role_menu" IS '角色和菜单关联表';

-- ----------------------------
-- Table structure for sys_role_tenant_seed_map
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_role_tenant_seed_map";
CREATE TABLE "public"."sys_role_tenant_seed_map" (
  "template_role_id" int8 NOT NULL,
  "tenant_id" int8 NOT NULL,
  "cloned_role_id" int8 NOT NULL
)
;
COMMENT ON TABLE "public"."sys_role_tenant_seed_map" IS '租户角色模板迁移映射';

-- ----------------------------
-- Table structure for sys_role_tenant_user_backup
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_role_tenant_user_backup";
CREATE TABLE "public"."sys_role_tenant_user_backup" (
  "user_id" int8 NOT NULL,
  "template_role_id" int8 NOT NULL,
  "tenant_id" int8 NOT NULL,
  "cloned_role_id" int8 NOT NULL,
  "backed_up_at" timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP
)
;
COMMENT ON TABLE "public"."sys_role_tenant_user_backup" IS '租户角色迁移前用户角色关联备份';

-- ----------------------------
-- Table structure for sys_tenant
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_tenant";
CREATE TABLE "public"."sys_tenant" (
  "tenant_id" int8 NOT NULL DEFAULT nextval('sys_tenant_tenant_id_seq'::regclass),
  "tenant_code" varchar(32) COLLATE "pg_catalog"."default" NOT NULL,
  "tenant_name" varchar(120) COLLATE "pg_catalog"."default" NOT NULL,
  "short_name" varchar(60) COLLATE "pg_catalog"."default",
  "contact_name" varchar(50) COLLATE "pg_catalog"."default",
  "contact_phone" varchar(20) COLLATE "pg_catalog"."default",
  "status" char(1) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '0'::bpchar,
  "data_mode" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT 'shared_schema'::character varying,
  "storage_quota_mb" int4 NOT NULL DEFAULT 10240,
  "remark" varchar(500) COLLATE "pg_catalog"."default",
  "create_by" varchar(64) COLLATE "pg_catalog"."default",
  "create_time" timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "update_by" varchar(64) COLLATE "pg_catalog"."default",
  "update_time" timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "database_name" varchar(64) COLLATE "pg_catalog"."default",
  "database_status" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT 'shared'::character varying
)
;
COMMENT ON COLUMN "public"."sys_tenant"."database_name" IS '租户业务数据库名';
COMMENT ON COLUMN "public"."sys_tenant"."database_status" IS '数据库状态：shared/provisioning/ready/failed';
COMMENT ON TABLE "public"."sys_tenant" IS '企业租户';

-- ----------------------------
-- Table structure for sys_tenant_member
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_tenant_member";
CREATE TABLE "public"."sys_tenant_member" (
  "account_id" int8 NOT NULL,
  "tenant_id" int8 NOT NULL,
  "status" char(1) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '0'::bpchar,
  "create_time" timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP
)
;
COMMENT ON COLUMN "public"."sys_tenant_member"."account_id" IS '全局账号ID';
COMMENT ON COLUMN "public"."sys_tenant_member"."tenant_id" IS '租户ID';
COMMENT ON COLUMN "public"."sys_tenant_member"."status" IS '成员状态：0正常 1停用';
COMMENT ON COLUMN "public"."sys_tenant_member"."create_time" IS '加入租户时间';
COMMENT ON TABLE "public"."sys_tenant_member" IS '账号租户成员关系表';

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_user";
CREATE TABLE "public"."sys_user" (
  "user_id" int8 NOT NULL DEFAULT nextval('sys_user_user_id_seq'::regclass),
  "dept_id" int8,
  "did" int4 DEFAULT 0,
  "pid" int4 DEFAULT 0,
  "position_id" int4 DEFAULT 0,
  "position_name" int4 DEFAULT 0,
  "position_rank" int4 DEFAULT 0,
  "user_name" varchar(30) COLLATE "pg_catalog"."default" NOT NULL,
  "nick_name" varchar(30) COLLATE "pg_catalog"."default" NOT NULL,
  "user_type" varchar(2) COLLATE "pg_catalog"."default" DEFAULT '00'::character varying,
  "is_staff" int4 DEFAULT 1,
  "email" varchar(50) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "phonenumber" varchar(11) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "job_number" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "birthday" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "age" int4 DEFAULT 0,
  "work_date" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "work_location" int4 DEFAULT 0,
  "native_place" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "nation" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "home_address" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "current_address" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "contact" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "contact_mobile" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "resident_type" int4 DEFAULT 0,
  "resident_place" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "graduate_school" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "graduate_day" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "political" int4 DEFAULT 1,
  "marital_status" int4 DEFAULT 1,
  "idcard" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "education" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "speciality" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "social_account" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "medical_account" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "provident_account" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "bank_account" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "bank_info" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "sex" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "avatar" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "file_ids" varchar(500) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "user_desc" text COLLATE "pg_catalog"."default",
  "is_hide" int4 DEFAULT 0,
  "entry_time" int8 DEFAULT '0'::bigint,
  "delete_time" int8 DEFAULT '0'::bigint,
  "password" varchar(100) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "status" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "del_flag" char(1) COLLATE "pg_catalog"."default" DEFAULT '0'::bpchar,
  "login_ip" varchar(128) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "login_num" int4 DEFAULT 0,
  "is_lock" int4 DEFAULT 0,
  "login_date" timestamp(6),
  "pwd_update_date" timestamp(6),
  "create_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "create_time" timestamp(6),
  "update_by" varchar(64) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "update_time" timestamp(6),
  "remark" varchar(500) COLLATE "pg_catalog"."default",
  "auth_did" int4 DEFAULT 0,
  "auth_dids" varchar(500) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "son_dids" varchar(500) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "admin_status" int4 DEFAULT 1,
  "city" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "city_id" varchar(255) COLLATE "pg_catalog"."default" DEFAULT ''::character varying,
  "tenant_id" int8 NOT NULL DEFAULT '1'::bigint,
  "account_id" int8
)
;
COMMENT ON COLUMN "public"."sys_user"."user_id" IS '用户ID';
COMMENT ON COLUMN "public"."sys_user"."dept_id" IS '部门ID';
COMMENT ON COLUMN "public"."sys_user"."did" IS '主部门id';
COMMENT ON COLUMN "public"."sys_user"."pid" IS '上级主管id';
COMMENT ON COLUMN "public"."sys_user"."position_id" IS '职位id';
COMMENT ON COLUMN "public"."sys_user"."position_name" IS '职务';
COMMENT ON COLUMN "public"."sys_user"."position_rank" IS '职级';
COMMENT ON COLUMN "public"."sys_user"."user_name" IS '用户账号';
COMMENT ON COLUMN "public"."sys_user"."nick_name" IS '用户昵称';
COMMENT ON COLUMN "public"."sys_user"."user_type" IS '用户类型（00系统用户0未设置,1正式,2试用,3实习）';
COMMENT ON COLUMN "public"."sys_user"."is_staff" IS '身份类型:1企业员工,2劳务派遣,3兼职员工';
COMMENT ON COLUMN "public"."sys_user"."email" IS '用户邮箱';
COMMENT ON COLUMN "public"."sys_user"."phonenumber" IS '手机号码';
COMMENT ON COLUMN "public"."sys_user"."job_number" IS '工号';
COMMENT ON COLUMN "public"."sys_user"."birthday" IS '生日';
COMMENT ON COLUMN "public"."sys_user"."age" IS '年龄';
COMMENT ON COLUMN "public"."sys_user"."work_date" IS '开始工作时间';
COMMENT ON COLUMN "public"."sys_user"."work_location" IS '工作地点';
COMMENT ON COLUMN "public"."sys_user"."native_place" IS '籍贯';
COMMENT ON COLUMN "public"."sys_user"."nation" IS '民族';
COMMENT ON COLUMN "public"."sys_user"."home_address" IS '家庭地址';
COMMENT ON COLUMN "public"."sys_user"."current_address" IS '现居地址';
COMMENT ON COLUMN "public"."sys_user"."contact" IS '紧急联系人';
COMMENT ON COLUMN "public"."sys_user"."contact_mobile" IS '紧急联系人电话';
COMMENT ON COLUMN "public"."sys_user"."resident_type" IS '户口性质:1农村户口,2城镇户口';
COMMENT ON COLUMN "public"."sys_user"."resident_place" IS '户口所在地';
COMMENT ON COLUMN "public"."sys_user"."graduate_school" IS '毕业学校';
COMMENT ON COLUMN "public"."sys_user"."graduate_day" IS '毕业日期';
COMMENT ON COLUMN "public"."sys_user"."political" IS '政治面貌:1中共党员,2团员';
COMMENT ON COLUMN "public"."sys_user"."marital_status" IS '婚姻状况:1未婚,2已婚,3离异';
COMMENT ON COLUMN "public"."sys_user"."idcard" IS '身份证';
COMMENT ON COLUMN "public"."sys_user"."education" IS '学位';
COMMENT ON COLUMN "public"."sys_user"."speciality" IS '专业';
COMMENT ON COLUMN "public"."sys_user"."social_account" IS '社保账号';
COMMENT ON COLUMN "public"."sys_user"."medical_account" IS '医保账号';
COMMENT ON COLUMN "public"."sys_user"."provident_account" IS '公积金账号';
COMMENT ON COLUMN "public"."sys_user"."bank_account" IS '银行卡号';
COMMENT ON COLUMN "public"."sys_user"."bank_info" IS '开户行';
COMMENT ON COLUMN "public"."sys_user"."sex" IS '用户性别（0男 1女 2未知）';
COMMENT ON COLUMN "public"."sys_user"."avatar" IS '头像地址';
COMMENT ON COLUMN "public"."sys_user"."file_ids" IS '档案附件';
COMMENT ON COLUMN "public"."sys_user"."user_desc" IS '员工个人简介';
COMMENT ON COLUMN "public"."sys_user"."is_hide" IS '是否隐藏联系方式:0否,1是';
COMMENT ON COLUMN "public"."sys_user"."entry_time" IS '员工入职日期';
COMMENT ON COLUMN "public"."sys_user"."delete_time" IS '删除时间';
COMMENT ON COLUMN "public"."sys_user"."password" IS '密码';
COMMENT ON COLUMN "public"."sys_user"."status" IS '帐号状态（0正常 1停用）';
COMMENT ON COLUMN "public"."sys_user"."del_flag" IS '删除标志（0代表存在 2代表删除）';
COMMENT ON COLUMN "public"."sys_user"."login_ip" IS '最后登录IP';
COMMENT ON COLUMN "public"."sys_user"."login_num" IS '登录次数';
COMMENT ON COLUMN "public"."sys_user"."is_lock" IS '是否锁屏:1是0否';
COMMENT ON COLUMN "public"."sys_user"."login_date" IS '最后登录时间';
COMMENT ON COLUMN "public"."sys_user"."pwd_update_date" IS '密码最后更新时间';
COMMENT ON COLUMN "public"."sys_user"."create_by" IS '创建者';
COMMENT ON COLUMN "public"."sys_user"."create_time" IS '创建时间';
COMMENT ON COLUMN "public"."sys_user"."update_by" IS '更新者';
COMMENT ON COLUMN "public"."sys_user"."update_time" IS '更新时间';
COMMENT ON COLUMN "public"."sys_user"."remark" IS '备注';
COMMENT ON COLUMN "public"."sys_user"."auth_did" IS '数据权限类型:0仅自己关联的数据,1所属主部门的数据,2所属次部门的数据,3所属主次部门的数据,4所属主部门及其子部门数据,5所属次部门及其子部门数据,6所属主次部门及其子部门数据,7所属主部门所在顶级部门及其子部门数据,8所属次部门所在顶级部门及其子部门数据,9所属主次部门所在顶级部门及其子部门数据,10所有部门数据';
COMMENT ON COLUMN "public"."sys_user"."auth_dids" IS '可见部门数据';
COMMENT ON COLUMN "public"."sys_user"."son_dids" IS '可见子部门数据';
COMMENT ON COLUMN "public"."sys_user"."admin_status" IS '员工状态：-1待入职,0禁止登录,1正常,2离职';
COMMENT ON COLUMN "public"."sys_user"."city" IS '所在城市';
COMMENT ON COLUMN "public"."sys_user"."city_id" IS '城市ID(多ID逗号分隔)';
COMMENT ON COLUMN "public"."sys_user"."tenant_id" IS '租户ID';
COMMENT ON COLUMN "public"."sys_user"."account_id" IS '关联全局账号ID';
COMMENT ON TABLE "public"."sys_user" IS '用户信息表';

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_user_post";
CREATE TABLE "public"."sys_user_post" (
  "user_id" int8 NOT NULL,
  "post_id" int8 NOT NULL
)
;
COMMENT ON COLUMN "public"."sys_user_post"."user_id" IS '用户ID';
COMMENT ON COLUMN "public"."sys_user_post"."post_id" IS '岗位ID';
COMMENT ON TABLE "public"."sys_user_post" IS '用户与岗位关联表';

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_user_role";
CREATE TABLE "public"."sys_user_role" (
  "user_id" int8 NOT NULL,
  "role_id" int8 NOT NULL
)
;
COMMENT ON COLUMN "public"."sys_user_role"."user_id" IS '用户ID';
COMMENT ON COLUMN "public"."sys_user_role"."role_id" IS '角色ID';
COMMENT ON TABLE "public"."sys_user_role" IS '用户和角色关联表';

-- ----------------------------
-- Table structure for sys_user_tenant
-- ----------------------------
DROP TABLE IF EXISTS "public"."sys_user_tenant";
CREATE TABLE "public"."sys_user_tenant" (
  "id" int8 NOT NULL DEFAULT nextval('sys_user_tenant_id_seq'::regclass),
  "user_id" int8 NOT NULL,
  "tenant_id" int8 NOT NULL,
  "tenant_role" varchar(20) COLLATE "pg_catalog"."default" NOT NULL DEFAULT 'member'::character varying,
  "is_default" char(1) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '0'::bpchar,
  "status" char(1) COLLATE "pg_catalog"."default" NOT NULL DEFAULT '0'::bpchar,
  "create_time" timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP
)
;
COMMENT ON TABLE "public"."sys_user_tenant" IS '用户企业归属';

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."ai_chat_config_chat_config_id_seq"
OWNED BY "public"."ai_chat_config"."chat_config_id";
SELECT setval('"public"."ai_chat_config_chat_config_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."ai_models_model_id_seq"
OWNED BY "public"."ai_models"."model_id";
SELECT setval('"public"."ai_models_model_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."gen_table_column_column_id_seq"
OWNED BY "public"."gen_table_column"."column_id";
SELECT setval('"public"."gen_table_column_column_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."gen_table_table_id_seq"
OWNED BY "public"."gen_table"."table_id";
SELECT setval('"public"."gen_table_table_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_admin_group_id_seq"
OWNED BY "public"."oa_admin_group"."id";
SELECT setval('"public"."oa_admin_group_id_seq"', 15, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_admin_id_seq"
OWNED BY "public"."oa_admin"."id";
SELECT setval('"public"."oa_admin_id_seq"', 85, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_admin_log_count_id_seq"
OWNED BY "public"."oa_admin_log_count"."id";
SELECT setval('"public"."oa_admin_log_count_id_seq"', 588, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_admin_log_id_seq"
OWNED BY "public"."oa_admin_log"."id";
SELECT setval('"public"."oa_admin_log_id_seq"', 3576, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_admin_module_id_seq"
OWNED BY "public"."oa_admin_module"."id";
SELECT setval('"public"."oa_admin_module_id_seq"', 12, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_admin_profiles_id_seq"
OWNED BY "public"."oa_admin_profiles"."id";
SELECT setval('"public"."oa_admin_profiles_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_admin_rule_id_seq"
OWNED BY "public"."oa_admin_rule"."id";
SELECT setval('"public"."oa_admin_rule_id_seq"', 432, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_approve_id_seq"
OWNED BY "public"."oa_approve"."id";
SELECT setval('"public"."oa_approve_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_area_id_seq"
OWNED BY "public"."oa_area"."id";
SELECT setval('"public"."oa_area_id_seq"', 460400501, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_article_id_seq"
OWNED BY "public"."oa_article"."id";
SELECT setval('"public"."oa_article_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_attendance_id_seq"
OWNED BY "public"."oa_attendance"."id";
SELECT setval('"public"."oa_attendance_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_attendance_punch_id_seq"
OWNED BY "public"."oa_attendance_punch"."id";
SELECT setval('"public"."oa_attendance_punch_id_seq"', 1149, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_attendance_rule_id_seq"
OWNED BY "public"."oa_attendance_rule"."id";
SELECT setval('"public"."oa_attendance_rule_id_seq"', 5, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_basic_adm_id_seq"
OWNED BY "public"."oa_basic_adm"."id";
SELECT setval('"public"."oa_basic_adm_id_seq"', 19, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_basic_customer_id_seq"
OWNED BY "public"."oa_basic_customer"."id";
SELECT setval('"public"."oa_basic_customer_id_seq"', 20, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_basic_user_id_seq"
OWNED BY "public"."oa_basic_user"."id";
SELECT setval('"public"."oa_basic_user_id_seq"', 38, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_bid_document_id_seq"
OWNED BY "public"."oa_bid_document"."id";
SELECT setval('"public"."oa_bid_document_id_seq"', 51, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_bid_personnel_mapping_id_seq"
OWNED BY "public"."oa_bid_personnel_mapping"."id";
SELECT setval('"public"."oa_bid_personnel_mapping_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_blacklist_id_seq"
OWNED BY "public"."oa_blacklist"."id";
SELECT setval('"public"."oa_blacklist_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_car_fee_id_seq"
OWNED BY "public"."oa_car_fee"."id";
SELECT setval('"public"."oa_car_fee_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_car_id_seq"
OWNED BY "public"."oa_car"."id";
SELECT setval('"public"."oa_car_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_car_mileage_id_seq"
OWNED BY "public"."oa_car_mileage"."id";
SELECT setval('"public"."oa_car_mileage_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_car_repair_id_seq"
OWNED BY "public"."oa_car_repair"."id";
SELECT setval('"public"."oa_car_repair_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_care_cate_id_seq"
OWNED BY "public"."oa_care_cate"."id";
SELECT setval('"public"."oa_care_cate_id_seq"', 5, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_care_id_seq"
OWNED BY "public"."oa_care"."id";
SELECT setval('"public"."oa_care_id_seq"', 3, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_comment_id_seq"
OWNED BY "public"."oa_comment"."id";
SELECT setval('"public"."oa_comment_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_comment_read_id_seq"
OWNED BY "public"."oa_comment_read"."id";
SELECT setval('"public"."oa_comment_read_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_config_back_id_seq"
OWNED BY "public"."oa_config_back"."id";
SELECT setval('"public"."oa_config_back_id_seq"', 6, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_config_id_seq"
OWNED BY "public"."oa_config"."id";
SELECT setval('"public"."oa_config_id_seq"', 6, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_contract_attachment_id_seq"
OWNED BY "public"."oa_contract_attachment"."id";
SELECT setval('"public"."oa_contract_attachment_id_seq"', 4, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_contract_cate_id_seq"
OWNED BY "public"."oa_contract_cate"."id";
SELECT setval('"public"."oa_contract_cate_id_seq"', 5, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_contract_id_seq"
OWNED BY "public"."oa_contract"."id";
SELECT setval('"public"."oa_contract_id_seq"', 118, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_cost_cate_id_seq"
OWNED BY "public"."oa_cost_cate"."id";
SELECT setval('"public"."oa_cost_cate_id_seq"', 7, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_customer_chance_id_seq"
OWNED BY "public"."oa_customer_chance"."id";
SELECT setval('"public"."oa_customer_chance_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_customer_contact_id_seq"
OWNED BY "public"."oa_customer_contact"."id";
SELECT setval('"public"."oa_customer_contact_id_seq"', 106, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_customer_file_id_seq"
OWNED BY "public"."oa_customer_file"."id";
SELECT setval('"public"."oa_customer_file_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_customer_grade_id_seq"
OWNED BY "public"."oa_customer_grade"."id";
SELECT setval('"public"."oa_customer_grade_id_seq"', 7, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_customer_id_seq"
OWNED BY "public"."oa_customer"."id";
SELECT setval('"public"."oa_customer_id_seq"', 102, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_customer_source_id_seq"
OWNED BY "public"."oa_customer_source"."id";
SELECT setval('"public"."oa_customer_source_id_seq"', 10, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_customer_trace_id_seq"
OWNED BY "public"."oa_customer_trace"."id";
SELECT setval('"public"."oa_customer_trace_id_seq"', 4, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_data_auth_id_seq"
OWNED BY "public"."oa_data_auth"."id";
SELECT setval('"public"."oa_data_auth_id_seq"', 7, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_department_admin_id_seq"
OWNED BY "public"."oa_department_admin"."id";
SELECT setval('"public"."oa_department_admin_id_seq"', 34, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_department_change_id_seq"
OWNED BY "public"."oa_department_change"."id";
SELECT setval('"public"."oa_department_change_id_seq"', 9, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_department_id_seq"
OWNED BY "public"."oa_department"."id";
SELECT setval('"public"."oa_department_id_seq"', 33, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_disk_group_id_seq"
OWNED BY "public"."oa_disk_group"."id";
SELECT setval('"public"."oa_disk_group_id_seq"', 1005, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_disk_id_seq"
OWNED BY "public"."oa_disk"."id";
SELECT setval('"public"."oa_disk_id_seq"', 21, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_edit_log_id_seq"
OWNED BY "public"."oa_edit_log"."id";
SELECT setval('"public"."oa_edit_log_id_seq"', 573, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_enterprise_id_seq"
OWNED BY "public"."oa_enterprise"."id";
SELECT setval('"public"."oa_enterprise_id_seq"', 15, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_expense_cate_id_seq"
OWNED BY "public"."oa_expense_cate"."id";
SELECT setval('"public"."oa_expense_cate_id_seq"', 7, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_expense_id_seq"
OWNED BY "public"."oa_expense"."id";
SELECT setval('"public"."oa_expense_id_seq"', 23, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_expense_interfix_id_seq"
OWNED BY "public"."oa_expense_interfix"."id";
SELECT setval('"public"."oa_expense_interfix_id_seq"', 31, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_file_group_id_seq"
OWNED BY "public"."oa_file_group"."id";
SELECT setval('"public"."oa_file_group_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_file_id_seq"
OWNED BY "public"."oa_file"."id";
SELECT setval('"public"."oa_file_id_seq"', 238, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_flow_cate_id_seq"
OWNED BY "public"."oa_flow_cate"."id";
SELECT setval('"public"."oa_flow_cate_id_seq"', 19, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_flow_id_seq"
OWNED BY "public"."oa_flow"."id";
SELECT setval('"public"."oa_flow_id_seq"', 20, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_flow_module_id_seq"
OWNED BY "public"."oa_flow_module"."id";
SELECT setval('"public"."oa_flow_module_id_seq"', 7, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_flow_record_id_seq"
OWNED BY "public"."oa_flow_record"."id";
SELECT setval('"public"."oa_flow_record_id_seq"', 776, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_flow_step_id_seq"
OWNED BY "public"."oa_flow_step"."id";
SELECT setval('"public"."oa_flow_step_id_seq"', 619, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_hr_cost_id_seq"
OWNED BY "public"."oa_hr_cost"."id";
SELECT setval('"public"."oa_hr_cost_id_seq"', 8, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_industry_id_seq"
OWNED BY "public"."oa_industry"."id";
SELECT setval('"public"."oa_industry_id_seq"', 26, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_invoice_id_seq"
OWNED BY "public"."oa_invoice"."id";
SELECT setval('"public"."oa_invoice_id_seq"', 37, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_invoice_income_id_seq"
OWNED BY "public"."oa_invoice_income"."id";
SELECT setval('"public"."oa_invoice_income_id_seq"', 13, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_labor_contract_id_seq"
OWNED BY "public"."oa_labor_contract"."id";
SELECT setval('"public"."oa_labor_contract_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_leaves_id_seq"
OWNED BY "public"."oa_leaves"."id";
SELECT setval('"public"."oa_leaves_id_seq"', 10, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_links_id_seq"
OWNED BY "public"."oa_links"."id";
SELECT setval('"public"."oa_links_id_seq"', 7, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_loan_id_seq"
OWNED BY "public"."oa_loan"."id";
SELECT setval('"public"."oa_loan_id_seq"', 11, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_meeting_order_id_seq"
OWNED BY "public"."oa_meeting_order"."id";
SELECT setval('"public"."oa_meeting_order_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_meeting_records_id_seq"
OWNED BY "public"."oa_meeting_records"."id";
SELECT setval('"public"."oa_meeting_records_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_meeting_room_id_seq"
OWNED BY "public"."oa_meeting_room"."id";
SELECT setval('"public"."oa_meeting_room_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_message_id_seq"
OWNED BY "public"."oa_message"."id";
SELECT setval('"public"."oa_message_id_seq"', 6, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_mobile_bar_id_seq"
OWNED BY "public"."oa_mobile_bar"."id";
SELECT setval('"public"."oa_mobile_bar_id_seq"', 6, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_mobile_menu_id_seq"
OWNED BY "public"."oa_mobile_menu"."id";
SELECT setval('"public"."oa_mobile_menu_id_seq"', 21, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_mobile_types_id_seq"
OWNED BY "public"."oa_mobile_types"."id";
SELECT setval('"public"."oa_mobile_types_id_seq"', 6, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_msg_id_seq"
OWNED BY "public"."oa_msg"."id";
SELECT setval('"public"."oa_msg_id_seq"', 937, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_news_id_seq"
OWNED BY "public"."oa_news"."id";
SELECT setval('"public"."oa_news_id_seq"', 6, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_note_cate_id_seq"
OWNED BY "public"."oa_note_cate"."id";
SELECT setval('"public"."oa_note_cate_id_seq"', 3, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_note_id_seq"
OWNED BY "public"."oa_note"."id";
SELECT setval('"public"."oa_note_id_seq"', 5, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_official_docs_id_seq"
OWNED BY "public"."oa_official_docs"."id";
SELECT setval('"public"."oa_official_docs_id_seq"', 4, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_outs_id_seq"
OWNED BY "public"."oa_outs"."id";
SELECT setval('"public"."oa_outs_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_overtimes_id_seq"
OWNED BY "public"."oa_overtimes"."id";
SELECT setval('"public"."oa_overtimes_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_personal_quit_id_seq"
OWNED BY "public"."oa_personal_quit"."id";
SELECT setval('"public"."oa_personal_quit_id_seq"', 26, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_plan_id_seq"
OWNED BY "public"."oa_plan"."id";
SELECT setval('"public"."oa_plan_id_seq"', 6, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_position_id_seq"
OWNED BY "public"."oa_position"."id";
SELECT setval('"public"."oa_position_id_seq"', 43, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_product_cate_id_seq"
OWNED BY "public"."oa_product_cate"."id";
SELECT setval('"public"."oa_product_cate_id_seq"', 6, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_product_id_seq"
OWNED BY "public"."oa_product"."id";
SELECT setval('"public"."oa_product_id_seq"', 3, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_cate_id_seq"
OWNED BY "public"."oa_project_cate"."id";
SELECT setval('"public"."oa_project_cate_id_seq"', 9, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_document_id_seq"
OWNED BY "public"."oa_project_document"."id";
SELECT setval('"public"."oa_project_document_id_seq"', 3, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_file_id_seq"
OWNED BY "public"."oa_project_file"."id";
SELECT setval('"public"."oa_project_file_id_seq"', 5, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_id_seq"
OWNED BY "public"."oa_project"."id";
SELECT setval('"public"."oa_project_id_seq"', 15, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_monthly_id_seq"
OWNED BY "public"."oa_project_monthly"."id";
SELECT setval('"public"."oa_project_monthly_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_step_id_seq"
OWNED BY "public"."oa_project_step"."id";
SELECT setval('"public"."oa_project_step_id_seq"', 103, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_step_record_id_seq"
OWNED BY "public"."oa_project_step_record"."id";
SELECT setval('"public"."oa_project_step_record_id_seq"', 14, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_task_id_seq"
OWNED BY "public"."oa_project_task"."id";
SELECT setval('"public"."oa_project_task_id_seq"', 10, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_tender_attachment_id_seq"
OWNED BY "public"."oa_project_tender_attachment"."id";
SELECT setval('"public"."oa_project_tender_attachment_id_seq"', 85, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_tender_id_seq"
OWNED BY "public"."oa_project_tender"."id";
SELECT setval('"public"."oa_project_tender_id_seq"', 599, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_project_user_id_seq"
OWNED BY "public"."oa_project_user"."id";
SELECT setval('"public"."oa_project_user_id_seq"', 51, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_property_brand_id_seq"
OWNED BY "public"."oa_property_brand"."id";
SELECT setval('"public"."oa_property_brand_id_seq"', 8, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_property_cate_id_seq"
OWNED BY "public"."oa_property_cate"."id";
SELECT setval('"public"."oa_property_cate_id_seq"', 7, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_property_id_seq"
OWNED BY "public"."oa_property"."id";
SELECT setval('"public"."oa_property_id_seq"', 25, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_property_repair_id_seq"
OWNED BY "public"."oa_property_repair"."id";
SELECT setval('"public"."oa_property_repair_id_seq"', 3, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_property_unit_id_seq"
OWNED BY "public"."oa_property_unit"."id";
SELECT setval('"public"."oa_property_unit_id_seq"', 8, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_purchase_id_seq"
OWNED BY "public"."oa_purchase"."id";
SELECT setval('"public"."oa_purchase_id_seq"', 14, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_purchased_cate_id_seq"
OWNED BY "public"."oa_purchased_cate"."id";
SELECT setval('"public"."oa_purchased_cate_id_seq"', 4, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_purchased_id_seq"
OWNED BY "public"."oa_purchased"."id";
SELECT setval('"public"."oa_purchased_id_seq"', 3, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_resume_id_seq"
OWNED BY "public"."oa_resume"."id";
SELECT setval('"public"."oa_resume_id_seq"', 503, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_resume_project_id_seq"
OWNED BY "public"."oa_resume_project"."id";
SELECT setval('"public"."oa_resume_project_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_resume_work_id_seq"
OWNED BY "public"."oa_resume_work"."id";
SELECT setval('"public"."oa_resume_work_id_seq"', 15, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_rewards_cate_id_seq"
OWNED BY "public"."oa_rewards_cate"."id";
SELECT setval('"public"."oa_rewards_cate_id_seq"', 7, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_rewards_id_seq"
OWNED BY "public"."oa_rewards"."id";
SELECT setval('"public"."oa_rewards_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_schedule_id_seq"
OWNED BY "public"."oa_schedule"."id";
SELECT setval('"public"."oa_schedule_id_seq"', 14, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_seal_cate_id_seq"
OWNED BY "public"."oa_seal_cate"."id";
SELECT setval('"public"."oa_seal_cate_id_seq"', 5, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_seal_id_seq"
OWNED BY "public"."oa_seal"."id";
SELECT setval('"public"."oa_seal_id_seq"', 63, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_service_customer_settlement_id_seq"
OWNED BY "public"."oa_service_customer_settlement"."id";
SELECT setval('"public"."oa_service_customer_settlement_id_seq"', 3, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_services_id_seq"
OWNED BY "public"."oa_services"."id";
SELECT setval('"public"."oa_services_id_seq"', 5, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_social_security_id_seq"
OWNED BY "public"."oa_social_security"."id";
SELECT setval('"public"."oa_social_security_id_seq"', 20, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_social_security_user_id_seq"
OWNED BY "public"."oa_social_security_user"."id";
SELECT setval('"public"."oa_social_security_user_id_seq"', 188, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_step_id_seq"
OWNED BY "public"."oa_step"."id";
SELECT setval('"public"."oa_step_id_seq"', 6, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_supplier_contact_id_seq"
OWNED BY "public"."oa_supplier_contact"."id";
SELECT setval('"public"."oa_supplier_contact_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_supplier_id_seq"
OWNED BY "public"."oa_supplier"."id";
SELECT setval('"public"."oa_supplier_id_seq"', 209, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_talent_id_seq"
OWNED BY "public"."oa_talent"."id";
SELECT setval('"public"."oa_talent_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_template_id_seq"
OWNED BY "public"."oa_template"."id";
SELECT setval('"public"."oa_template_id_seq"', 22, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_tender_document_id_seq"
OWNED BY "public"."oa_tender_document"."id";
SELECT setval('"public"."oa_tender_document_id_seq"', 18, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_tender_requirement_id_seq"
OWNED BY "public"."oa_tender_requirement"."id";
SELECT setval('"public"."oa_tender_requirement_id_seq"', 103, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_third_message_id_seq"
OWNED BY "public"."oa_third_message"."id";
SELECT setval('"public"."oa_third_message_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_ticket_id_seq"
OWNED BY "public"."oa_ticket"."id";
SELECT setval('"public"."oa_ticket_id_seq"', 23, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_ticket_payment_id_seq"
OWNED BY "public"."oa_ticket_payment"."id";
SELECT setval('"public"."oa_ticket_payment_id_seq"', 10, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_timing_task_id_seq"
OWNED BY "public"."oa_timing_task"."id";
SELECT setval('"public"."oa_timing_task_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_trips_id_seq"
OWNED BY "public"."oa_trips"."id";
SELECT setval('"public"."oa_trips_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_website_account_id_seq"
OWNED BY "public"."oa_website_account"."id";
SELECT setval('"public"."oa_website_account_id_seq"', 2929, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_work_cate_id_seq"
OWNED BY "public"."oa_work_cate"."id";
SELECT setval('"public"."oa_work_cate_id_seq"', 16, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_work_id_seq"
OWNED BY "public"."oa_work"."id";
SELECT setval('"public"."oa_work_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."oa_work_record_id_seq"
OWNED BY "public"."oa_work_record"."id";
SELECT setval('"public"."oa_work_record_id_seq"', 1, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."resume_attachment_id_seq"
OWNED BY "public"."resume_attachment"."id";
SELECT setval('"public"."resume_attachment_id_seq"', 9, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."resume_email_template_id_seq"
OWNED BY "public"."resume_email_template"."id";
SELECT setval('"public"."resume_email_template_id_seq"', 2, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."resume_info_id_seq"
OWNED BY "public"."resume_info"."id";
SELECT setval('"public"."resume_info_id_seq"', 17, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."resume_recommend_id_seq"
OWNED BY "public"."resume_recommend"."id";
SELECT setval('"public"."resume_recommend_id_seq"', 27, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_account_account_id_seq"
OWNED BY "public"."sys_account"."account_id";
SELECT setval('"public"."sys_account_account_id_seq"', 96, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_config_config_id_seq"
OWNED BY "public"."sys_config"."config_id";
SELECT setval('"public"."sys_config_config_id_seq"', 9, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_dept_dept_id_seq"
OWNED BY "public"."sys_dept"."dept_id";
SELECT setval('"public"."sys_dept_dept_id_seq"', 134, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_dict_data_dict_code_seq"
OWNED BY "public"."sys_dict_data"."dict_code";
SELECT setval('"public"."sys_dict_data_dict_code_seq"', 270, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_dict_type_dict_id_seq"
OWNED BY "public"."sys_dict_type"."dict_id";
SELECT setval('"public"."sys_dict_type_dict_id_seq"', 146, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_job_job_id_seq"
OWNED BY "public"."sys_job"."job_id";
SELECT setval('"public"."sys_job_job_id_seq"', 9201, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_job_log_job_log_id_seq"
OWNED BY "public"."sys_job_log"."job_log_id";
SELECT setval('"public"."sys_job_log_job_log_id_seq"', 90644, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_logininfor_info_id_seq"
OWNED BY "public"."sys_logininfor"."info_id";
SELECT setval('"public"."sys_logininfor_info_id_seq"', 1939, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_menu_menu_id_seq"
OWNED BY "public"."sys_menu"."menu_id";
SELECT setval('"public"."sys_menu_menu_id_seq"', 9201, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_notice_notice_id_seq"
OWNED BY "public"."sys_notice"."notice_id";
SELECT setval('"public"."sys_notice_notice_id_seq"', 3, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_oper_log_oper_id_seq"
OWNED BY "public"."sys_oper_log"."oper_id";
SELECT setval('"public"."sys_oper_log_oper_id_seq"', 8332, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_post_post_id_seq"
OWNED BY "public"."sys_post"."post_id";
SELECT setval('"public"."sys_post_post_id_seq"', 60, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_role_role_id_seq"
OWNED BY "public"."sys_role"."role_id";
SELECT setval('"public"."sys_role_role_id_seq"', 145, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_tenant_tenant_id_seq"
OWNED BY "public"."sys_tenant"."tenant_id";
SELECT setval('"public"."sys_tenant_tenant_id_seq"', 9, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_user_tenant_id_seq"
OWNED BY "public"."sys_user_tenant"."id";
SELECT setval('"public"."sys_user_tenant_id_seq"', 86, false);

-- ----------------------------
-- Alter sequences owned by
-- ----------------------------
ALTER SEQUENCE "public"."sys_user_user_id_seq"
OWNED BY "public"."sys_user"."user_id";
SELECT setval('"public"."sys_user_user_id_seq"', 296, false);

-- ----------------------------
-- Indexes structure for table ai_chat_config
-- ----------------------------
CREATE UNIQUE INDEX "ai_chat_config_user_id" ON "public"."ai_chat_config" USING btree (
  "user_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table ai_chat_config
-- ----------------------------
ALTER TABLE "public"."ai_chat_config" ADD CONSTRAINT "ai_chat_config_pkey" PRIMARY KEY ("chat_config_id");

-- ----------------------------
-- Primary Key structure for table ai_models
-- ----------------------------
ALTER TABLE "public"."ai_models" ADD CONSTRAINT "ai_models_pkey" PRIMARY KEY ("model_id");

-- ----------------------------
-- Indexes structure for table ai_schema_versions
-- ----------------------------
CREATE INDEX "ai_schema_versions_idx_ai_schema_versions_created_at" ON "public"."ai_schema_versions" USING btree (
  "created_at" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table ai_schema_versions
-- ----------------------------
ALTER TABLE "public"."ai_schema_versions" ADD CONSTRAINT "ai_schema_versions_pkey" PRIMARY KEY ("table_name");

-- ----------------------------
-- Indexes structure for table ai_sessions
-- ----------------------------
CREATE UNIQUE INDEX "ai_sessions_ai_sessions_uq_session_id" ON "public"."ai_sessions" USING btree (
  "session_id" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "ai_sessions_idx_ai_sessions_created_at" ON "public"."ai_sessions" USING btree (
  "created_at" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "ai_sessions_idx_ai_sessions_session_type" ON "public"."ai_sessions" USING btree (
  "session_type" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);

-- ----------------------------
-- Indexes structure for table apscheduler_jobs
-- ----------------------------
CREATE INDEX "apscheduler_jobs_ix_apscheduler_jobs_next_run_time" ON "public"."apscheduler_jobs" USING btree (
  "next_run_time" "pg_catalog"."float8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table apscheduler_jobs
-- ----------------------------
ALTER TABLE "public"."apscheduler_jobs" ADD CONSTRAINT "apscheduler_jobs_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table gen_table
-- ----------------------------
ALTER TABLE "public"."gen_table" ADD CONSTRAINT "gen_table_pkey" PRIMARY KEY ("table_id");

-- ----------------------------
-- Primary Key structure for table gen_table_column
-- ----------------------------
ALTER TABLE "public"."gen_table_column" ADD CONSTRAINT "gen_table_column_pkey" PRIMARY KEY ("column_id");

-- ----------------------------
-- Indexes structure for table oa_admin
-- ----------------------------
CREATE UNIQUE INDEX "oa_admin_id" ON "public"."oa_admin" USING btree (
  "id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_admin
-- ----------------------------
ALTER TABLE "public"."oa_admin" ADD CONSTRAINT "oa_admin_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_admin_group
-- ----------------------------
CREATE UNIQUE INDEX "oa_admin_group_id" ON "public"."oa_admin_group" USING btree (
  "id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_admin_group
-- ----------------------------
ALTER TABLE "public"."oa_admin_group" ADD CONSTRAINT "oa_admin_group_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_admin_log
-- ----------------------------
ALTER TABLE "public"."oa_admin_log" ADD CONSTRAINT "oa_admin_log_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_admin_log_count
-- ----------------------------
ALTER TABLE "public"."oa_admin_log_count" ADD CONSTRAINT "oa_admin_log_count_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_admin_module
-- ----------------------------
ALTER TABLE "public"."oa_admin_module" ADD CONSTRAINT "oa_admin_module_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_admin_profiles
-- ----------------------------
ALTER TABLE "public"."oa_admin_profiles" ADD CONSTRAINT "oa_admin_profiles_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_admin_rule
-- ----------------------------
ALTER TABLE "public"."oa_admin_rule" ADD CONSTRAINT "oa_admin_rule_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_approve
-- ----------------------------
ALTER TABLE "public"."oa_approve" ADD CONSTRAINT "oa_approve_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_area
-- ----------------------------
ALTER TABLE "public"."oa_area" ADD CONSTRAINT "oa_area_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_article
-- ----------------------------
CREATE INDEX "oa_article_idx_article_tenant" ON "public"."oa_article" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_article
-- ----------------------------
ALTER TABLE "public"."oa_article" ADD CONSTRAINT "oa_article_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_attendance
-- ----------------------------
ALTER TABLE "public"."oa_attendance" ADD CONSTRAINT "oa_attendance_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_attendance_punch
-- ----------------------------
CREATE INDEX "oa_attendance_punch_idx_attend_date" ON "public"."oa_attendance_punch" USING btree (
  "attend_date" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_attendance_punch_idx_delete_time" ON "public"."oa_attendance_punch" USING btree (
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_attendance_punch_idx_dept_date" ON "public"."oa_attendance_punch" USING btree (
  "dept_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "attend_date" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_attendance_punch_idx_punch_status" ON "public"."oa_attendance_punch" USING btree (
  "punch_status" "pg_catalog"."int2_ops" ASC NULLS LAST
);
CREATE INDEX "oa_attendance_punch_idx_tenant_id" ON "public"."oa_attendance_punch" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_attendance_punch_idx_user_date" ON "public"."oa_attendance_punch" USING btree (
  "user_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "attend_date" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE UNIQUE INDEX "oa_attendance_punch_uk_user_date_type" ON "public"."oa_attendance_punch" USING btree (
  "user_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "attend_date" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "punch_type" "pg_catalog"."int2_ops" ASC NULLS LAST,
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_attendance_punch
-- ----------------------------
ALTER TABLE "public"."oa_attendance_punch" ADD CONSTRAINT "oa_attendance_punch_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_attendance_rule
-- ----------------------------
CREATE INDEX "oa_attendance_rule_idx_delete_time" ON "public"."oa_attendance_rule" USING btree (
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_attendance_rule_idx_status" ON "public"."oa_attendance_rule" USING btree (
  "status" "pg_catalog"."int2_ops" ASC NULLS LAST
);
CREATE INDEX "oa_attendance_rule_idx_tenant_id" ON "public"."oa_attendance_rule" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_attendance_rule
-- ----------------------------
ALTER TABLE "public"."oa_attendance_rule" ADD CONSTRAINT "oa_attendance_rule_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_basic_adm
-- ----------------------------
ALTER TABLE "public"."oa_basic_adm" ADD CONSTRAINT "oa_basic_adm_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_basic_customer
-- ----------------------------
ALTER TABLE "public"."oa_basic_customer" ADD CONSTRAINT "oa_basic_customer_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_basic_user
-- ----------------------------
ALTER TABLE "public"."oa_basic_user" ADD CONSTRAINT "oa_basic_user_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_bid_document
-- ----------------------------
CREATE UNIQUE INDEX "oa_bid_document_bid_uuid" ON "public"."oa_bid_document" USING btree (
  "bid_uuid" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_bid_document_idx_bid_code" ON "public"."oa_bid_document" USING btree (
  "bid_code" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_bid_document_idx_bid_uuid" ON "public"."oa_bid_document" USING btree (
  "bid_uuid" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_bid_document_idx_status" ON "public"."oa_bid_document" USING btree (
  "status" "pg_catalog"."int2_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_bid_document
-- ----------------------------
ALTER TABLE "public"."oa_bid_document" ADD CONSTRAINT "oa_bid_document_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_bid_personnel_mapping
-- ----------------------------
ALTER TABLE "public"."oa_bid_personnel_mapping" ADD CONSTRAINT "oa_bid_personnel_mapping_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_blacklist
-- ----------------------------
CREATE UNIQUE INDEX "oa_blacklist_id" ON "public"."oa_blacklist" USING btree (
  "id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_blacklist
-- ----------------------------
ALTER TABLE "public"."oa_blacklist" ADD CONSTRAINT "oa_blacklist_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_car
-- ----------------------------
ALTER TABLE "public"."oa_car" ADD CONSTRAINT "oa_car_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_car_fee
-- ----------------------------
ALTER TABLE "public"."oa_car_fee" ADD CONSTRAINT "oa_car_fee_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_car_mileage
-- ----------------------------
ALTER TABLE "public"."oa_car_mileage" ADD CONSTRAINT "oa_car_mileage_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_car_repair
-- ----------------------------
ALTER TABLE "public"."oa_car_repair" ADD CONSTRAINT "oa_car_repair_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_care
-- ----------------------------
ALTER TABLE "public"."oa_care" ADD CONSTRAINT "oa_care_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_care_cate
-- ----------------------------
ALTER TABLE "public"."oa_care_cate" ADD CONSTRAINT "oa_care_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_comment
-- ----------------------------
ALTER TABLE "public"."oa_comment" ADD CONSTRAINT "oa_comment_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_comment_read
-- ----------------------------
ALTER TABLE "public"."oa_comment_read" ADD CONSTRAINT "oa_comment_read_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_config
-- ----------------------------
ALTER TABLE "public"."oa_config" ADD CONSTRAINT "oa_config_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_config_back
-- ----------------------------
ALTER TABLE "public"."oa_config_back" ADD CONSTRAINT "oa_config_back_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_contract
-- ----------------------------
CREATE INDEX "oa_contract_idx_tenant_id" ON "public"."oa_contract" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_contract
-- ----------------------------
ALTER TABLE "public"."oa_contract" ADD CONSTRAINT "oa_contract_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_contract_attachment
-- ----------------------------
CREATE INDEX "oa_contract_attachment_idx_contract_id" ON "public"."oa_contract_attachment" USING btree (
  "contract_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_contract_attachment_idx_delete_time" ON "public"."oa_contract_attachment" USING btree (
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_contract_attachment
-- ----------------------------
ALTER TABLE "public"."oa_contract_attachment" ADD CONSTRAINT "oa_contract_attachment_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_contract_cate
-- ----------------------------
ALTER TABLE "public"."oa_contract_cate" ADD CONSTRAINT "oa_contract_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_cost_cate
-- ----------------------------
ALTER TABLE "public"."oa_cost_cate" ADD CONSTRAINT "oa_cost_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_customer
-- ----------------------------
CREATE INDEX "oa_customer_idx_tenant_id" ON "public"."oa_customer" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_customer
-- ----------------------------
ALTER TABLE "public"."oa_customer" ADD CONSTRAINT "oa_customer_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_customer_chance
-- ----------------------------
CREATE INDEX "oa_customer_chance_idx_tenant_id" ON "public"."oa_customer_chance" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_customer_chance
-- ----------------------------
ALTER TABLE "public"."oa_customer_chance" ADD CONSTRAINT "oa_customer_chance_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_customer_contact
-- ----------------------------
CREATE INDEX "oa_customer_contact_idx_tenant_id" ON "public"."oa_customer_contact" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_customer_contact
-- ----------------------------
ALTER TABLE "public"."oa_customer_contact" ADD CONSTRAINT "oa_customer_contact_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_customer_file
-- ----------------------------
ALTER TABLE "public"."oa_customer_file" ADD CONSTRAINT "oa_customer_file_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_customer_grade
-- ----------------------------
ALTER TABLE "public"."oa_customer_grade" ADD CONSTRAINT "oa_customer_grade_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_customer_source
-- ----------------------------
ALTER TABLE "public"."oa_customer_source" ADD CONSTRAINT "oa_customer_source_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_customer_trace
-- ----------------------------
CREATE INDEX "oa_customer_trace_idx_tenant_id" ON "public"."oa_customer_trace" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_customer_trace
-- ----------------------------
ALTER TABLE "public"."oa_customer_trace" ADD CONSTRAINT "oa_customer_trace_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_data_auth
-- ----------------------------
ALTER TABLE "public"."oa_data_auth" ADD CONSTRAINT "oa_data_auth_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_department
-- ----------------------------
ALTER TABLE "public"."oa_department" ADD CONSTRAINT "oa_department_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_department_admin
-- ----------------------------
ALTER TABLE "public"."oa_department_admin" ADD CONSTRAINT "oa_department_admin_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_department_change
-- ----------------------------
ALTER TABLE "public"."oa_department_change" ADD CONSTRAINT "oa_department_change_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_disk
-- ----------------------------
CREATE INDEX "oa_disk_idx_disk_tenant_parent" ON "public"."oa_disk" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "pid" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_disk
-- ----------------------------
ALTER TABLE "public"."oa_disk" ADD CONSTRAINT "oa_disk_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_disk_group
-- ----------------------------
CREATE INDEX "oa_disk_group_idx_disk_group_tenant" ON "public"."oa_disk_group" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_disk_group
-- ----------------------------
ALTER TABLE "public"."oa_disk_group" ADD CONSTRAINT "oa_disk_group_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_edit_log
-- ----------------------------
ALTER TABLE "public"."oa_edit_log" ADD CONSTRAINT "oa_edit_log_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_enterprise
-- ----------------------------
ALTER TABLE "public"."oa_enterprise" ADD CONSTRAINT "oa_enterprise_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_expense
-- ----------------------------
CREATE INDEX "oa_expense_idx_tenant_id" ON "public"."oa_expense" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_expense
-- ----------------------------
ALTER TABLE "public"."oa_expense" ADD CONSTRAINT "oa_expense_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_expense_cate
-- ----------------------------
ALTER TABLE "public"."oa_expense_cate" ADD CONSTRAINT "oa_expense_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_expense_interfix
-- ----------------------------
CREATE INDEX "oa_expense_interfix_idx_tenant_id" ON "public"."oa_expense_interfix" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_expense_interfix
-- ----------------------------
ALTER TABLE "public"."oa_expense_interfix" ADD CONSTRAINT "oa_expense_interfix_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_file
-- ----------------------------
ALTER TABLE "public"."oa_file" ADD CONSTRAINT "oa_file_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_file_group
-- ----------------------------
ALTER TABLE "public"."oa_file_group" ADD CONSTRAINT "oa_file_group_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_flow
-- ----------------------------
ALTER TABLE "public"."oa_flow" ADD CONSTRAINT "oa_flow_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_flow_cate
-- ----------------------------
ALTER TABLE "public"."oa_flow_cate" ADD CONSTRAINT "oa_flow_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_flow_module
-- ----------------------------
ALTER TABLE "public"."oa_flow_module" ADD CONSTRAINT "oa_flow_module_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_flow_record
-- ----------------------------
ALTER TABLE "public"."oa_flow_record" ADD CONSTRAINT "oa_flow_record_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_flow_step
-- ----------------------------
ALTER TABLE "public"."oa_flow_step" ADD CONSTRAINT "oa_flow_step_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_hr_cost
-- ----------------------------
CREATE INDEX "oa_hr_cost_idx_city_id" ON "public"."oa_hr_cost" USING btree (
  "city_id" "pg_catalog"."int4_ops" ASC NULLS LAST
);
CREATE INDEX "oa_hr_cost_idx_delete_time" ON "public"."oa_hr_cost" USING btree (
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_hr_cost_idx_employee_name" ON "public"."oa_hr_cost" USING btree (
  "employee_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_hr_cost_idx_org_id" ON "public"."oa_hr_cost" USING btree (
  "org_id" "pg_catalog"."int4_ops" ASC NULLS LAST
);
CREATE INDEX "oa_hr_cost_idx_stat_month" ON "public"."oa_hr_cost" USING btree (
  "stat_month" COLLATE "pg_catalog"."default" "pg_catalog"."bpchar_ops" ASC NULLS LAST
);
CREATE UNIQUE INDEX "oa_hr_cost_uk_month_id_card" ON "public"."oa_hr_cost" USING btree (
  "stat_month" COLLATE "pg_catalog"."default" "pg_catalog"."bpchar_ops" ASC NULLS LAST,
  "id_card" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST,
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_hr_cost
-- ----------------------------
ALTER TABLE "public"."oa_hr_cost" ADD CONSTRAINT "oa_hr_cost_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_industry
-- ----------------------------
ALTER TABLE "public"."oa_industry" ADD CONSTRAINT "oa_industry_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_invoice
-- ----------------------------
CREATE INDEX "oa_invoice_idx_tenant_id" ON "public"."oa_invoice" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_invoice
-- ----------------------------
ALTER TABLE "public"."oa_invoice" ADD CONSTRAINT "oa_invoice_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_invoice_income
-- ----------------------------
CREATE INDEX "oa_invoice_income_idx_tenant_id" ON "public"."oa_invoice_income" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_invoice_income
-- ----------------------------
ALTER TABLE "public"."oa_invoice_income" ADD CONSTRAINT "oa_invoice_income_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_labor_contract
-- ----------------------------
CREATE INDEX "oa_labor_contract_idx_tenant_id" ON "public"."oa_labor_contract" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_labor_contract
-- ----------------------------
ALTER TABLE "public"."oa_labor_contract" ADD CONSTRAINT "oa_labor_contract_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_leaves
-- ----------------------------
CREATE INDEX "oa_leaves_idx_tenant_id" ON "public"."oa_leaves" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_leaves
-- ----------------------------
ALTER TABLE "public"."oa_leaves" ADD CONSTRAINT "oa_leaves_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_links
-- ----------------------------
ALTER TABLE "public"."oa_links" ADD CONSTRAINT "oa_links_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_loan
-- ----------------------------
CREATE INDEX "oa_loan_idx_tenant_id" ON "public"."oa_loan" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_loan
-- ----------------------------
ALTER TABLE "public"."oa_loan" ADD CONSTRAINT "oa_loan_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_meeting_order
-- ----------------------------
ALTER TABLE "public"."oa_meeting_order" ADD CONSTRAINT "oa_meeting_order_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_meeting_records
-- ----------------------------
ALTER TABLE "public"."oa_meeting_records" ADD CONSTRAINT "oa_meeting_records_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_meeting_room
-- ----------------------------
ALTER TABLE "public"."oa_meeting_room" ADD CONSTRAINT "oa_meeting_room_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_message
-- ----------------------------
CREATE INDEX "oa_message_idx_tenant_id" ON "public"."oa_message" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_message
-- ----------------------------
ALTER TABLE "public"."oa_message" ADD CONSTRAINT "oa_message_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_mobile_bar
-- ----------------------------
ALTER TABLE "public"."oa_mobile_bar" ADD CONSTRAINT "oa_mobile_bar_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_mobile_menu
-- ----------------------------
ALTER TABLE "public"."oa_mobile_menu" ADD CONSTRAINT "oa_mobile_menu_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_mobile_types
-- ----------------------------
ALTER TABLE "public"."oa_mobile_types" ADD CONSTRAINT "oa_mobile_types_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_msg
-- ----------------------------
CREATE INDEX "oa_msg_idx_tenant_id" ON "public"."oa_msg" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_msg
-- ----------------------------
ALTER TABLE "public"."oa_msg" ADD CONSTRAINT "oa_msg_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_news
-- ----------------------------
CREATE INDEX "oa_news_idx_tenant_id" ON "public"."oa_news" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_news
-- ----------------------------
ALTER TABLE "public"."oa_news" ADD CONSTRAINT "oa_news_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_note
-- ----------------------------
CREATE INDEX "oa_note_idx_tenant_id" ON "public"."oa_note" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_note
-- ----------------------------
ALTER TABLE "public"."oa_note" ADD CONSTRAINT "oa_note_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_note_cate
-- ----------------------------
ALTER TABLE "public"."oa_note_cate" ADD CONSTRAINT "oa_note_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_official_docs
-- ----------------------------
ALTER TABLE "public"."oa_official_docs" ADD CONSTRAINT "oa_official_docs_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_outs
-- ----------------------------
CREATE INDEX "oa_outs_idx_tenant_id" ON "public"."oa_outs" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_outs
-- ----------------------------
ALTER TABLE "public"."oa_outs" ADD CONSTRAINT "oa_outs_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_overtimes
-- ----------------------------
CREATE INDEX "oa_overtimes_idx_tenant_id" ON "public"."oa_overtimes" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_overtimes
-- ----------------------------
ALTER TABLE "public"."oa_overtimes" ADD CONSTRAINT "oa_overtimes_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_personal_quit
-- ----------------------------
ALTER TABLE "public"."oa_personal_quit" ADD CONSTRAINT "oa_personal_quit_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_plan
-- ----------------------------
ALTER TABLE "public"."oa_plan" ADD CONSTRAINT "oa_plan_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_position
-- ----------------------------
ALTER TABLE "public"."oa_position" ADD CONSTRAINT "oa_position_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_position_group
-- ----------------------------
CREATE UNIQUE INDEX "oa_position_group_pid_group_id" ON "public"."oa_position_group" USING btree (
  "pid" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "group_id" "pg_catalog"."int4_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_product
-- ----------------------------
ALTER TABLE "public"."oa_product" ADD CONSTRAINT "oa_product_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_product_cate
-- ----------------------------
ALTER TABLE "public"."oa_product_cate" ADD CONSTRAINT "oa_product_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_project
-- ----------------------------
ALTER TABLE "public"."oa_project" ADD CONSTRAINT "oa_project_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_project_cate
-- ----------------------------
ALTER TABLE "public"."oa_project_cate" ADD CONSTRAINT "oa_project_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_project_document
-- ----------------------------
ALTER TABLE "public"."oa_project_document" ADD CONSTRAINT "oa_project_document_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_project_file
-- ----------------------------
ALTER TABLE "public"."oa_project_file" ADD CONSTRAINT "oa_project_file_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_project_monthly
-- ----------------------------
CREATE INDEX "oa_project_monthly_idx_customer_name" ON "public"."oa_project_monthly" USING btree (
  "customer_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_project_monthly_idx_delete_time" ON "public"."oa_project_monthly" USING btree (
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_project_monthly_idx_project_name" ON "public"."oa_project_monthly" USING btree (
  "project_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_project_monthly_idx_stat_month" ON "public"."oa_project_monthly" USING btree (
  "stat_month" COLLATE "pg_catalog"."default" "pg_catalog"."bpchar_ops" ASC NULLS LAST
);
CREATE INDEX "oa_project_monthly_idx_update_time" ON "public"."oa_project_monthly" USING btree (
  "update_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE UNIQUE INDEX "oa_project_monthly_uk_month_project_customer" ON "public"."oa_project_monthly" USING btree (
  "stat_month" COLLATE "pg_catalog"."default" "pg_catalog"."bpchar_ops" ASC NULLS LAST,
  "project_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST,
  "customer_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST,
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_project_monthly
-- ----------------------------
ALTER TABLE "public"."oa_project_monthly" ADD CONSTRAINT "oa_project_monthly_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_project_step
-- ----------------------------
ALTER TABLE "public"."oa_project_step" ADD CONSTRAINT "oa_project_step_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_project_step_record
-- ----------------------------
ALTER TABLE "public"."oa_project_step_record" ADD CONSTRAINT "oa_project_step_record_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_project_task
-- ----------------------------
ALTER TABLE "public"."oa_project_task" ADD CONSTRAINT "oa_project_task_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_project_tender
-- ----------------------------
CREATE INDEX "oa_project_tender_idx_bid_result" ON "public"."oa_project_tender" USING btree (
  "bid_result" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_project_tender_idx_customer" ON "public"."oa_project_tender" USING btree (
  "customer_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_project_tender_idx_month" ON "public"."oa_project_tender" USING btree (
  "month" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_project_tender_idx_tender_tenant_delete" ON "public"."oa_project_tender" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Checks structure for table oa_project_tender
-- ----------------------------
ALTER TABLE "public"."oa_project_tender" ADD CONSTRAINT "oa_project_tender_has_tender_invoice_check" CHECK (has_tender_invoice::text = ANY (ARRAY['是'::character varying, '否'::character varying]::text[]));
ALTER TABLE "public"."oa_project_tender" ADD CONSTRAINT "oa_project_tender_is_deposit_paid_check" CHECK (is_deposit_paid::text = ANY (ARRAY['是'::character varying, '否'::character varying]::text[]));
ALTER TABLE "public"."oa_project_tender" ADD CONSTRAINT "oa_project_tender_is_deposit_refunded_check" CHECK (is_deposit_refunded::text = ANY (ARRAY['是'::character varying, '否'::character varying]::text[]));
ALTER TABLE "public"."oa_project_tender" ADD CONSTRAINT "oa_project_tender_is_tender_submitted_check" CHECK (is_tender_submitted::text = ANY (ARRAY['是'::character varying, '否'::character varying]::text[]));

-- ----------------------------
-- Primary Key structure for table oa_project_tender
-- ----------------------------
ALTER TABLE "public"."oa_project_tender" ADD CONSTRAINT "oa_project_tender_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_project_tender_attachment
-- ----------------------------
CREATE INDEX "oa_project_tender_attachment_idx_project_tender_id" ON "public"."oa_project_tender_attachment" USING btree (
  "project_tender_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_project_tender_attachment_idx_tender_attachment_tenant" ON "public"."oa_project_tender_attachment" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "project_tender_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_project_tender_attachment
-- ----------------------------
ALTER TABLE "public"."oa_project_tender_attachment" ADD CONSTRAINT "oa_project_tender_attachment_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_project_user
-- ----------------------------
ALTER TABLE "public"."oa_project_user" ADD CONSTRAINT "oa_project_user_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_property
-- ----------------------------
ALTER TABLE "public"."oa_property" ADD CONSTRAINT "oa_property_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_property_brand
-- ----------------------------
ALTER TABLE "public"."oa_property_brand" ADD CONSTRAINT "oa_property_brand_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_property_cate
-- ----------------------------
ALTER TABLE "public"."oa_property_cate" ADD CONSTRAINT "oa_property_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_property_repair
-- ----------------------------
ALTER TABLE "public"."oa_property_repair" ADD CONSTRAINT "oa_property_repair_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_property_unit
-- ----------------------------
ALTER TABLE "public"."oa_property_unit" ADD CONSTRAINT "oa_property_unit_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_purchase
-- ----------------------------
ALTER TABLE "public"."oa_purchase" ADD CONSTRAINT "oa_purchase_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_purchased
-- ----------------------------
ALTER TABLE "public"."oa_purchased" ADD CONSTRAINT "oa_purchased_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_purchased_cate
-- ----------------------------
ALTER TABLE "public"."oa_purchased_cate" ADD CONSTRAINT "oa_purchased_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_resume
-- ----------------------------
CREATE INDEX "oa_resume_idx_source" ON "public"."oa_resume" USING btree (
  "source_type" "pg_catalog"."int2_ops" ASC NULLS LAST,
  "source_id" "pg_catalog"."int4_ops" ASC NULLS LAST
);
CREATE UNIQUE INDEX "oa_resume_resume_uuid" ON "public"."oa_resume" USING btree (
  "resume_uuid" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_resume
-- ----------------------------
ALTER TABLE "public"."oa_resume" ADD CONSTRAINT "oa_resume_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_resume_project
-- ----------------------------
ALTER TABLE "public"."oa_resume_project" ADD CONSTRAINT "oa_resume_project_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_resume_work
-- ----------------------------
ALTER TABLE "public"."oa_resume_work" ADD CONSTRAINT "oa_resume_work_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_rewards
-- ----------------------------
ALTER TABLE "public"."oa_rewards" ADD CONSTRAINT "oa_rewards_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_rewards_cate
-- ----------------------------
ALTER TABLE "public"."oa_rewards_cate" ADD CONSTRAINT "oa_rewards_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_schedule
-- ----------------------------
ALTER TABLE "public"."oa_schedule" ADD CONSTRAINT "oa_schedule_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_seal
-- ----------------------------
CREATE INDEX "oa_seal_idx_tenant_id" ON "public"."oa_seal" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_seal
-- ----------------------------
ALTER TABLE "public"."oa_seal" ADD CONSTRAINT "oa_seal_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_seal_cate
-- ----------------------------
ALTER TABLE "public"."oa_seal_cate" ADD CONSTRAINT "oa_seal_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_service_customer_settlement
-- ----------------------------
CREATE INDEX "oa_service_customer_settlement_idx_customer_name" ON "public"."oa_service_customer_settlement" USING btree (
  "customer_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_service_customer_settlement_idx_delete_time" ON "public"."oa_service_customer_settlement" USING btree (
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_service_customer_settlement_idx_employee_name" ON "public"."oa_service_customer_settlement" USING btree (
  "employee_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "oa_service_customer_settlement_idx_is_settled" ON "public"."oa_service_customer_settlement" USING btree (
  "is_settled" "pg_catalog"."int2_ops" ASC NULLS LAST
);
CREATE INDEX "oa_service_customer_settlement_idx_update_time" ON "public"."oa_service_customer_settlement" USING btree (
  "update_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_service_customer_settlement_idx_year_month" ON "public"."oa_service_customer_settlement" USING btree (
  "stat_year" "pg_catalog"."int2_ops" ASC NULLS LAST,
  "stat_month" "pg_catalog"."int2_ops" ASC NULLS LAST
);
CREATE UNIQUE INDEX "oa_service_customer_settlement_uk_year_month_customer_employee" ON "public"."oa_service_customer_settlement" USING btree (
  "stat_year" "pg_catalog"."int2_ops" ASC NULLS LAST,
  "stat_month" "pg_catalog"."int2_ops" ASC NULLS LAST,
  "customer_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST,
  "employee_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST,
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_service_customer_settlement
-- ----------------------------
ALTER TABLE "public"."oa_service_customer_settlement" ADD CONSTRAINT "oa_service_customer_settlement_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_services
-- ----------------------------
ALTER TABLE "public"."oa_services" ADD CONSTRAINT "oa_services_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_social_security
-- ----------------------------
CREATE INDEX "oa_social_security_idx_tenant_id" ON "public"."oa_social_security" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_social_security
-- ----------------------------
ALTER TABLE "public"."oa_social_security" ADD CONSTRAINT "oa_social_security_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_social_security_user
-- ----------------------------
CREATE INDEX "oa_social_security_user_idx_social_id" ON "public"."oa_social_security_user" USING btree (
  "social_id" "pg_catalog"."int4_ops" ASC NULLS LAST
);
CREATE INDEX "oa_social_security_user_idx_tenant_id" ON "public"."oa_social_security_user" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "oa_social_security_user_idx_user_id" ON "public"."oa_social_security_user" USING btree (
  "user_id" "pg_catalog"."int4_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_social_security_user
-- ----------------------------
ALTER TABLE "public"."oa_social_security_user" ADD CONSTRAINT "oa_social_security_user_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_step
-- ----------------------------
ALTER TABLE "public"."oa_step" ADD CONSTRAINT "oa_step_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_supplier
-- ----------------------------
ALTER TABLE "public"."oa_supplier" ADD CONSTRAINT "oa_supplier_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_supplier_contact
-- ----------------------------
ALTER TABLE "public"."oa_supplier_contact" ADD CONSTRAINT "oa_supplier_contact_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_talent
-- ----------------------------
CREATE UNIQUE INDEX "oa_talent_id" ON "public"."oa_talent" USING btree (
  "id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_talent
-- ----------------------------
ALTER TABLE "public"."oa_talent" ADD CONSTRAINT "oa_talent_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_template
-- ----------------------------
ALTER TABLE "public"."oa_template" ADD CONSTRAINT "oa_template_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_tender_document
-- ----------------------------
CREATE UNIQUE INDEX "oa_tender_document_tender_uuid" ON "public"."oa_tender_document" USING btree (
  "tender_uuid" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_tender_document
-- ----------------------------
ALTER TABLE "public"."oa_tender_document" ADD CONSTRAINT "oa_tender_document_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_tender_requirement
-- ----------------------------
ALTER TABLE "public"."oa_tender_requirement" ADD CONSTRAINT "oa_tender_requirement_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_third_message
-- ----------------------------
ALTER TABLE "public"."oa_third_message" ADD CONSTRAINT "oa_third_message_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_ticket
-- ----------------------------
CREATE INDEX "oa_ticket_idx_tenant_id" ON "public"."oa_ticket" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_ticket
-- ----------------------------
ALTER TABLE "public"."oa_ticket" ADD CONSTRAINT "oa_ticket_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_ticket_payment
-- ----------------------------
CREATE INDEX "oa_ticket_payment_idx_tenant_id" ON "public"."oa_ticket_payment" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_ticket_payment
-- ----------------------------
ALTER TABLE "public"."oa_ticket_payment" ADD CONSTRAINT "oa_ticket_payment_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_timing_task
-- ----------------------------
ALTER TABLE "public"."oa_timing_task" ADD CONSTRAINT "oa_timing_task_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_trips
-- ----------------------------
CREATE INDEX "oa_trips_idx_tenant_id" ON "public"."oa_trips" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_trips
-- ----------------------------
ALTER TABLE "public"."oa_trips" ADD CONSTRAINT "oa_trips_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table oa_website_account
-- ----------------------------
CREATE INDEX "oa_website_account_idx_sort_order" ON "public"."oa_website_account" USING btree (
  "sort" "pg_catalog"."int4_ops" ASC NULLS LAST
);
CREATE INDEX "oa_website_account_idx_website_account_tenant" ON "public"."oa_website_account" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "delete_time" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table oa_website_account
-- ----------------------------
ALTER TABLE "public"."oa_website_account" ADD CONSTRAINT "oa_website_account_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_work
-- ----------------------------
ALTER TABLE "public"."oa_work" ADD CONSTRAINT "oa_work_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_work_cate
-- ----------------------------
ALTER TABLE "public"."oa_work_cate" ADD CONSTRAINT "oa_work_cate_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table oa_work_record
-- ----------------------------
ALTER TABLE "public"."oa_work_record" ADD CONSTRAINT "oa_work_record_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table resume_attachment
-- ----------------------------
CREATE INDEX "resume_attachment_idx_resume_id" ON "public"."resume_attachment" USING btree (
  "resume_id" "pg_catalog"."int4_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table resume_attachment
-- ----------------------------
ALTER TABLE "public"."resume_attachment" ADD CONSTRAINT "resume_attachment_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table resume_email_template
-- ----------------------------
ALTER TABLE "public"."resume_email_template" ADD CONSTRAINT "resume_email_template_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table resume_info
-- ----------------------------
CREATE INDEX "resume_info_idx_status" ON "public"."resume_info" USING btree (
  "status" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);
CREATE INDEX "resume_info_idx_user_id" ON "public"."resume_info" USING btree (
  "user_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table resume_info
-- ----------------------------
ALTER TABLE "public"."resume_info" ADD CONSTRAINT "resume_info_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Primary Key structure for table resume_recommend
-- ----------------------------
ALTER TABLE "public"."resume_recommend" ADD CONSTRAINT "resume_recommend_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- Indexes structure for table sys_account
-- ----------------------------
CREATE UNIQUE INDEX "sys_account_uq_sys_account_user_name" ON "public"."sys_account" USING btree (
  "user_name" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_account
-- ----------------------------
ALTER TABLE "public"."sys_account" ADD CONSTRAINT "sys_account_pkey" PRIMARY KEY ("account_id");

-- ----------------------------
-- Primary Key structure for table sys_config
-- ----------------------------
ALTER TABLE "public"."sys_config" ADD CONSTRAINT "sys_config_pkey" PRIMARY KEY ("config_id");

-- ----------------------------
-- Indexes structure for table sys_dept
-- ----------------------------
CREATE INDEX "sys_dept_idx_tenant_id" ON "public"."sys_dept" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_dept
-- ----------------------------
ALTER TABLE "public"."sys_dept" ADD CONSTRAINT "sys_dept_pkey" PRIMARY KEY ("dept_id");

-- ----------------------------
-- Primary Key structure for table sys_dict_data
-- ----------------------------
ALTER TABLE "public"."sys_dict_data" ADD CONSTRAINT "sys_dict_data_pkey" PRIMARY KEY ("dict_code");

-- ----------------------------
-- Indexes structure for table sys_dict_type
-- ----------------------------
CREATE UNIQUE INDEX "sys_dict_type_dict_type" ON "public"."sys_dict_type" USING btree (
  "dict_type" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_dict_type
-- ----------------------------
ALTER TABLE "public"."sys_dict_type" ADD CONSTRAINT "sys_dict_type_pkey" PRIMARY KEY ("dict_id");

-- ----------------------------
-- Primary Key structure for table sys_job
-- ----------------------------
ALTER TABLE "public"."sys_job" ADD CONSTRAINT "sys_job_pkey" PRIMARY KEY ("job_id", "job_name", "job_group");

-- ----------------------------
-- Primary Key structure for table sys_job_log
-- ----------------------------
ALTER TABLE "public"."sys_job_log" ADD CONSTRAINT "sys_job_log_pkey" PRIMARY KEY ("job_log_id");

-- ----------------------------
-- Indexes structure for table sys_logininfor
-- ----------------------------
CREATE INDEX "sys_logininfor_idx_sys_logininfor_lt" ON "public"."sys_logininfor" USING btree (
  "login_time" "pg_catalog"."timestamp_ops" ASC NULLS LAST
);
CREATE INDEX "sys_logininfor_idx_sys_logininfor_s" ON "public"."sys_logininfor" USING btree (
  "status" COLLATE "pg_catalog"."default" "pg_catalog"."bpchar_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_logininfor
-- ----------------------------
ALTER TABLE "public"."sys_logininfor" ADD CONSTRAINT "sys_logininfor_pkey" PRIMARY KEY ("info_id");

-- ----------------------------
-- Primary Key structure for table sys_menu
-- ----------------------------
ALTER TABLE "public"."sys_menu" ADD CONSTRAINT "sys_menu_pkey" PRIMARY KEY ("menu_id");

-- ----------------------------
-- Primary Key structure for table sys_notice
-- ----------------------------
ALTER TABLE "public"."sys_notice" ADD CONSTRAINT "sys_notice_pkey" PRIMARY KEY ("notice_id");

-- ----------------------------
-- Indexes structure for table sys_oper_log
-- ----------------------------
CREATE INDEX "sys_oper_log_idx_oper_log_tenant_time" ON "public"."sys_oper_log" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "oper_time" "pg_catalog"."timestamp_ops" ASC NULLS LAST
);
CREATE INDEX "sys_oper_log_idx_sys_oper_log_bt" ON "public"."sys_oper_log" USING btree (
  "business_type" "pg_catalog"."int4_ops" ASC NULLS LAST
);
CREATE INDEX "sys_oper_log_idx_sys_oper_log_ot" ON "public"."sys_oper_log" USING btree (
  "oper_time" "pg_catalog"."timestamp_ops" ASC NULLS LAST
);
CREATE INDEX "sys_oper_log_idx_sys_oper_log_s" ON "public"."sys_oper_log" USING btree (
  "status" "pg_catalog"."int4_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_oper_log
-- ----------------------------
ALTER TABLE "public"."sys_oper_log" ADD CONSTRAINT "sys_oper_log_pkey" PRIMARY KEY ("oper_id");

-- ----------------------------
-- Primary Key structure for table sys_post
-- ----------------------------
ALTER TABLE "public"."sys_post" ADD CONSTRAINT "sys_post_pkey" PRIMARY KEY ("post_id");

-- ----------------------------
-- Indexes structure for table sys_post_role
-- ----------------------------
CREATE INDEX "sys_post_role_fk_post_role_role" ON "public"."sys_post_role" USING btree (
  "role_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_post_role
-- ----------------------------
ALTER TABLE "public"."sys_post_role" ADD CONSTRAINT "sys_post_role_pkey" PRIMARY KEY ("post_id", "role_id");

-- ----------------------------
-- Indexes structure for table sys_role
-- ----------------------------
CREATE INDEX "sys_role_idx_sys_role_tenant_id" ON "public"."sys_role" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_role
-- ----------------------------
ALTER TABLE "public"."sys_role" ADD CONSTRAINT "sys_role_pkey" PRIMARY KEY ("role_id");

-- ----------------------------
-- Primary Key structure for table sys_role_dept
-- ----------------------------
ALTER TABLE "public"."sys_role_dept" ADD CONSTRAINT "sys_role_dept_pkey" PRIMARY KEY ("role_id", "dept_id");

-- ----------------------------
-- Primary Key structure for table sys_role_menu
-- ----------------------------
ALTER TABLE "public"."sys_role_menu" ADD CONSTRAINT "sys_role_menu_pkey" PRIMARY KEY ("role_id", "menu_id");

-- ----------------------------
-- Indexes structure for table sys_role_tenant_seed_map
-- ----------------------------
CREATE UNIQUE INDEX "sys_role_tenant_seed_map_uq_cloned_role_id" ON "public"."sys_role_tenant_seed_map" USING btree (
  "cloned_role_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_role_tenant_seed_map
-- ----------------------------
ALTER TABLE "public"."sys_role_tenant_seed_map" ADD CONSTRAINT "sys_role_tenant_seed_map_pkey" PRIMARY KEY ("template_role_id", "tenant_id");

-- ----------------------------
-- Primary Key structure for table sys_role_tenant_user_backup
-- ----------------------------
ALTER TABLE "public"."sys_role_tenant_user_backup" ADD CONSTRAINT "sys_role_tenant_user_backup_pkey" PRIMARY KEY ("user_id", "template_role_id", "tenant_id");

-- ----------------------------
-- Indexes structure for table sys_tenant
-- ----------------------------
CREATE INDEX "sys_tenant_idx_sys_tenant_status" ON "public"."sys_tenant" USING btree (
  "status" COLLATE "pg_catalog"."default" "pg_catalog"."bpchar_ops" ASC NULLS LAST
);
CREATE UNIQUE INDEX "sys_tenant_uk_sys_tenant_code" ON "public"."sys_tenant" USING btree (
  "tenant_code" COLLATE "pg_catalog"."default" "pg_catalog"."text_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_tenant
-- ----------------------------
ALTER TABLE "public"."sys_tenant" ADD CONSTRAINT "sys_tenant_pkey" PRIMARY KEY ("tenant_id");

-- ----------------------------
-- Indexes structure for table sys_tenant_member
-- ----------------------------
CREATE INDEX "sys_tenant_member_idx_sys_tenant_member_tenant" ON "public"."sys_tenant_member" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_tenant_member
-- ----------------------------
ALTER TABLE "public"."sys_tenant_member" ADD CONSTRAINT "sys_tenant_member_pkey" PRIMARY KEY ("account_id", "tenant_id");

-- ----------------------------
-- Indexes structure for table sys_user
-- ----------------------------
CREATE INDEX "sys_user_idx_sys_user_account_id" ON "public"."sys_user" USING btree (
  "account_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE INDEX "sys_user_idx_tenant_id" ON "public"."sys_user" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);
CREATE UNIQUE INDEX "sys_user_uq_sys_user_tenant_account" ON "public"."sys_user" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "account_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_user
-- ----------------------------
ALTER TABLE "public"."sys_user" ADD CONSTRAINT "sys_user_pkey" PRIMARY KEY ("user_id");

-- ----------------------------
-- Primary Key structure for table sys_user_post
-- ----------------------------
ALTER TABLE "public"."sys_user_post" ADD CONSTRAINT "sys_user_post_pkey" PRIMARY KEY ("user_id", "post_id");

-- ----------------------------
-- Primary Key structure for table sys_user_role
-- ----------------------------
ALTER TABLE "public"."sys_user_role" ADD CONSTRAINT "sys_user_role_pkey" PRIMARY KEY ("user_id", "role_id");

-- ----------------------------
-- Indexes structure for table sys_user_tenant
-- ----------------------------
CREATE INDEX "sys_user_tenant_idx_sys_user_tenant_tenant" ON "public"."sys_user_tenant" USING btree (
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "status" COLLATE "pg_catalog"."default" "pg_catalog"."bpchar_ops" ASC NULLS LAST
);
CREATE INDEX "sys_user_tenant_idx_sys_user_tenant_user" ON "public"."sys_user_tenant" USING btree (
  "user_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "status" COLLATE "pg_catalog"."default" "pg_catalog"."bpchar_ops" ASC NULLS LAST
);
CREATE UNIQUE INDEX "sys_user_tenant_uk_sys_user_tenant" ON "public"."sys_user_tenant" USING btree (
  "user_id" "pg_catalog"."int8_ops" ASC NULLS LAST,
  "tenant_id" "pg_catalog"."int8_ops" ASC NULLS LAST
);

-- ----------------------------
-- Primary Key structure for table sys_user_tenant
-- ----------------------------
ALTER TABLE "public"."sys_user_tenant" ADD CONSTRAINT "sys_user_tenant_pkey" PRIMARY KEY ("id");

-- ----------------------------
-- View structure for list_table
-- ----------------------------
CREATE VIEW "public"."list_table" AS
 SELECT c.relname AS table_name,
    obj_description(c.oid) AS table_comment,
    CURRENT_TIMESTAMP AS create_time,
    CURRENT_TIMESTAMP AS update_time
   FROM pg_class c
     LEFT JOIN pg_namespace n ON n.oid = c.relnamespace
  WHERE c.relkind = ANY (ARRAY['r'::"char", 'p'::"char"])
    AND c.relname !~~ 'spatial_%'::text
    AND n.nspname = 'public'::name
    AND n.nspname <> ''::name;

-- ----------------------------
-- View structure for list_column
-- ----------------------------
CREATE VIEW "public"."list_column" AS
 SELECT c.relname AS table_name,
    a.attname AS column_name,
    d.description AS column_comment,
        CASE
            WHEN a.attnotnull AND con.conname IS NULL THEN '1'::text
            ELSE '0'::text
        END AS is_required,
        CASE
            WHEN con.conname IS NOT NULL THEN '1'::text
            ELSE '0'::text
        END AS is_pk,
    a.attnum AS sort,
        CASE
            WHEN "position"(pg_get_expr(ad.adbin, ad.adrelid), ((c.relname::text || '_'::text) || a.attname::text) || '_seq'::text) > 0 THEN '1'::text
            ELSE '0'::text
        END AS is_increment,
    btrim(
        CASE
            WHEN t.typelem <> 0::oid AND t.typlen = '-1'::integer THEN 'ARRAY'::text
            ELSE
            CASE
                WHEN t.typtype = 'd'::"char" THEN format_type(t.typbasetype, NULL::integer)
                ELSE format_type(a.atttypid, NULL::integer)
            END
        END, '"'::text) AS column_type
   FROM pg_attribute a
     JOIN (pg_class c
     JOIN pg_namespace n ON c.relnamespace = n.oid) ON a.attrelid = c.oid
     LEFT JOIN pg_description d ON d.objoid = c.oid AND a.attnum = d.objsubid
     LEFT JOIN pg_constraint con ON con.conrelid = c.oid AND (a.attnum = ANY (con.conkey))
     LEFT JOIN pg_attrdef ad ON a.attrelid = ad.adrelid AND a.attnum = ad.adnum
     LEFT JOIN pg_type t ON a.atttypid = t.oid
  WHERE c.relkind = ANY (ARRAY['r'::"char", 'p'::"char"])
    AND a.attnum > 0
    AND n.nspname = 'public'::name
    AND NOT a.attisdropped
  ORDER BY c.relname, a.attnum;
