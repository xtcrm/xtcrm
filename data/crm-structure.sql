-- CRM structure export generated 2026-12-01
-- Generated from live CRM module tables; no data included
-- Use existing Weshop core tables before importing
SET FOREIGN_KEY_CHECKS=0;

-- ===== tao_crm_customer =====
CREATE TABLE IF NOT EXISTS `tao_crm_customer` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '客户ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `customer_name` varchar(200) NOT NULL DEFAULT '' COMMENT '公司全称',
  `customer_code` varchar(50) NOT NULL DEFAULT '' COMMENT '客户编码 C-YYYYMMDD-NNN',
  `short_name` varchar(100) DEFAULT NULL COMMENT '简称',
  `industry` varchar(100) DEFAULT NULL COMMENT '行业',
  `industry_id` int(11) DEFAULT NULL COMMENT '行业ID',
  `level_id` int(11) DEFAULT NULL COMMENT '客户等级 1=A级 2=B级 3=C级 4=D级',
  `level_name` varchar(50) DEFAULT NULL COMMENT '客户等级名称',
  `source` varchar(100) DEFAULT NULL COMMENT '来源',
  `source_id` int(11) DEFAULT NULL COMMENT '来源ID',
  `customer_group` varchar(100) DEFAULT NULL COMMENT '客户分组',
  `group_id` int(11) DEFAULT NULL COMMENT '分组ID',
  `tax_number` varchar(50) DEFAULT NULL COMMENT '税号',
  `address` varchar(500) DEFAULT NULL COMMENT '公司地址',
  `province` varchar(50) DEFAULT NULL COMMENT '省份',
  `city` varchar(50) DEFAULT NULL COMMENT '城市',
  `area` varchar(50) DEFAULT NULL COMMENT '区县',
  `website` varchar(200) DEFAULT NULL COMMENT '网址',
  `telephone` varchar(30) DEFAULT '' COMMENT '公司电话',
  `email` varchar(100) DEFAULT '' COMMENT '公司邮箱',
  `legal_representative` varchar(50) DEFAULT '' COMMENT '法定代表人',
  `registered_capital` varchar(50) DEFAULT '' COMMENT '注册资本',
  `paid_in_capital` varchar(50) DEFAULT '' COMMENT '实缴资本',
  `established_date` varchar(20) DEFAULT '' COMMENT '成立日期',
  `registration_status` varchar(30) DEFAULT '' COMMENT '登记状态',
  `business_registration_no` varchar(50) DEFAULT '' COMMENT '工商注册号',
  `organization_code` varchar(50) DEFAULT '' COMMENT '组织机构代码',
  `business_term` varchar(100) DEFAULT '' COMMENT '营业期限',
  `taxpayer_qualification` varchar(30) DEFAULT '' COMMENT '纳税人资质',
  `insured_count` varchar(20) DEFAULT '' COMMENT '参保人数',
  `approval_date` varchar(20) DEFAULT '' COMMENT '核准日期',
  `registration_authority` varchar(100) DEFAULT '' COMMENT '登记机关',
  `national_industry` varchar(100) DEFAULT '' COMMENT '国标行业',
  `registered_address` varchar(500) DEFAULT '' COMMENT '注册地址',
  `business_scope` text COMMENT '经营范围',
  `introduction` text COMMENT '公司简介',
  `credit_limit` decimal(12,2) DEFAULT '0.00' COMMENT '信用额度',
  `payment_terms` varchar(200) DEFAULT NULL COMMENT '结算方式',
  `remark` text COMMENT '备注',
  `status` tinyint(1) DEFAULT '1' COMMENT '1=正常 0=停用',
  `owner_user_id` int(11) DEFAULT '0' COMMENT '负责人（store_user），0=公海',
  `owner_department_id` int(11) DEFAULT NULL COMMENT '负责人所属部门（冗余）',
  `cs_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '服务/续费责任人 store_user_id，0=待分配',
  `cs_department_id` int(11) NOT NULL DEFAULT '0' COMMENT '服务责任人所属部门（冗余）',
  `creator_user_id` int(11) DEFAULT NULL COMMENT '录入员（store_user）',
  `user_id` int(11) DEFAULT NULL COMMENT '关联小程序会员（tao_user.id）',
  `funnel_stage` tinyint(1) DEFAULT '1' COMMENT '漏斗阶段 1=初步接触 2=需求确认 3=报价 4=谈判 5=成交',
  `last_followup_time` int(11) DEFAULT NULL COMMENT '最后跟进时间',
  `enter_pool_time` int(11) DEFAULT NULL COMMENT '进入公海的时间',
  `cs_pool_time` int(11) NOT NULL DEFAULT '0' COMMENT '进入客服待分配池时间，0=历史遗留不计时',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '是否删除',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `update_time` int(11) DEFAULT NULL COMMENT '更新时间',
  `ai_score` int(11) DEFAULT '0' COMMENT 'AI评分',
  `ai_tags` varchar(500) DEFAULT NULL COMMENT 'AI标签',
  `ai_suggestion` text COMMENT 'AI跟进建议',
  `ai_portrait` text COMMENT 'AI客户画像JSON',
  `ai_analysis_time` int(11) DEFAULT NULL COMMENT 'AI分析时间',
  `extra` text COMMENT '自定义字段值JSON',
  `ai_signals` text COMMENT 'AI信号提取结果JSON',
  `ai_signals_time` int(11) DEFAULT NULL COMMENT '信号提取时间戳',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_store_code` (`store_id`,`customer_code`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_owner_user` (`owner_user_id`),
  KEY `idx_owner_dept` (`owner_department_id`),
  KEY `idx_creator` (`creator_user_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_funnel_stage` (`funnel_stage`),
  KEY `idx_last_followup` (`last_followup_time`),
  KEY `idx_cs` (`store_id`,`cs_user_id`,`is_delete`),
  KEY `idx_cs_pool` (`store_id`,`cs_user_id`,`cs_pool_time`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='CRM客户表';

-- ===== tao_crm_touchpoint =====
CREATE TABLE IF NOT EXISTS `tao_crm_touchpoint` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '租户',
  `customer_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '客户ID',
  `contact_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '联系人ID，0=未指定',
  `project_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '项目ID，0=未关联',
  `category` varchar(20) NOT NULL DEFAULT 'system' COMMENT 'sales/service/aftersales/tech/finance/presales/delivery/marketing/system',
  `source_type` varchar(30) NOT NULL DEFAULT '' COMMENT '来源实体',
  `source_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '来源主键',
  `event_type` varchar(50) NOT NULL DEFAULT '' COMMENT 'created/assigned/status_changed等',
  `title` varchar(200) NOT NULL DEFAULT '' COMMENT '中文标题',
  `summary` varchar(500) NOT NULL DEFAULT '' COMMENT '一句话补充',
  `detail` json DEFAULT NULL COMMENT '源表快照/专有字段',
  `action_url` varchar(255) NOT NULL DEFAULT '' COMMENT '点回源单据',
  `occurred_at` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '业务时间',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '入库时间',
  `actor_user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '操作人',
  `owner_user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '归属人快照',
  `dept_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '部门快照',
  `visibility` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1内部 2团队 3部门 4管理层 5私有',
  `tags` varchar(255) NOT NULL DEFAULT '' COMMENT '根因/兴趣标签',
  `severity` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0普通 1重要 2紧急',
  `csat` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '满意度0-5',
  `voided_at` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '作废时间，非0时时间轴不显示',
  `dedup_key` varchar(64) NOT NULL DEFAULT '' COMMENT '幂等键',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_source` (`store_id`,`source_type`,`source_id`,`event_type`,`dedup_key`),
  KEY `idx_customer_time` (`store_id`,`customer_id`,`occurred_at`),
  KEY `idx_category_time` (`store_id`,`category`,`occurred_at`),
  KEY `idx_source` (`store_id`,`source_type`,`source_id`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=utf8mb4 COMMENT='客户触点（统一时间轴投影）';

-- ===== tao_crm_service_ticket =====
CREATE TABLE IF NOT EXISTS `tao_crm_service_ticket` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(11) unsigned NOT NULL DEFAULT '0',
  `ticket_no` varchar(30) NOT NULL DEFAULT '' COMMENT 'ST-YYYYMMDD-NNN',
  `customer_id` int(11) unsigned NOT NULL DEFAULT '0',
  `contact_id` int(11) unsigned NOT NULL DEFAULT '0',
  `channel` varchar(20) NOT NULL DEFAULT 'other' COMMENT 'phone/wechat/email/visit/other',
  `category` varchar(20) NOT NULL DEFAULT 'consult' COMMENT 'consult/complaint/suggestion/visit',
  `priority` tinyint(3) unsigned NOT NULL DEFAULT '2' COMMENT '1低 2中 3高 4紧急',
  `title` varchar(200) NOT NULL DEFAULT '',
  `content` text,
  `expect_at` int(11) unsigned NOT NULL DEFAULT '0',
  `remind_sent` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '0未提醒 1到期前已提醒 2到期已提醒',
  `assignee_user_id` int(11) unsigned NOT NULL DEFAULT '0',
  `dept_id` int(11) unsigned NOT NULL DEFAULT '0',
  `status` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1新建 2处理中 3待确认 4已解决 5已关闭',
  `flow_instance_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '平台流程实例ID，0=未走流程',
  `resolution` text,
  `root_cause` varchar(50) NOT NULL DEFAULT '',
  `csat` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `created_by` int(11) unsigned NOT NULL DEFAULT '0',
  `resolved_at` int(11) unsigned NOT NULL DEFAULT '0',
  `closed_at` int(11) unsigned NOT NULL DEFAULT '0',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0',
  `update_time` int(11) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_no` (`store_id`,`ticket_no`),
  KEY `idx_status` (`store_id`,`status`),
  KEY `idx_customer` (`store_id`,`customer_id`),
  KEY `idx_assignee` (`store_id`,`assignee_user_id`),
  KEY `idx_expect` (`store_id`,`status`,`expect_at`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COMMENT='客服单';

-- ===== tao_crm_contact =====
CREATE TABLE IF NOT EXISTS `tao_crm_contact` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '联系人ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `contact_name` varchar(100) NOT NULL DEFAULT '' COMMENT '姓名',
  `mobile` varchar(50) DEFAULT NULL COMMENT '手机',
  `telephone` varchar(50) DEFAULT NULL COMMENT '固话',
  `email` varchar(100) DEFAULT NULL COMMENT '邮箱',
  `wechat` varchar(100) DEFAULT NULL COMMENT '微信号',
  `gender` tinyint(1) DEFAULT '0' COMMENT '性别 0=未知 1=男 2=女',
  `birthday` varchar(10) DEFAULT '' COMMENT '生日 YYYY-MM-DD',
  `is_lunar` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0公历 1农历',
  `id_card` varchar(18) DEFAULT '' COMMENT '身份证号',
  `hometown` varchar(50) DEFAULT '' COMMENT '籍贯',
  `address` varchar(255) DEFAULT '' COMMENT '家庭住址',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_store_mobile` (`store_id`,`mobile`),
  KEY `idx_store_id` (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COMMENT='CRM联系人表';

-- ===== tao_crm_lead =====
CREATE TABLE IF NOT EXISTS `tao_crm_lead` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '线索ID',
  `store_id` int(11) NOT NULL DEFAULT '0',
  `lead_name` varchar(200) NOT NULL DEFAULT '' COMMENT '线索名称',
  `contact_person` varchar(100) DEFAULT NULL COMMENT '联系人',
  `contact_phone` varchar(50) DEFAULT NULL COMMENT '联系人电话',
  `contact_position` varchar(100) DEFAULT NULL COMMENT '联系人职位',
  `company_name` varchar(200) DEFAULT NULL COMMENT '公司名称（可空）',
  `source` varchar(100) DEFAULT NULL COMMENT '线索来源',
  `industry` varchar(100) DEFAULT NULL COMMENT '行业',
  `requirement` text COMMENT '需求描述',
  `expected_amount` decimal(12,2) DEFAULT '0.00' COMMENT '预计金额',
  `priority` tinyint(1) DEFAULT '2' COMMENT '1=低 2=中 3=高',
  `status` tinyint(1) DEFAULT '1' COMMENT '1=新建 2=跟进中 3=已转客户 4=已关闭',
  `customer_id` int(11) DEFAULT NULL COMMENT '转为客户后的ID',
  `owner_user_id` int(11) DEFAULT NULL COMMENT '负责人',
  `next_follow_date` int(11) DEFAULT NULL COMMENT '下次跟进时间',
  `remark` text COMMENT '备注',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_owner` (`owner_user_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COMMENT='CRM线索表';

-- ===== tao_crm_followup =====
CREATE TABLE IF NOT EXISTS `tao_crm_followup` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '跟进ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '客户ID',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '关联项目ID',
  `contact_id` int(11) DEFAULT NULL COMMENT '联系人ID（可空）',
  `follow_type` varchar(50) DEFAULT NULL COMMENT '跟进方式：电话/拜访/微信/邮件/其他',
  `follow_content` text COMMENT '跟进内容',
  `attachment` varchar(500) DEFAULT '' COMMENT '附件',
  `attachment_doc_id` int(11) NOT NULL DEFAULT '0' COMMENT '归档资料ID（crm_document.id，0=未归档）',
  `ai_suggestion` text COMMENT 'AI跟进建议',
  `follow_date` int(11) DEFAULT NULL COMMENT '跟进时间',
  `next_follow_date` int(11) DEFAULT NULL COMMENT '下次跟进时间',
  `next_follow_content` varchar(500) DEFAULT NULL COMMENT '下次跟进计划',
  `result` varchar(50) DEFAULT NULL COMMENT '跟进结果：有效/无效/待定',
  `owner_user_id` int(11) DEFAULT NULL COMMENT '跟进人',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  `intent_id` int(11) NOT NULL DEFAULT '0' COMMENT '关联需求ID',
  PRIMARY KEY (`id`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_owner_user` (`owner_user_id`),
  KEY `idx_project` (`store_id`,`project_id`,`follow_date`),
  KEY `idx_intent` (`store_id`,`intent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=143 DEFAULT CHARSET=utf8mb4 COMMENT='CRM跟进记录表';

-- ===== tao_crm_calendar_event =====
CREATE TABLE IF NOT EXISTS `tao_crm_calendar_event` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0',
  `title` varchar(200) NOT NULL DEFAULT '' COMMENT '事件名称',
  `event_date` date DEFAULT NULL COMMENT '事件日期',
  `is_lunar` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0公历 1农历',
  `end_date` date DEFAULT NULL COMMENT '重复截止日期',
  `repeat_type` varchar(20) NOT NULL DEFAULT 'none' COMMENT 'none/daily/weekly/monthly/yearly',
  `repeat_rule` varchar(500) DEFAULT NULL COMMENT 'JSON: {"interval":1,"days":[1,3,5],"day":15,"month":7}',
  `color` varchar(20) NOT NULL DEFAULT 'blue' COMMENT 'blue/green/orange/purple/pink/cyan/red',
  `content` text COMMENT '备注',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '关联客户',
  `owner_user_id` int(11) NOT NULL DEFAULT '0',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_customer_id` (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COMMENT='CRM自定义日历事件';

-- ===== tao_crm_quotation =====
CREATE TABLE IF NOT EXISTS `tao_crm_quotation` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '报价单ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `quotation_no` varchar(50) NOT NULL DEFAULT '' COMMENT '报价单号 Q-YYYYMMDD-NNN',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '客户ID',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '所属项目ID',
  `contact_id` int(11) DEFAULT NULL COMMENT '联系人ID',
  `currency` varchar(10) DEFAULT 'CNY' COMMENT '币种',
  `quotation_date` int(11) DEFAULT NULL COMMENT '报价日期',
  `valid_days` int(11) DEFAULT '30' COMMENT '有效天数',
  `total_amount` decimal(12,2) DEFAULT '0.00' COMMENT '合计金额',
  `discount_rate` decimal(5,2) DEFAULT '0.00' COMMENT '折扣率',
  `discount_amount` decimal(12,2) DEFAULT '0.00' COMMENT '折扣金额',
  `final_amount` decimal(12,2) DEFAULT '0.00' COMMENT '折后金额',
  `pricing_mode` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1明细型 2总额型',
  `tax_rate` decimal(5,2) DEFAULT '0.00' COMMENT '增值税率(%)',
  `tax_amount` decimal(12,2) DEFAULT '0.00' COMMENT '增值税额',
  `cn_amount_text` varchar(100) DEFAULT '' COMMENT '大写金额',
  `remark` text COMMENT '备注',
  `status` tinyint(1) DEFAULT '1' COMMENT '1草稿 2已发送 3已确认 4已拒绝 5已转订单 6已过期 7已取消',
  `order_id` int(11) DEFAULT NULL COMMENT '关联订单ID',
  `owner_user_id` int(11) DEFAULT NULL COMMENT '负责人',
  `legacy` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=历史数据',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_store_no` (`store_id`,`quotation_no`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_status` (`status`),
  KEY `idx_owner_user` (`owner_user_id`),
  KEY `idx_project` (`store_id`,`project_id`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COMMENT='CRM报价单表';

-- ===== tao_crm_quotation_item =====
CREATE TABLE IF NOT EXISTS `tao_crm_quotation_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '明细ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `quotation_id` int(11) NOT NULL DEFAULT '0' COMMENT '报价单ID',
  `intent_id` int(11) NOT NULL DEFAULT '0' COMMENT '对应需求ID',
  `product_id` int(11) DEFAULT NULL COMMENT '关联产品ID',
  `catalog_id` int(11) NOT NULL DEFAULT '0' COMMENT '服务品类ID',
  `product_name` varchar(200) NOT NULL DEFAULT '' COMMENT '产品名称',
  `specification` varchar(200) DEFAULT NULL COMMENT '规格型号',
  `unit` varchar(50) DEFAULT NULL COMMENT '单位',
  `quantity` decimal(10,2) DEFAULT '0.00' COMMENT '数量',
  `unit_price` decimal(10,2) DEFAULT '0.00' COMMENT '单价',
  `amount` decimal(12,2) DEFAULT '0.00' COMMENT '小计',
  `sort_order` int(11) DEFAULT '0' COMMENT '排序',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_quotation_id` (`quotation_id`),
  KEY `idx_product_id` (`product_id`),
  KEY `idx_intent` (`store_id`,`intent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COMMENT='CRM报价明细表';

-- ===== tao_crm_contract =====
CREATE TABLE IF NOT EXISTS `tao_crm_contract` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '合同ID',
  `store_id` int(11) NOT NULL DEFAULT '0',
  `contract_no` varchar(50) NOT NULL DEFAULT '' COMMENT '合同号 CT-YYYYMMDD-NNN',
  `contract_name` varchar(200) NOT NULL DEFAULT '' COMMENT '合同名称',
  `customer_id` int(11) NOT NULL DEFAULT '0',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '所属项目ID',
  `contact_id` int(11) DEFAULT NULL,
  `quotation_id` int(11) DEFAULT NULL,
  `order_id` int(11) DEFAULT NULL,
  `currency` varchar(10) DEFAULT 'CNY',
  `sign_date` int(11) DEFAULT NULL COMMENT '签订日期',
  `start_date` int(11) DEFAULT NULL,
  `end_date` int(11) DEFAULT NULL,
  `contract_amount` decimal(12,2) DEFAULT '0.00',
  `contract_content` text COMMENT '合同条款',
  `attachment` varchar(500) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1' COMMENT '1草稿 2已签订 3进行中 4已完成 5已终止（展示为已取消）',
  `biz_type` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1新签 2续费 3增购',
  `owner_user_id` int(11) DEFAULT NULL,
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  `legacy` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=历史数据',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_store_no` (`store_id`,`contract_no`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_project` (`store_id`,`project_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COMMENT='CRM合同表';

-- ===== tao_crm_contract_item =====
CREATE TABLE IF NOT EXISTS `tao_crm_contract_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0',
  `contract_id` int(11) NOT NULL DEFAULT '0' COMMENT '合同ID',
  `product_id` int(11) DEFAULT NULL COMMENT '产品ID',
  `product_name` varchar(200) NOT NULL DEFAULT '' COMMENT '产品名称',
  `specification` varchar(200) DEFAULT '' COMMENT '规格',
  `unit` varchar(20) DEFAULT '' COMMENT '单位',
  `quantity` decimal(12,2) DEFAULT '0.00' COMMENT '数量',
  `unit_price` decimal(12,2) DEFAULT '0.00' COMMENT '单价',
  `amount` decimal(12,2) DEFAULT '0.00' COMMENT '小计',
  `sort_order` int(11) DEFAULT '0' COMMENT '排序',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_contract_id` (`contract_id`),
  KEY `idx_store_id` (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COMMENT='CRM合同产品明细';

-- ===== tao_crm_order =====
CREATE TABLE IF NOT EXISTS `tao_crm_order` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `store_id` int(11) NOT NULL DEFAULT '0',
  `order_no` varchar(50) NOT NULL DEFAULT '' COMMENT '订单号 SO-YYYYMMDD-NNN',
  `customer_id` int(11) NOT NULL DEFAULT '0',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '所属项目ID',
  `contact_id` int(11) DEFAULT NULL,
  `quotation_id` int(11) DEFAULT NULL COMMENT '来源报价单',
  `currency` varchar(10) DEFAULT 'CNY',
  `order_date` int(11) DEFAULT NULL,
  `delivery_date` int(11) DEFAULT NULL COMMENT '预计交付日期',
  `total_amount` decimal(12,2) DEFAULT '0.00',
  `discount_amount` decimal(12,2) DEFAULT '0.00',
  `final_amount` decimal(12,2) DEFAULT '0.00',
  `pricing_mode` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1明细型 2总额型',
  `paid_amount` decimal(12,2) DEFAULT '0.00',
  `unpaid_amount` decimal(12,2) DEFAULT '0.00',
  `remark` text,
  `status` tinyint(1) DEFAULT '1' COMMENT '1待确认 2-4进行中（商品：生产中/待发货/已发货） 5已完成 6已取消',
  `biz_type` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1新签 2续费 3增购',
  `payment_status` tinyint(1) DEFAULT '1' COMMENT '1=未付款 2=部分付款 3=已付清',
  `owner_user_id` int(11) DEFAULT NULL,
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  `service_start_time` int(11) DEFAULT NULL COMMENT '服务期开始（周期服务）',
  `service_end_time` int(11) DEFAULT NULL COMMENT '服务期结束（周期服务）',
  `legacy` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=历史数据',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_store_no` (`store_id`,`order_no`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_quotation_id` (`quotation_id`),
  KEY `idx_status` (`status`),
  KEY `idx_project` (`store_id`,`project_id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COMMENT='CRM订单表';

-- ===== tao_crm_order_item =====
CREATE TABLE IF NOT EXISTS `tao_crm_order_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0',
  `order_id` int(11) NOT NULL DEFAULT '0',
  `intent_id` int(11) NOT NULL DEFAULT '0' COMMENT '对应需求ID',
  `product_id` int(11) DEFAULT NULL,
  `catalog_id` int(11) NOT NULL DEFAULT '0' COMMENT '服务品类ID',
  `product_name` varchar(200) NOT NULL DEFAULT '',
  `specification` varchar(200) DEFAULT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `quantity` decimal(10,2) DEFAULT '0.00',
  `unit_price` decimal(10,2) DEFAULT '0.00',
  `amount` decimal(12,2) DEFAULT '0.00',
  `delivered_quantity` decimal(10,2) DEFAULT '0.00',
  `sort_order` int(11) DEFAULT '0',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_intent` (`store_id`,`intent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COMMENT='CRM订单明细表';

-- ===== tao_crm_product =====
CREATE TABLE IF NOT EXISTS `tao_crm_product` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '产品ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `product_name` varchar(200) NOT NULL DEFAULT '' COMMENT '产品名称',
  `product_code` varchar(50) DEFAULT NULL COMMENT '产品编码',
  `specification` varchar(200) DEFAULT NULL COMMENT '规格型号',
  `unit` varchar(50) DEFAULT NULL COMMENT '单位（kg/桶/套…）',
  `category` varchar(100) DEFAULT NULL COMMENT '产品分类',
  `category_id` int(11) DEFAULT NULL COMMENT '产品分类ID',
  `reference_price` decimal(12,2) DEFAULT '0.00' COMMENT '参考单价',
  `cost_price` decimal(12,2) DEFAULT '0.00' COMMENT '成本价',
  `image_url` varchar(500) DEFAULT NULL COMMENT '产品图片',
  `description` text COMMENT '产品描述',
  `status` tinyint(1) DEFAULT '1' COMMENT '1=上架 0=下架',
  `sort_order` int(11) DEFAULT '0' COMMENT '排序',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_category` (`category`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COMMENT='CRM产品表';

-- ===== tao_crm_notification =====
CREATE TABLE IF NOT EXISTS `tao_crm_notification` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL COMMENT '接收人',
  `type` varchar(50) NOT NULL COMMENT 'insight_alert/insight_digest/agent_action/approval',
  `title` varchar(200) NOT NULL,
  `content` varchar(500) DEFAULT NULL,
  `source_type` varchar(50) DEFAULT NULL COMMENT 'insight/agent/approval',
  `source_id` int(11) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `read_time` int(11) DEFAULT NULL,
  `action_url` varchar(200) DEFAULT NULL COMMENT '点击跳转前端路由',
  `create_time` int(11) NOT NULL,
  `store_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_user_read` (`user_id`,`is_read`,`create_time`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COMMENT='CRM通知';

-- ===== tao_crm_insight =====
CREATE TABLE IF NOT EXISTS `tao_crm_insight` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `idempotency_key` varchar(100) NOT NULL COMMENT '幂等键：type:target:user:date',
  `type` varchar(50) NOT NULL COMMENT 'followup_overdue/repurchase_window/pool_warning/churn_risk/dormant/cross_sell/anomaly/health_score',
  `priority` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0=普通 1=重要 2=紧急',
  `status` varchar(20) NOT NULL DEFAULT 'active' COMMENT 'active/dismissed/resolved/expired',
  `target_type` varchar(50) DEFAULT NULL COMMENT 'customer/quotation/order',
  `target_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL COMMENT '目标业务员',
  `title` varchar(200) DEFAULT NULL,
  `summary` varchar(500) DEFAULT NULL,
  `detail` json DEFAULT NULL COMMENT '结构化详情',
  `suggestion` varchar(500) DEFAULT NULL COMMENT 'AI行动建议（可空）',
  `suggestion_id` int(11) DEFAULT NULL COMMENT '关联crm_ai_suggestion（阶段3启用）',
  `source_rule` varchar(50) NOT NULL COMMENT '来源规则名',
  `rule_params` json DEFAULT NULL COMMENT '规则参数快照',
  `action_url` varchar(200) DEFAULT NULL COMMENT '点击跳转链接',
  `dismissed_reason` varchar(200) DEFAULT NULL,
  `resolved_by_event_id` int(11) DEFAULT NULL COMMENT '关联crm_event_log.id',
  `create_date` date NOT NULL COMMENT '生成日期',
  `create_time` int(11) NOT NULL,
  `update_time` int(11) DEFAULT NULL,
  `store_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_idempotency` (`idempotency_key`),
  KEY `idx_user_status_pri` (`user_id`,`status`,`priority`),
  KEY `idx_target` (`target_type`,`target_id`),
  KEY `idx_date` (`create_date`),
  KEY `idx_store_date` (`store_id`,`create_date`)
) ENGINE=InnoDB AUTO_INCREMENT=125 DEFAULT CHARSET=utf8mb4 COMMENT='AI洞察缓存';

-- ===== tao_crm_projection =====
CREATE TABLE IF NOT EXISTS `tao_crm_projection` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(50) NOT NULL COMMENT 'funnel_stats/user_performance/customer_health/product_performance/team_ranking/revenue_trend/kpi_dashboard',
  `key` varchar(100) NOT NULL COMMENT '维度键（如user:42或funnel:overall）',
  `data` json NOT NULL COMMENT '投影数据',
  `calculated_at` int(11) NOT NULL COMMENT '计算时间',
  `store_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_type_key` (`type`,`key`,`store_id`),
  KEY `idx_store` (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COMMENT='CRM预计算投影';

-- ===== tao_crm_agent_log =====
CREATE TABLE IF NOT EXISTS `tao_crm_agent_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `session_id` varchar(50) NOT NULL,
  `intent` varchar(200) DEFAULT NULL COMMENT '用户意图',
  `messages` json DEFAULT NULL COMMENT '完整对话记录',
  `tools_called` json DEFAULT NULL COMMENT '[{name,params,result}]',
  `result` json DEFAULT NULL COMMENT '最终输出',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1=成功 0=失败',
  `error` varchar(500) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  `create_time` int(11) NOT NULL,
  `store_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_session` (`session_id`),
  KEY `idx_user_time` (`user_id`,`create_time`)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COMMENT='Agent执行日志';

-- ===== tao_crm_ai_suggestion =====
CREATE TABLE IF NOT EXISTS `tao_crm_ai_suggestion` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `insight_id` int(11) DEFAULT NULL COMMENT '关联 insight',
  `source` varchar(50) NOT NULL COMMENT 'analyze/portrait/insight/followup_suggest/agent',
  `target_type` varchar(50) DEFAULT NULL,
  `target_id` int(11) DEFAULT NULL,
  `prompt_hash` varchar(64) DEFAULT NULL COMMENT 'prompt SHA256（调试用）',
  `content` json NOT NULL COMMENT 'AI 建议内容',
  `accepted` tinyint(1) DEFAULT NULL COMMENT 'null=未操作 0=拒绝 1=采纳',
  `accepted_by` int(11) DEFAULT NULL,
  `accepted_time` int(11) DEFAULT NULL,
  `outcome` varchar(50) DEFAULT NULL COMMENT 'converted/lost/pending/ignored',
  `outcome_data` json DEFAULT NULL,
  `outcome_checked_at` int(11) DEFAULT NULL,
  `create_time` int(11) NOT NULL,
  `store_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_insight` (`insight_id`),
  KEY `idx_target` (`target_type`,`target_id`),
  KEY `idx_source_outcome` (`source`,`outcome`),
  KEY `idx_accepted` (`accepted`,`create_time`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COMMENT='AI建议追踪';

-- ===== tao_crm_event_log =====
CREATE TABLE IF NOT EXISTS `tao_crm_event_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `event_type` varchar(50) NOT NULL COMMENT '事件类型',
  `target_type` varchar(50) NOT NULL COMMENT '主体实体：customer/quotation/order/contract/followup/lead',
  `target_id` int(11) NOT NULL COMMENT '主体ID',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '所属项目ID',
  `actor_user_id` int(11) DEFAULT NULL COMMENT '操作人（store_user_id）',
  `data` json DEFAULT NULL COMMENT '事件负载',
  `create_time` int(11) NOT NULL COMMENT '事件发生时间',
  `store_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_type_time` (`event_type`,`create_time`),
  KEY `idx_target` (`target_type`,`target_id`),
  KEY `idx_store_time` (`store_id`,`create_time`),
  KEY `idx_project_time` (`store_id`,`project_id`,`create_time`)
) ENGINE=InnoDB AUTO_INCREMENT=514 DEFAULT CHARSET=utf8mb4 COMMENT='CRM事件日志（不可变）';

-- ===== tao_crm_knowledge =====
CREATE TABLE IF NOT EXISTS `tao_crm_knowledge` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) DEFAULT NULL,
  `title` varchar(200) NOT NULL COMMENT '标题',
  `content` text COMMENT '内容',
  `category` varchar(50) DEFAULT '' COMMENT '分类: 产品知识/销售话术/竞品对比/成功案例/FAQ',
  `tags` varchar(200) DEFAULT '' COMMENT '标签，逗号分隔',
  `sort_order` int(11) DEFAULT '100',
  `is_delete` tinyint(1) DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store` (`store_id`),
  KEY `idx_category` (`category`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COMMENT='CRM知识库';

-- ===== tao_crm_customer_collaborator =====
CREATE TABLE IF NOT EXISTS `tao_crm_customer_collaborator` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0',
  `customer_id` int(11) NOT NULL DEFAULT '0',
  `user_id` int(11) NOT NULL DEFAULT '0',
  `permission` tinyint(1) DEFAULT '1' COMMENT '1=只读 2=可编辑',
  `remark` varchar(200) DEFAULT NULL COMMENT '共享原因',
  `create_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_customer` (`customer_id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COMMENT='CRM客户协作成员';

-- ===== tao_crm_customer_claim_log =====
CREATE TABLE IF NOT EXISTS `tao_crm_customer_claim_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0',
  `customer_id` int(11) NOT NULL DEFAULT '0',
  `from_user_id` int(11) DEFAULT '0' COMMENT '释放人（0=系统）',
  `to_user_id` int(11) DEFAULT '0' COMMENT '认领人',
  `action` tinyint(1) DEFAULT '1' COMMENT '1=系统掉入 2=主动释放 3=认领 4=管理员分配',
  `slot` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1销售 2客服 3交付',
  `remark` varchar(500) DEFAULT NULL,
  `create_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_slot` (`store_id`,`customer_id`,`slot`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COMMENT='CRM认领记录';

-- ===== tao_crm_custom_field =====
CREATE TABLE IF NOT EXISTS `tao_crm_custom_field` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `entity` varchar(20) NOT NULL DEFAULT 'customer' COMMENT '实体：customer/lead/contact',
  `field_key` varchar(50) NOT NULL COMMENT '字段标识（英文）',
  `field_label` varchar(50) NOT NULL COMMENT '显示名称',
  `field_type` varchar(20) NOT NULL DEFAULT 'text' COMMENT 'text/number/date/select/switch',
  `options` text COMMENT 'select选项JSON',
  `placeholder` varchar(100) DEFAULT '' COMMENT '输入提示',
  `is_required` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否必填',
  `show_in_list` tinyint(4) NOT NULL DEFAULT '0' COMMENT '是否列表显示',
  `sort` int(11) NOT NULL DEFAULT '100' COMMENT '排序',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '1启用 0停用',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_store_entity_key` (`store_id`,`entity`,`field_key`),
  KEY `idx_store_entity` (`store_id`,`entity`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COMMENT='CRM 自定义字段定义';

-- ===== tao_crm_demand_rule =====
CREATE TABLE IF NOT EXISTS `tao_crm_demand_rule` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `rule_key` varchar(50) NOT NULL COMMENT '规则标识',
  `rule_name` varchar(100) NOT NULL COMMENT '显示名',
  `conditions` text COMMENT '条件JSON：[{field,op,value}]',
  `logic` varchar(10) DEFAULT 'all' COMMENT 'all/any',
  `priority` tinyint(4) NOT NULL DEFAULT '2' COMMENT '1高 2中 3低',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '1启用 0停用',
  `min_confidence` decimal(3,2) DEFAULT '0.50',
  `is_builtin` tinyint(4) NOT NULL DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_store_rule` (`store_id`,`rule_key`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COMMENT='CRM 需求类型定义';

-- ===== tao_crm_demand =====
CREATE TABLE IF NOT EXISTS `tao_crm_demand` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `customer_id` int(11) NOT NULL COMMENT '客户ID',
  `rule_key` varchar(50) NOT NULL COMMENT '需求类型',
  `source` varchar(20) NOT NULL DEFAULT 'rule' COMMENT 'rule/ai/manual',
  `confidence` decimal(3,2) DEFAULT NULL,
  `reason` varchar(500) DEFAULT '' COMMENT '命中原因',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '1活跃 2已跟进 3已忽略 4已转化 5已过期',
  `owner_user_id` int(11) DEFAULT NULL COMMENT '跟进负责人',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `uk_customer_rule` (`store_id`,`customer_id`,`rule_key`),
  KEY `idx_owner` (`store_id`,`owner_user_id`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COMMENT='CRM 需求实例';

-- ===== tao_openclaw_node =====
CREATE TABLE IF NOT EXISTS `tao_openclaw_node` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0',
  `name` varchar(100) NOT NULL DEFAULT '',
  `auth_token` varchar(64) NOT NULL DEFAULT '',
  `gateway_url` varchar(255) NOT NULL DEFAULT '',
  `agent_id` varchar(50) NOT NULL DEFAULT 'main',
  `reg_token` varchar(64) NOT NULL DEFAULT '',
  `reg_token_expire` int(10) unsigned NOT NULL DEFAULT '0',
  `status` tinyint(4) NOT NULL DEFAULT '0',
  `last_heartbeat` int(10) unsigned NOT NULL DEFAULT '0',
  `remark` varchar(255) NOT NULL DEFAULT '',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_store` (`store_id`),
  KEY `idx_token` (`auth_token`),
  KEY `idx_reg_token` (`reg_token`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4;

-- ===== tao_crm_ai_conversation =====
CREATE TABLE IF NOT EXISTS `tao_crm_ai_conversation` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `session_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '会话标识',
  `role_key` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'assistant消息的角色来源',
  `role` enum('system','user','assistant','tool') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '消息角色',
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '消息内容',
  `tool_calls` json DEFAULT NULL COMMENT '工具调用记录 {name,args,result}',
  `context_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '上下文类型: customer/lead/calendar/list/general',
  `context_id` int(10) unsigned DEFAULT NULL COMMENT '上下文实体ID',
  `token_count` int(10) unsigned DEFAULT NULL COMMENT '该条消息token用量',
  `status` tinyint(3) unsigned DEFAULT '1' COMMENT '1=active, 0=archived',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_session` (`store_id`,`user_id`,`session_id`),
  KEY `idx_context` (`store_id`,`context_type`,`context_id`),
  KEY `idx_archive` (`store_id`,`user_id`,`status`,`create_time`)
) ENGINE=InnoDB AUTO_INCREMENT=181 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI对话历史';

-- ===== tao_crm_ai_role =====
CREATE TABLE IF NOT EXISTS `tao_crm_ai_role` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `role_key` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色标识: sales/creator/coach',
  `role_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色名称',
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色描述',
  `system_prompt` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'System Prompt',
  `tools` json NOT NULL COMMENT '工具名数组，引用AiToolRegistry',
  `triggers` json NOT NULL COMMENT '触发词配置 {"keywords":[...],"priority":1}',
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '图标',
  `sort_order` int(10) unsigned DEFAULT '0' COMMENT '排序',
  `is_active` tinyint(3) unsigned DEFAULT '1' COMMENT '是否启用',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_role_key` (`role_key`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI数字员工角色定义';

-- ===== tao_crm_ai_tool_log =====
CREATE TABLE IF NOT EXISTS `tao_crm_ai_tool_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `tool_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '工具名称',
  `args` json DEFAULT NULL COMMENT '调用参数',
  `result` json DEFAULT NULL COMMENT '执行结果摘要',
  `success` tinyint(3) unsigned DEFAULT '1' COMMENT '是否成功',
  `duration_ms` int(10) unsigned DEFAULT NULL COMMENT '执行耗时',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`store_id`,`user_id`,`create_time`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI工具调用审计';

-- ===== tao_crm_ai_async_task =====
CREATE TABLE IF NOT EXISTS `tao_crm_ai_async_task` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `task_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '任务ID',
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `session_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '关联会话',
  `tool_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '工具名称',
  `args` json DEFAULT NULL COMMENT '调用参数',
  `result` text COLLATE utf8mb4_unicode_ci COMMENT '执行结果',
  `conversation_id` int(10) unsigned DEFAULT NULL COMMENT '完成后关联的conversation记录ID',
  `status` enum('pending','running','completed','failed') COLLATE utf8mb4_unicode_ci DEFAULT 'pending' COMMENT '状态',
  `error` text COLLATE utf8mb4_unicode_ci COMMENT '错误信息',
  `duration_ms` int(10) unsigned DEFAULT NULL COMMENT '执行耗时',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  `update_time` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_task_id` (`task_id`),
  KEY `idx_status` (`store_id`,`user_id`,`status`),
  KEY `idx_session` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI异步任务';

-- ===== tao_crm_ai_store_role =====
CREATE TABLE IF NOT EXISTS `tao_crm_ai_store_role` (
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `role_key` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '角色标识',
  `enabled` tinyint(3) unsigned DEFAULT '1' COMMENT '是否启用',
  PRIMARY KEY (`store_id`,`role_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='租户AI角色开关';

-- ===== tao_crm_ai_user_memory =====
CREATE TABLE IF NOT EXISTS `tao_crm_ai_user_memory` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `memory_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '记忆键: preferred_style/common_actions/frequent_customers',
  `memory_value` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'JSON记忆值',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_key` (`store_id`,`user_id`,`memory_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户级AI记忆';

-- ===== tao_crm_ai_feedback =====
CREATE TABLE IF NOT EXISTS `tao_crm_ai_feedback` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `conversation_id` int(10) unsigned NOT NULL COMMENT '对话记录ID',
  `rating` tinyint(4) NOT NULL COMMENT '1=好评 0=差评',
  `reason` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '差评原因',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_conv` (`conversation_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI回复质量反馈';

-- ===== tao_crm_document =====
CREATE TABLE IF NOT EXISTS `tao_crm_document` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `customer_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '客户ID',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '所属项目ID',
  `quotation_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '报价单ID(可选)',
  `order_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '订单ID(可选)',
  `contract_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '合同ID(可选)',
  `file_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'upload_file.file_id',
  `category` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '其他' COMMENT '分类:合同/发票/方案/资质/其他',
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '文件标题',
  `remark` text COLLATE utf8mb4_unicode_ci COMMENT '备注',
  `owner_user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '上传者',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '软删除',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  `update_time` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_customer` (`store_id`,`customer_id`,`is_delete`),
  KEY `idx_quotation` (`store_id`,`quotation_id`),
  KEY `idx_order` (`store_id`,`order_id`),
  KEY `idx_contract` (`store_id`,`contract_id`),
  KEY `idx_project` (`store_id`,`project_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客户文件袋';

-- ===== tao_app_entity =====
CREATE TABLE IF NOT EXISTS `tao_app_entity` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `app_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '应用标识',
  `entity_key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '实体标识',
  `entity_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '实体中文名',
  `table_name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '对应MySQL表名',
  `entity_schema` text COLLATE utf8mb4_unicode_ci COMMENT '字段定义JSON',
  `app_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT '' COMMENT '应用名称',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  `update_time` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_entity` (`app_id`,`entity_key`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI应用实体定义';

-- ===== tao_crm_tag_group =====
CREATE TABLE IF NOT EXISTS `tao_crm_tag_group` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '分组名称',
  `target_type` enum('customer','contact') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer' COMMENT '适用对象:customer=客户,contact=联系人',
  `sort_order` int(10) unsigned NOT NULL DEFAULT '100' COMMENT '排序',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  `update_time` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store_target` (`store_id`,`target_type`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM标签分组';

-- ===== tao_crm_tag =====
CREATE TABLE IF NOT EXISTS `tao_crm_tag` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `group_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '分组ID(0=未分组)',
  `target_type` enum('customer','contact') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer' COMMENT '适用对象',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '标签名称',
  `color` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'blue' COMMENT '标签颜色',
  `sort_order` int(10) unsigned NOT NULL DEFAULT '100' COMMENT '排序',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  `update_time` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_store_name_type` (`store_id`,`name`,`target_type`),
  KEY `idx_store_target` (`store_id`,`target_type`),
  KEY `idx_group` (`group_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='CRM标签定义';

-- ===== tao_crm_customer_tag =====
CREATE TABLE IF NOT EXISTS `tao_crm_customer_tag` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '客户ID',
  `tag_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '标签ID',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_customer_tag` (`customer_id`,`tag_id`),
  KEY `idx_tag` (`tag_id`)
) ENGINE=InnoDB AUTO_INCREMENT=88 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='客户-标签关联';

-- ===== tao_crm_contact_tag =====
CREATE TABLE IF NOT EXISTS `tao_crm_contact_tag` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `contact_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '联系人ID',
  `tag_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '标签ID',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_contact_tag` (`contact_id`,`tag_id`),
  KEY `idx_tag` (`tag_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='联系人-标签关联';

-- ===== tao_crm_project_review =====
CREATE TABLE IF NOT EXISTS `tao_crm_project_review` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '审核ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '项目ID',
  `workorder_id` int(11) NOT NULL DEFAULT '0' COMMENT '关联工单 0=成果型',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '客户ID',
  `submit_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '送审人',
  `submit_time` int(11) NOT NULL DEFAULT '0' COMMENT '送审时间',
  `reviewer_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '审核人',
  `assign_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '指派操作人（组长）',
  `assign_time` int(11) NOT NULL DEFAULT '0' COMMENT '指派时间',
  `review_time` int(11) NOT NULL DEFAULT '0' COMMENT '审核时间',
  `result` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0待审 1通过 2退回',
  `reason` varchar(500) NOT NULL DEFAULT '' COMMENT '退回原因',
  `round_no` int(11) NOT NULL DEFAULT '1' COMMENT '第几轮送审',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_pending` (`store_id`,`result`,`submit_time`),
  KEY `idx_project` (`store_id`,`project_id`),
  KEY `idx_reviewer` (`store_id`,`reviewer_user_id`,`result`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='CRM项目审核记录';

-- ===== tao_crm_commission_share =====
CREATE TABLE IF NOT EXISTS `tao_crm_commission_share` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '分账ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `biz_type` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1新签 2续费 3增购',
  `source_type` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1订单 2合同',
  `source_id` int(11) NOT NULL DEFAULT '0' COMMENT '业务单据ID',
  `source_no` varchar(50) NOT NULL DEFAULT '' COMMENT '业务单号',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '客户ID',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '项目ID',
  `user_id` int(11) NOT NULL DEFAULT '0' COMMENT '业绩归属人 store_user_id',
  `post_code` varchar(30) NOT NULL DEFAULT '' COMMENT '岗位快照 sales/cs',
  `role` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1主 2协',
  `ratio` decimal(5,2) NOT NULL DEFAULT '0.00' COMMENT '分成比例%',
  `base_amount` decimal(12,2) NOT NULL DEFAULT '0.00' COMMENT '业务总额快照',
  `share_amount` decimal(12,2) NOT NULL DEFAULT '0.00' COMMENT '应分业绩 = base*ratio',
  `confirmed_amount` decimal(12,2) NOT NULL DEFAULT '0.00' COMMENT '已确认业绩',
  `status` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1生效 2已结束 3已调整',
  `group_no` tinyint(3) NOT NULL DEFAULT '0' COMMENT '分账版本 0=原始 1..=金额调整',
  `adjust_of_id` int(11) NOT NULL DEFAULT '0' COMMENT '调整来源 share_id',
  `lock_time` int(11) NOT NULL DEFAULT '0' COMMENT '比例锁定时间',
  `override_id` int(11) NOT NULL DEFAULT '0' COMMENT '分账覆盖申请ID，0=按规则比例',
  `legacy` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=历史回填',
  `remark` varchar(255) NOT NULL DEFAULT '' COMMENT '备注',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_source_user` (`store_id`,`source_type`,`source_id`,`user_id`,`group_no`),
  KEY `idx_user` (`store_id`,`user_id`,`status`),
  KEY `idx_source` (`store_id`,`source_type`,`source_id`),
  KEY `idx_customer` (`store_id`,`customer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='CRM业绩分账计划';

-- ===== tao_crm_commission_record =====
CREATE TABLE IF NOT EXISTS `tao_crm_commission_record` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '业绩记录ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `share_id` int(11) NOT NULL DEFAULT '0' COMMENT '分账计划ID',
  `payment_id` int(11) NOT NULL DEFAULT '0' COMMENT '收款单ID',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '客户ID',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '项目ID',
  `user_id` int(11) NOT NULL DEFAULT '0' COMMENT '业绩归属人',
  `post_code` varchar(30) NOT NULL DEFAULT '' COMMENT '岗位快照',
  `biz_type` tinyint(3) NOT NULL DEFAULT '1' COMMENT '业务类型快照',
  `ratio` decimal(5,2) NOT NULL DEFAULT '0.00' COMMENT '比例快照',
  `base_amount` decimal(12,2) NOT NULL DEFAULT '0.00' COMMENT '本次回款金额',
  `amount` decimal(12,2) NOT NULL DEFAULT '0.00' COMMENT '本次确认业绩，负数=冲销',
  `confirm_month` char(7) NOT NULL DEFAULT '' COMMENT '归属月 YYYY-MM',
  `confirmed_at` int(11) NOT NULL DEFAULT '0' COMMENT '按回款到账时间',
  `reversal_of_id` int(11) NOT NULL DEFAULT '0' COMMENT '冲销来源 record_id',
  `legacy` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=历史回填',
  `remark` varchar(255) NOT NULL DEFAULT '',
  `create_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_user_month` (`store_id`,`user_id`,`confirm_month`),
  KEY `idx_biz_month` (`store_id`,`biz_type`,`confirm_month`),
  KEY `idx_share` (`share_id`),
  KEY `idx_payment` (`payment_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='CRM业绩确认记录';

-- ===== tao_crm_commission_override =====
CREATE TABLE IF NOT EXISTS `tao_crm_commission_override` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '覆盖申请ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `source_type` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1订单 2合同',
  `source_id` int(11) NOT NULL DEFAULT '0' COMMENT '业务单据ID',
  `source_no` varchar(50) NOT NULL DEFAULT '' COMMENT '业务单号',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '客户ID',
  `biz_type` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1新签 2续费 3增购',
  `default_sales_ratio` decimal(5,2) NOT NULL DEFAULT '0.00' COMMENT '规则比例快照-销售',
  `default_cs_ratio` decimal(5,2) NOT NULL DEFAULT '0.00' COMMENT '规则比例快照-客服',
  `sales_ratio` decimal(5,2) NOT NULL DEFAULT '0.00' COMMENT '申请比例-销售',
  `cs_ratio` decimal(5,2) NOT NULL DEFAULT '0.00' COMMENT '申请比例-客服',
  `reason` varchar(500) NOT NULL DEFAULT '' COMMENT '申请理由（必填）',
  `apply_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '申请人',
  `apply_time` int(11) NOT NULL DEFAULT '0' COMMENT '申请时间',
  `approve_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '审批人',
  `approve_time` int(11) NOT NULL DEFAULT '0' COMMENT '审批时间',
  `approve_remark` varchar(500) NOT NULL DEFAULT '' COMMENT '审批意见',
  `status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0待审 1通过 2驳回 3已失效',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_source` (`store_id`,`source_type`,`source_id`,`status`),
  KEY `idx_pending` (`store_id`,`status`,`apply_time`),
  KEY `idx_apply` (`store_id`,`apply_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='CRM分账比例覆盖申请';


-- ============================================================
-- 2026-12-02 补齐：module.json 漏声明的模块表
-- ============================================================

CREATE TABLE IF NOT EXISTS `tao_crm_contact_customer` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `contact_id` int(11) NOT NULL DEFAULT '0' COMMENT '联系人ID',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '客户ID',
  `position` varchar(100) DEFAULT '' COMMENT '职位',
  `department` varchar(100) DEFAULT '' COMMENT '部门',
  `is_primary` tinyint(1) DEFAULT '0' COMMENT '是否首要联系人',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_contact_customer` (`contact_id`,`customer_id`),
  KEY `idx_customer_id` (`customer_id`),
  KEY `idx_store_id` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='联系人-客户关联表';

CREATE TABLE IF NOT EXISTS `tao_crm_project` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '项目ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `project_no` varchar(50) NOT NULL DEFAULT '' COMMENT '项目号 PJ-YYYYMMDD-NNN',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '客户ID',
  `title` varchar(200) NOT NULL DEFAULT '' COMMENT '项目名称',
  `owner_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '项目负责人 store_user_id',
  `sales_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '销售负责人（客户负责人快照）',
  `cs_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '客服快照（从客户带入）',
  `auditor_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '审核人（指派制，D11）',
  `review_status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '0未送审 1待审核 2已通过 3已退回',
  `status` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1潜在 2进行中 3已完成 4已取消',
  `service_start_time` int(11) DEFAULT NULL COMMENT '服务期开始（周期服务）',
  `service_end_time` int(11) DEFAULT NULL COMMENT '服务期结束（周期服务）',
  `started_at` int(11) DEFAULT NULL COMMENT '进入进行中时间',
  `completed_at` int(11) DEFAULT NULL COMMENT '完成时间',
  `archived_at` int(11) DEFAULT NULL COMMENT '归档时间（标记，不是状态）',
  `remark` varchar(500) NOT NULL DEFAULT '' COMMENT '备注',
  `legacy` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=迁移回填',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '软删除',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_store_no` (`store_id`,`project_no`),
  KEY `idx_customer` (`store_id`,`customer_id`,`status`,`is_delete`),
  KEY `idx_owner` (`store_id`,`owner_user_id`,`status`,`is_delete`),
  KEY `idx_status` (`store_id`,`status`,`is_delete`),
  KEY `idx_archive` (`store_id`,`archived_at`),
  KEY `idx_audit` (`store_id`,`review_status`,`is_delete`),
  KEY `idx_cs` (`store_id`,`cs_user_id`,`status`,`is_delete`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='CRM服务项目';

CREATE TABLE IF NOT EXISTS `tao_crm_project_participant` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '项目ID',
  `user_id` int(11) NOT NULL DEFAULT '0' COMMENT '参与人 store_user_id',
  `permission` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1只读 2可编辑',
  `source` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1手动 2品类默认 3@提及 4导入',
  `invited_by_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '邀请人',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1在任 0已移出',
  `remark` varchar(200) NOT NULL DEFAULT '' COMMENT '备注/邀请原因',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_project_user` (`store_id`,`project_id`,`user_id`),
  KEY `idx_user` (`store_id`,`user_id`,`status`),
  KEY `idx_project` (`store_id`,`project_id`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='CRM项目参与人';

CREATE TABLE IF NOT EXISTS `tao_crm_intent` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '需求ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `intent_no` varchar(50) NOT NULL DEFAULT '' COMMENT '需求号 RQ-YYYYMMDD-NNN',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '客户ID',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '所属项目ID，0=未立项',
  `title` varchar(200) NOT NULL DEFAULT '' COMMENT '需求标题',
  `description` text COMMENT '客户要求/期望',
  `catalog_id` int(11) NOT NULL DEFAULT '0' COMMENT '服务品类 workorder_type.id',
  `service_name` varchar(100) NOT NULL DEFAULT '' COMMENT '品类名快照',
  `quantity` decimal(10,2) NOT NULL DEFAULT '1.00' COMMENT '数量',
  `unit` varchar(20) NOT NULL DEFAULT '' COMMENT '单位',
  `expected_date` int(11) DEFAULT NULL COMMENT '客户期望时间',
  `assignee_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '承接人 store_user_id',
  `sales_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '销售负责人',
  `status` tinyint(3) NOT NULL DEFAULT '1' COMMENT '1草稿 2待报价 3已报价 4已成交 5搁置 6已取消',
  `held_until` int(11) DEFAULT NULL COMMENT '搁置唤醒时间',
  `closed_reason` varchar(200) NOT NULL DEFAULT '' COMMENT '取消/关闭原因',
  `source` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1拜访 2手工 3导入 4客户自助 5规则需求转',
  `source_id` int(11) NOT NULL DEFAULT '0' COMMENT '来源对象ID（如拜访记录ID）',
  `legacy` tinyint(1) NOT NULL DEFAULT '0' COMMENT '1=历史数据',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '软删除',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_store_no` (`store_id`,`intent_no`),
  KEY `idx_customer` (`store_id`,`customer_id`,`status`,`is_delete`),
  KEY `idx_project` (`store_id`,`project_id`,`status`,`is_delete`),
  KEY `idx_assignee` (`store_id`,`assignee_user_id`,`status`,`is_delete`),
  KEY `idx_status` (`store_id`,`status`,`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='CRM客户需求';

CREATE TABLE IF NOT EXISTS `tao_crm_payment` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '收款ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `payment_no` varchar(50) NOT NULL DEFAULT '' COMMENT '收款单号 SK-YYYYMMDD-NNN',
  `project_id` int(11) NOT NULL DEFAULT '0' COMMENT '所属项目ID',
  `order_id` int(11) NOT NULL DEFAULT '0' COMMENT '关联订单ID',
  `contract_id` int(11) NOT NULL DEFAULT '0' COMMENT '关联合同ID（无订单的回款可用）',
  `customer_id` int(11) NOT NULL DEFAULT '0' COMMENT '客户ID',
  `amount` decimal(12,2) NOT NULL DEFAULT '0.00' COMMENT '收款金额',
  `method` varchar(20) NOT NULL DEFAULT '' COMMENT '收款方式',
  `paid_at` int(11) DEFAULT NULL COMMENT '到账时间',
  `remark` varchar(500) NOT NULL DEFAULT '' COMMENT '备注',
  `actor_user_id` int(11) NOT NULL DEFAULT '0' COMMENT '登记人',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0' COMMENT '软删除',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_store_no` (`store_id`,`payment_no`),
  KEY `idx_project` (`store_id`,`project_id`,`is_delete`),
  KEY `idx_order` (`store_id`,`order_id`,`is_delete`),
  KEY `idx_customer` (`store_id`,`customer_id`,`is_delete`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='CRM收款记录';

CREATE TABLE IF NOT EXISTS `tao_crm_calendar_greeting` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `event_type` varchar(20) NOT NULL DEFAULT '' COMMENT 'visit/birthday/established',
  `event_date` varchar(10) NOT NULL DEFAULT '' COMMENT '事件日期 YYYY-MM-DD',
  `target_id` varchar(50) NOT NULL DEFAULT '' COMMENT '关联ID（跟进ID/联系人ID_年份/客户ID_年份）',
  `target_name` varchar(200) DEFAULT '' COMMENT '客户名/联系人名',
  `context` varchar(500) DEFAULT '' COMMENT '生成上下文',
  `greeting` varchar(200) DEFAULT '' COMMENT 'AI祝福语',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_event` (`store_id`,`event_type`,`event_date`,`target_id`),
  KEY `idx_store_date` (`store_id`,`event_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='日历祝福语记录';

CREATE TABLE IF NOT EXISTS `tao_crm_api_key` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL COMMENT '租户ID',
  `store_user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '绑定的商家用户ID(0=未绑定，保持虚拟超管兼容)',
  `name` varchar(100) DEFAULT '' COMMENT '备注',
  `api_key` varchar(64) NOT NULL COMMENT '密钥',
  `scopes` varchar(100) DEFAULT 'read' COMMENT 'read / write',
  `status` tinyint(4) NOT NULL DEFAULT '1' COMMENT '1启用 0停用',
  `last_used_at` int(11) DEFAULT NULL,
  `create_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_key` (`api_key`),
  KEY `idx_store` (`store_id`),
  KEY `idx_store_user` (`store_id`,`store_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='CRM API 密钥';

CREATE TABLE IF NOT EXISTS `tao_crm_content_agent` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `agent_type` varchar(32) NOT NULL,
  `style_id` int(11) DEFAULT '0',
  `preset_style` varchar(32) DEFAULT '',
  `audience_id` int(11) DEFAULT '0',
  `allowed_vars` text,
  `instructions` text,
  `status` tinyint(4) DEFAULT '1',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store_type` (`store_id`,`agent_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tao_crm_content_keyword` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL,
  `keyword` varchar(100) NOT NULL,
  `type` tinyint(4) DEFAULT '1',
  `search_volume` int(11) DEFAULT '0',
  `difficulty` tinyint(4) DEFAULT '0',
  `group_tag` varchar(32) DEFAULT '',
  `status` tinyint(4) DEFAULT '1',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store_type` (`store_id`,`type`),
  KEY `idx_keyword` (`keyword`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tao_crm_content_style` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `role_desc` varchar(200) DEFAULT NULL,
  `system_prompt` text,
  `forbidden_words` varchar(500) DEFAULT '',
  `tone` varchar(32) DEFAULT '专业',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tao_crm_content_output` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL,
  `topic_id` int(11) NOT NULL,
  `format` varchar(16) NOT NULL,
  `title` varchar(300) NOT NULL,
  `content` longtext,
  `keywords_used` varchar(500) DEFAULT NULL,
  `solution_id` int(11) DEFAULT '0',
  `word_count` int(11) DEFAULT '0',
  `status` tinyint(4) DEFAULT '1',
  `publish_url` varchar(500) DEFAULT NULL,
  `publish_time` int(11) DEFAULT NULL,
  `views` int(11) DEFAULT '0',
  `inquiries` int(11) DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_topic` (`topic_id`),
  KEY `idx_store_status` (`store_id`,`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tao_crm_content_topic` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content_type` varchar(32) DEFAULT 'article',
  `source_type` varchar(32) DEFAULT NULL,
  `source_ref_id` int(11) DEFAULT '0',
  `keywords` varchar(500) DEFAULT NULL,
  `angle` varchar(100) DEFAULT NULL,
  `status` tinyint(4) DEFAULT '1',
  `priority` tinyint(4) DEFAULT '3',
  `reviewer_uid` int(11) DEFAULT '0',
  `creator_uid` int(11) DEFAULT '0',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store_status` (`store_id`,`status`),
  KEY `idx_date` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tao_crm_company_profile` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL,
  `company_intro` text,
  `core_strengths` text,
  `tech_capability` text,
  `service_commitment` text,
  `contact_info` text,
  `contact_qrcode` varchar(255) DEFAULT '' COMMENT '联系方式二维码',
  `case_stories` text,
  `brand_voice` varchar(32) DEFAULT '专业',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tao_crm_solution` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `target_industry` varchar(100) DEFAULT NULL,
  `customer_pain_points` text,
  `products` text,
  `advantages` text,
  `customer_cases` text,
  `cover_image` varchar(255) DEFAULT NULL,
  `sort_order` int(11) DEFAULT '0',
  `status` tinyint(4) DEFAULT '1',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tao_crm_approval` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '审批ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `target_type` varchar(50) NOT NULL DEFAULT '' COMMENT 'quotation/order/contract',
  `target_id` int(11) NOT NULL DEFAULT '0' COMMENT '对象ID',
  `submit_user_id` int(11) DEFAULT NULL COMMENT '提交人',
  `approve_user_id` int(11) DEFAULT NULL COMMENT '审批人',
  `approve_level` tinyint(1) DEFAULT '1' COMMENT '1=直属上级 2=总经理',
  `amount` decimal(12,2) DEFAULT '0.00' COMMENT '审批时金额',
  `status` tinyint(1) DEFAULT '1' COMMENT '1=待审批 2=已通过 3=已驳回',
  `comment` varchar(500) DEFAULT NULL COMMENT '审批意见',
  `approve_time` int(11) DEFAULT NULL,
  `create_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_target` (`target_type`,`target_id`),
  KEY `idx_approve_user` (`approve_user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='CRM审批记录';

CREATE TABLE IF NOT EXISTS `tao_app_definition` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `app_id` varchar(100) NOT NULL,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0',
  `name` varchar(200) DEFAULT '',
  `spec` longtext,
  `status` tinyint(4) DEFAULT '0',
  `create_time` int(10) unsigned DEFAULT '0',
  `update_time` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_app` (`app_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tao_app_page` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `app_id` varchar(100) NOT NULL,
  `page_key` varchar(100) NOT NULL,
  `page_name` varchar(100) DEFAULT '',
  `page_type` varchar(50) DEFAULT 'generated',
  `source_code` longtext,
  `create_time` int(10) unsigned DEFAULT '0',
  `update_time` int(10) unsigned DEFAULT NULL,
  `definition` text COMMENT 'JSON页面定义',
  PRIMARY KEY (`id`),
  KEY `idx_app` (`app_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tao_app_dict` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `app_id` varchar(100) NOT NULL,
  `dict_key` varchar(50) NOT NULL,
  `label` varchar(100) NOT NULL,
  `sort` int(11) NOT NULL DEFAULT '0',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_app_dict` (`app_id`,`dict_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='AI应用字典';

CREATE TABLE IF NOT EXISTS `tao_ai_chat_message` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID',
  `node_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '节点ID',
  `role` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user' COMMENT 'user/ai',
  `content` text COLLATE utf8mb4_unicode_ci COMMENT '消息内容',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_store_node` (`store_id`,`node_id`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='AI对话记录';

CREATE TABLE IF NOT EXISTS `tao_operation_log` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `store_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '租户ID',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '操作人 store_user_id',
  `user_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '操作人姓名',
  `action` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'login/logout/add/edit/delete/view',
  `module` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'crm' COMMENT 'crm/shop/admin',
  `target` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '操作对象 customer/order/...',
  `target_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '对象ID',
  `summary` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '摘要',
  `detail` text COLLATE utf8mb4_unicode_ci COMMENT 'JSON：变更数据',
  `ip` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'IP',
  `user_agent` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'UA',
  `create_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_user` (`store_id`,`user_id`,`create_time`),
  KEY `idx_target` (`store_id`,`target`,`target_id`),
  KEY `idx_action` (`store_id`,`action`,`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志';

SET FOREIGN_KEY_CHECKS=1;
