-- CRM demo seed for store_id 10001
-- Safe to re-run. It does not overwrite existing records.
-- Demo user/department/role id = 910001

SET @now = UNIX_TIMESTAMP();

-- ============================================================
-- 演示租户字典（与下面演示记录的取值保持一致）
-- ============================================================
INSERT IGNORE INTO tao_config
  (store_id, config_type, config_name, config_value, sort_order, is_system, status, create_time, update_time)
VALUES
  (10001, 'industry', '软件和信息技术服务业', '1', 10, 0, 1, @now, @now),
  (10001, 'industry', '制造业', '2', 20, 0, 1, @now, @now),
  (10001, 'industry', '批发和零售业', '3', 30, 0, 1, @now, @now),
  (10001, 'industry', '建筑业', '4', 40, 0, 1, @now, @now),
  (10001, 'industry', '租赁和商务服务业', '5', 50, 0, 1, @now, @now),
  (10001, 'industry', '其他', '6', 60, 0, 1, @now, @now),
  (10001, 'customer_level', 'A级', '1', 10, 0, 1, @now, @now),
  (10001, 'customer_level', 'B级', '2', 20, 0, 1, @now, @now),
  (10001, 'customer_level', 'C级', '3', 30, 0, 1, @now, @now),
  (10001, 'customer_level', 'D级', '4', 40, 0, 1, @now, @now),
  (10001, 'customer_source', '官网咨询', '1', 10, 0, 1, @now, @now),
  (10001, 'customer_source', '客户介绍', '2', 20, 0, 1, @now, @now),
  (10001, 'customer_source', '展会', '3', 30, 0, 1, @now, @now),
  (10001, 'customer_source', '电话来访', '4', 40, 0, 1, @now, @now),
  (10001, 'customer_source', '广告投放', '5', 50, 0, 1, @now, @now),
  (10001, 'customer_source', '其他', '6', 60, 0, 1, @now, @now),
  (10001, 'customer_group', '重点客户', '1', 10, 0, 1, @now, @now),
  (10001, 'customer_group', '普通客户', '2', 20, 0, 1, @now, @now),
  (10001, 'customer_group', '跟进中', '3', 30, 0, 1, @now, @now),
  (10001, 'customer_group', '流失', '4', 40, 0, 1, @now, @now),
  (10001, 'customer_group', '其他', '5', 50, 0, 1, @now, @now),
  (10001, 'follow_type', '电话', '1', 10, 0, 1, @now, @now),
  (10001, 'follow_type', '拜访', '2', 20, 0, 1, @now, @now),
  (10001, 'follow_type', '微信', '3', 30, 0, 1, @now, @now),
  (10001, 'follow_type', '邮件', '4', 40, 0, 1, @now, @now),
  (10001, 'follow_type', '其他', '5', 50, 0, 1, @now, @now),
  (10001, 'follow_result', '有效', '1', 10, 0, 1, @now, @now),
  (10001, 'follow_result', '无效', '2', 20, 0, 1, @now, @now),
  (10001, 'follow_result', '待定', '3', 30, 0, 1, @now, @now),
  (10001, 'product_category', '财税服务', '1', 10, 0, 1, @now, @now),
  (10001, 'product_category', '工商服务', '2', 20, 0, 1, @now, @now),
  (10001, 'product_category', '咨询服务', '3', 30, 0, 1, @now, @now),
  (10001, 'product_category', '其他', '4', 40, 0, 1, @now, @now),
  (10001, 'currency', 'CNY', '1', 10, 0, 1, @now, @now),
  (10001, 'currency', 'USD', '2', 20, 0, 1, @now, @now),
  (10001, 'currency', 'EUR', '3', 30, 0, 1, @now, @now),
  (10001, 'currency', 'JPY', '4', 40, 0, 1, @now, @now);

-- ============================================================
-- 演示客户（归属演示管理员，可从客户列表直接看到）
-- ============================================================
INSERT INTO tao_crm_customer
  (store_id, customer_name, short_name, customer_code, industry, industry_id,
   level_id, level_name, source, source_id, customer_group, group_id,
   status, funnel_stage, owner_user_id, owner_department_id,
   cs_user_id, cs_department_id, cs_pool_time, creator_user_id,
   last_followup_time, is_delete, create_time, update_time)
SELECT 10001, '演示科技有限公司', '演示科技', 'C-DEMO-10001', '软件和信息技术服务业', 1,
       1, 'A级', '官网咨询', 1, '重点客户', 1,
       1, 3, 910001, 910001,
       910001, 910001, 0, 910001,
       @now, 0, @now, @now
WHERE NOT EXISTS (
  SELECT 1 FROM tao_crm_customer
  WHERE store_id = 10001 AND customer_code = 'C-DEMO-10001'
);

SET @customer_id = (SELECT id FROM tao_crm_customer
                    WHERE store_id = 10001 AND customer_code = 'C-DEMO-10001' LIMIT 1);

-- ============================================================
-- 演示联系人 + 客户关联
-- ============================================================
INSERT INTO tao_crm_contact
  (store_id, contact_name, mobile, is_delete, create_time, update_time)
SELECT 10001, '演示联系人', '13800001001', 0, @now, @now
WHERE NOT EXISTS (
  SELECT 1 FROM tao_crm_contact
  WHERE store_id = 10001 AND mobile = '13800001001'
);

SET @contact_id = (SELECT id FROM tao_crm_contact
                   WHERE store_id = 10001 AND mobile = '13800001001' LIMIT 1);

INSERT INTO tao_crm_contact_customer
  (store_id, contact_id, customer_id, position, department, is_primary, create_time, update_time)
SELECT 10001, @contact_id, @customer_id, '财务负责人', '财务部', 1, @now, @now
WHERE @contact_id IS NOT NULL AND @customer_id IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM tao_crm_contact_customer
    WHERE store_id = 10001 AND contact_id = @contact_id AND customer_id = @customer_id
  );

-- ============================================================
-- 演示线索
-- ============================================================
INSERT INTO tao_crm_lead
  (store_id, lead_name, company_name, contact_person, contact_phone, contact_position,
   industry, source, status, priority, owner_user_id, is_delete, create_time, update_time)
SELECT 10001, '演示财税咨询线索', '演示科技有限公司', '演示联系人', '13800001001', '财务负责人',
       '软件和信息技术服务业', '官网咨询', 1, 2, 910001, 0, @now, @now
WHERE NOT EXISTS (
  SELECT 1 FROM tao_crm_lead
  WHERE store_id = 10001 AND lead_name = '演示财税咨询线索'
);

-- ============================================================
-- 演示跟进 / 产品 / 报价
-- ============================================================
INSERT INTO tao_crm_followup
  (store_id, customer_id, contact_id, follow_type, follow_content, result,
   owner_user_id, follow_date, is_delete, create_time, update_time)
SELECT 10001, @customer_id, @contact_id, '电话', '演示跟进：已确认客户基础需求，可继续安排财税方案沟通。', '有效',
       910001, @now, 0, @now, @now
WHERE @customer_id IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM tao_crm_followup
    WHERE store_id = 10001 AND follow_content LIKE '演示跟进：%'
  );

INSERT INTO tao_crm_product
  (store_id, product_name, product_code, category, specification, unit,
   reference_price, status, sort_order, is_delete, create_time, update_time)
SELECT 10001, '演示小规模企业代理记账', 'P-DEMO-10001', '财税服务', '月度代账及纳税申报', '年',
       9800.00, 1, 1, 0, @now, @now
WHERE NOT EXISTS (
  SELECT 1 FROM tao_crm_product
  WHERE store_id = 10001 AND product_code = 'P-DEMO-10001'
);

INSERT INTO tao_crm_quotation
  (store_id, quotation_no, customer_id, quotation_date, currency, discount_amount,
   total_amount, final_amount, status, owner_user_id, is_delete, create_time, update_time)
SELECT 10001, 'Q-DEMO-10001', @customer_id, @now, 'CNY', 0.00,
       9800.00, 9800.00, 1, 910001, 0, @now, @now
WHERE @customer_id IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM tao_crm_quotation
    WHERE store_id = 10001 AND quotation_no = 'Q-DEMO-10001'
  );

SET @quotation_id = (SELECT id FROM tao_crm_quotation
                     WHERE store_id = 10001 AND quotation_no = 'Q-DEMO-10001' LIMIT 1);

SET @product_id = (SELECT id FROM tao_crm_product
                   WHERE store_id = 10001 AND product_code = 'P-DEMO-10001' LIMIT 1);

INSERT INTO tao_crm_quotation_item
  (store_id, quotation_id, product_id, product_name, specification, unit,
   quantity, unit_price, amount, sort_order, is_delete, create_time, update_time)
SELECT 10001, @quotation_id, @product_id, '演示小规模企业代理记账', '月度代账及纳税申报', '年',
       1, 9800.00, 9800.00, 1, 0, @now, @now
WHERE @quotation_id IS NOT NULL
  AND @product_id IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM tao_crm_quotation_item
    WHERE store_id = 10001 AND quotation_id = @quotation_id AND product_id = @product_id
  );
