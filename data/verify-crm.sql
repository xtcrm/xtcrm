-- CRM deployment verification
-- 输出：缺失表清单 + 各数据集计数。计数为 0 或缺失表非空时需要排查。

-- ============================================================
-- 1) 缺失的平台核心表
-- ============================================================
SELECT 'missing_core_table' AS check_group, t.name AS item
FROM (
  SELECT 'tao_store' AS name UNION ALL
  SELECT 'tao_store_user' UNION ALL
  SELECT 'tao_store_role' UNION ALL
  SELECT 'tao_store_role_menu' UNION ALL
  SELECT 'tao_store_menu' UNION ALL
  SELECT 'tao_store_department' UNION ALL
  SELECT 'tao_store_user_department' UNION ALL
  SELECT 'tao_store_user_role' UNION ALL
  SELECT 'tao_config' UNION ALL
  SELECT 'tao_store_setting' UNION ALL
  SELECT 'tao_upload_file' UNION ALL
  SELECT 'tao_skill_migration'
) t
LEFT JOIN information_schema.TABLES x
  ON x.TABLE_SCHEMA = DATABASE() AND x.TABLE_NAME = t.name
WHERE x.TABLE_NAME IS NULL

UNION ALL

-- ============================================================
-- 2) 缺失的 CRM 模块表（64 张）
-- ============================================================
SELECT 'missing_crm_table' AS check_group, t.name AS item
FROM (
  SELECT 'tao_crm_customer' AS name UNION ALL
  SELECT 'tao_crm_touchpoint' UNION ALL
  SELECT 'tao_crm_service_ticket' UNION ALL
  SELECT 'tao_crm_contact' UNION ALL
  SELECT 'tao_crm_contact_customer' UNION ALL
  SELECT 'tao_crm_lead' UNION ALL
  SELECT 'tao_crm_followup' UNION ALL
  SELECT 'tao_crm_calendar_event' UNION ALL
  SELECT 'tao_crm_calendar_greeting' UNION ALL
  SELECT 'tao_crm_quotation' UNION ALL
  SELECT 'tao_crm_quotation_item' UNION ALL
  SELECT 'tao_crm_contract' UNION ALL
  SELECT 'tao_crm_contract_item' UNION ALL
  SELECT 'tao_crm_order' UNION ALL
  SELECT 'tao_crm_order_item' UNION ALL
  SELECT 'tao_crm_product' UNION ALL
  SELECT 'tao_crm_notification' UNION ALL
  SELECT 'tao_crm_insight' UNION ALL
  SELECT 'tao_crm_projection' UNION ALL
  SELECT 'tao_crm_agent_log' UNION ALL
  SELECT 'tao_crm_ai_suggestion' UNION ALL
  SELECT 'tao_crm_event_log' UNION ALL
  SELECT 'tao_crm_knowledge' UNION ALL
  SELECT 'tao_crm_customer_collaborator' UNION ALL
  SELECT 'tao_crm_customer_claim_log' UNION ALL
  SELECT 'tao_crm_custom_field' UNION ALL
  SELECT 'tao_crm_demand_rule' UNION ALL
  SELECT 'tao_crm_demand' UNION ALL
  SELECT 'tao_openclaw_node' UNION ALL
  SELECT 'tao_crm_ai_conversation' UNION ALL
  SELECT 'tao_crm_ai_role' UNION ALL
  SELECT 'tao_crm_ai_tool_log' UNION ALL
  SELECT 'tao_crm_ai_async_task' UNION ALL
  SELECT 'tao_crm_ai_store_role' UNION ALL
  SELECT 'tao_crm_ai_user_memory' UNION ALL
  SELECT 'tao_crm_ai_feedback' UNION ALL
  SELECT 'tao_crm_document' UNION ALL
  SELECT 'tao_app_entity' UNION ALL
  SELECT 'tao_crm_tag_group' UNION ALL
  SELECT 'tao_crm_tag' UNION ALL
  SELECT 'tao_crm_customer_tag' UNION ALL
  SELECT 'tao_crm_contact_tag' UNION ALL
  SELECT 'tao_crm_project' UNION ALL
  SELECT 'tao_crm_project_participant' UNION ALL
  SELECT 'tao_crm_project_review' UNION ALL
  SELECT 'tao_crm_intent' UNION ALL
  SELECT 'tao_crm_payment' UNION ALL
  SELECT 'tao_crm_commission_share' UNION ALL
  SELECT 'tao_crm_commission_record' UNION ALL
  SELECT 'tao_crm_commission_override' UNION ALL
  SELECT 'tao_crm_api_key' UNION ALL
  SELECT 'tao_crm_approval' UNION ALL
  SELECT 'tao_crm_company_profile' UNION ALL
  SELECT 'tao_crm_solution' UNION ALL
  SELECT 'tao_crm_content_agent' UNION ALL
  SELECT 'tao_crm_content_keyword' UNION ALL
  SELECT 'tao_crm_content_output' UNION ALL
  SELECT 'tao_crm_content_style' UNION ALL
  SELECT 'tao_crm_content_topic' UNION ALL
  SELECT 'tao_app_definition' UNION ALL
  SELECT 'tao_app_page' UNION ALL
  SELECT 'tao_app_dict' UNION ALL
  SELECT 'tao_ai_chat_message' UNION ALL
  SELECT 'tao_operation_log'
) t
LEFT JOIN information_schema.TABLES x
  ON x.TABLE_SCHEMA = DATABASE() AND x.TABLE_NAME = t.name
WHERE x.TABLE_NAME IS NULL;

-- ============================================================
-- 3) 演示底座
-- ============================================================
SELECT 'demo_tenant' AS check_group, COUNT(*) AS found_count
FROM tao_store WHERE store_id = 10001 AND is_delete = 0;

SELECT 'demo_admin' AS check_group, COUNT(*) AS found_count
FROM tao_store_user WHERE store_id = 10001 AND user_name = 'crm_admin' AND is_delete = 0;

SELECT 'demo_department' AS check_group, COUNT(*) AS found_count
FROM tao_store_department WHERE store_id = 10001 AND id = 910001 AND is_delete = 0;

SELECT 'demo_role' AS check_group, COUNT(*) AS found_count
FROM tao_store_role WHERE store_id = 10001 AND role_id = 910001;

-- ============================================================
-- 4) 菜单 / 字典 / AI 角色 / 迁移状态
-- 期望：菜单 >= 219，AI 角色 = 3，字典 = 37，迁移记录 = 45
-- ============================================================
SELECT 'crm_menus' AS check_group, COUNT(*) AS found_count
FROM tao_store_menu WHERE fun_type = 'crm';

SELECT 'crm_role_menu' AS check_group, COUNT(*) AS found_count
FROM tao_store_role_menu WHERE store_id = 10001 AND role_id = 910001;

SELECT 'crm_ai_roles' AS check_group, COUNT(*) AS found_count
FROM tao_crm_ai_role WHERE is_active = 1;

SELECT 'demo_dictionary' AS check_group, COUNT(*) AS found_count
FROM tao_config WHERE store_id = 10001 AND status = 1;

SELECT 'crm_migration_state' AS check_group, COUNT(*) AS found_count
FROM tao_skill_migration WHERE skill_name = 'crm';

-- ============================================================
-- 5) 演示业务数据
-- ============================================================
SELECT 'demo_customer' AS check_group, COUNT(*) AS found_count
FROM tao_crm_customer
WHERE store_id = 10001 AND customer_code = 'C-DEMO-10001' AND owner_user_id = 910001 AND is_delete = 0;

SELECT 'demo_contact' AS check_group, COUNT(*) AS found_count
FROM tao_crm_contact WHERE store_id = 10001 AND mobile = '13800001001' AND is_delete = 0;

SELECT 'demo_contact_relation' AS check_group, COUNT(*) AS found_count
FROM tao_crm_contact_customer cc
JOIN tao_crm_contact c ON c.id = cc.contact_id
JOIN tao_crm_customer cu ON cu.id = cc.customer_id
WHERE cc.store_id = 10001
  AND c.mobile = '13800001001'
  AND cu.customer_code = 'C-DEMO-10001';

SELECT 'demo_lead' AS check_group, COUNT(*) AS found_count
FROM tao_crm_lead WHERE store_id = 10001 AND lead_name = '演示财税咨询线索' AND is_delete = 0;

SELECT 'demo_followup' AS check_group, COUNT(*) AS found_count
FROM tao_crm_followup WHERE store_id = 10001 AND follow_content LIKE '演示跟进：%' AND is_delete = 0;

SELECT 'demo_product' AS check_group, COUNT(*) AS found_count
FROM tao_crm_product WHERE store_id = 10001 AND product_code = 'P-DEMO-10001' AND is_delete = 0;

SELECT 'demo_quotation' AS check_group, COUNT(*) AS found_count
FROM tao_crm_quotation WHERE store_id = 10001 AND quotation_no = 'Q-DEMO-10001' AND is_delete = 0;

SELECT 'demo_quotation_item' AS check_group, COUNT(*) AS found_count
FROM tao_crm_quotation_item qi
JOIN tao_crm_quotation q ON q.id = qi.quotation_id
WHERE qi.store_id = 10001 AND q.quotation_no = 'Q-DEMO-10001' AND qi.is_delete = 0;
