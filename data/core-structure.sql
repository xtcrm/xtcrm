SET sql_mode='';
-- Weshop platform core structure required by CRM
-- Generated 2026-12-01; no business data
SET FOREIGN_KEY_CHECKS=0;

-- ===== tao_store =====
CREATE TABLE IF NOT EXISTS `tao_store` (
  `store_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '商城ID',
  `store_name` varchar(50) NOT NULL DEFAULT '' COMMENT '商城名称',
  `describe` varchar(500) NOT NULL DEFAULT '' COMMENT '商城简介',
  `logo_image_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '商城logo文件ID',
  `sort` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '排序(数字越小越靠前)',
  `wework_corpid` varchar(100) DEFAULT NULL COMMENT '企业微信企业ID',
  `wework_secret` varchar(200) DEFAULT NULL COMMENT '企业微信应用Secret',
  `wework_agentid` varchar(50) DEFAULT NULL COMMENT '企业微信应用AgentId',
  `wework_site` varchar(255) DEFAULT NULL,
  `wework_enabled` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否启用企业微信登录',
  `is_recycle` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否回收',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10004 DEFAULT CHARSET=utf8 COMMENT='商家(商户)记录表';

-- ===== tao_store_user =====
CREATE TABLE IF NOT EXISTS `tao_store_user` (
  `store_user_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_name` varchar(255) NOT NULL DEFAULT '' COMMENT '用户名',
  `wxwork_userid` varchar(64) DEFAULT NULL COMMENT '企业微信用户ID',
  `wxwork_openid` varchar(128) DEFAULT NULL COMMENT '企业微信OpenID',
  `wxwork_avatar` varchar(255) DEFAULT NULL COMMENT '企业微信头像',
  `wxwork_department` varchar(255) DEFAULT NULL COMMENT '企业微信部门',
  `login_type` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '登录方式:1=账号密码,2=企业微信',
  `password` varchar(255) NOT NULL DEFAULT '' COMMENT '登录密码',
  `real_name` varchar(255) NOT NULL DEFAULT '' COMMENT '姓名',
  `mobile` varchar(20) DEFAULT NULL COMMENT '手机号',
  `gender` tinyint(1) DEFAULT '0' COMMENT '性别 0=未知 1=男 2=女',
  `birthday` date DEFAULT NULL COMMENT '生日',
  `avatar_url` varchar(255) DEFAULT NULL COMMENT '头像',
  `is_super` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '是否为超级管理员',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `sort` int(11) unsigned NOT NULL DEFAULT '100' COMMENT '排序(数字越小越靠前)',
  `store_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '商城ID',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  `supplier_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '关联供应商ID(0=非供应商)',
  `department_id` int(11) DEFAULT NULL COMMENT '所属部门ID',
  `is_supplier` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否为供应商用户(0否 1是)',
  PRIMARY KEY (`store_user_id`),
  KEY `user_name` (`user_name`),
  KEY `store_id` (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10074 DEFAULT CHARSET=utf8 COMMENT='商家用户记录表';

-- ===== tao_store_role =====
CREATE TABLE IF NOT EXISTS `tao_store_role` (
  `role_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(50) NOT NULL DEFAULT '' COMMENT '角色名称',
  `parent_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '父级角色ID',
  `sort` int(11) unsigned NOT NULL DEFAULT '100' COMMENT '排序(数字越小越靠前)',
  `store_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '商城ID',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10009 DEFAULT CHARSET=utf8 COMMENT='商家用户角色表';

-- ===== tao_store_role_menu =====
CREATE TABLE IF NOT EXISTS `tao_store_role_menu` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `role_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '用户角色ID',
  `menu_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '菜单ID',
  `store_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '商城ID',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `role_id` (`role_id`),
  KEY `store_id` (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12689 DEFAULT CHARSET=utf8 COMMENT='商家后台用户角色与菜单权限关系表';

-- ===== tao_store_menu =====
CREATE TABLE IF NOT EXISTS `tao_store_menu` (
  `menu_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `module` tinyint(3) NOT NULL DEFAULT '10' COMMENT '模块类型(10菜单 20操作)',
  `fun_type` varchar(20) DEFAULT 'shop' COMMENT '归属: shop/crm/ai/fiscal',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '菜单名称',
  `path` varchar(255) NOT NULL DEFAULT '' COMMENT '菜单路径(唯一)',
  `action_mark` varchar(255) NOT NULL DEFAULT '' COMMENT '操作标识',
  `parent_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '上级菜单ID',
  `sort` int(11) unsigned NOT NULL DEFAULT '100' COMMENT '排序(数字越小越靠前)',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21327 DEFAULT CHARSET=utf8 COMMENT='商家后台菜单记录表';

-- ===== tao_store_department =====
CREATE TABLE IF NOT EXISTS `tao_store_department` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '部门ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `parent_id` int(11) NOT NULL DEFAULT '0' COMMENT '父部门ID，0表示顶级部门',
  `department_name` varchar(50) NOT NULL DEFAULT '' COMMENT '部门名称',
  `department_code` varchar(20) DEFAULT NULL COMMENT '部门编码（可选）',
  `post_code` varchar(30) NOT NULL DEFAULT '' COMMENT '岗位码，空则继承父级',
  `sort` int(11) NOT NULL DEFAULT '100' COMMENT '排序(数字越小越靠前)',
  `manager_id` int(11) DEFAULT NULL COMMENT '部门主管ID，关联tao_store_user表',
  `description` varchar(255) DEFAULT NULL COMMENT '部门描述',
  `status` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '状态：1=启用，0=禁用',
  `is_delete` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `wxwork_id` int(11) DEFAULT NULL COMMENT '企业微信部门ID',
  `wxwork_name` varchar(50) DEFAULT NULL COMMENT '企业微信部门名称（用于同步校验）',
  `wxwork_parentid` int(11) DEFAULT NULL COMMENT '企业微信父部门ID（用于同步校验）',
  `wxwork_order` int(11) DEFAULT NULL COMMENT '企业微信部门排序（用于同步校验）',
  `sync_direction` tinyint(1) DEFAULT '0' COMMENT '同步方向：0=未设置，1=系统到企业微信，2=企业微信到系统，3=双向同步',
  `sync_status` tinyint(1) DEFAULT '0' COMMENT '同步状态：0=未同步，1=已同步，2=同步失败，3=同步中',
  `sync_error` varchar(500) DEFAULT NULL COMMENT '最后一次同步错误信息',
  `sync_time` int(11) DEFAULT NULL COMMENT '最后同步时间',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `update_time` int(11) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_store_parent` (`store_id`,`parent_id`),
  KEY `idx_wxwork_id` (`wxwork_id`),
  KEY `idx_sync_status` (`sync_status`),
  KEY `idx_post` (`store_id`,`post_code`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COMMENT='部门表';

-- ===== tao_store_user_department =====
CREATE TABLE IF NOT EXISTS `tao_store_user_department` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '关联ID',
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '租户ID',
  `user_id` int(11) NOT NULL DEFAULT '0' COMMENT '用户ID，关联tao_store_user表',
  `department_id` int(11) NOT NULL DEFAULT '0' COMMENT '部门ID，关联tao_store_department表',
  `is_manager` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '是否为部门主管：1=是，0=否',
  `wxwork_department_id` int(11) DEFAULT NULL COMMENT '企业微信部门ID',
  `wxwork_userid` varchar(64) DEFAULT NULL COMMENT '企业微信用户ID',
  `sync_status` tinyint(1) DEFAULT '0' COMMENT '同步状态：0=未同步，1=已同步，2=同步失败',
  `sync_error` varchar(500) DEFAULT NULL COMMENT '最后一次同步错误信息',
  `sync_time` int(11) DEFAULT NULL COMMENT '最后同步时间',
  `create_time` int(11) DEFAULT NULL COMMENT '创建时间',
  `update_time` int(11) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_store_user` (`store_id`,`user_id`),
  KEY `idx_store_id` (`store_id`),
  KEY `idx_department_id` (`department_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_wxwork_userid` (`wxwork_userid`),
  KEY `idx_sync_status` (`sync_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='员工部门关联表';

-- ===== tao_store_user_role =====
CREATE TABLE IF NOT EXISTS `tao_store_user_role` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `store_user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '超管用户ID',
  `role_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '角色ID',
  `store_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '商城ID',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `store_user_id` (`store_user_id`) USING BTREE,
  KEY `role_id` (`role_id`),
  KEY `store_id` (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8 COMMENT='商家用户角色记录表';


-- ============================================================
-- 2026-12-02 补齐：CRM 运行所需的平台表
-- ============================================================

CREATE TABLE IF NOT EXISTS `tao_config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `store_id` int(11) NOT NULL DEFAULT '0' COMMENT '0=系统默认(全局), >0=租户自定义',
  `config_type` varchar(50) NOT NULL DEFAULT '' COMMENT '字典类型: industry/bank/service_type/invoice_type/doc_category/opportunity_type/payment_cycle',
  `config_name` varchar(100) NOT NULL DEFAULT '' COMMENT '显示名称',
  `config_value` varchar(500) DEFAULT NULL COMMENT '附加值(JSON)',
  `sort_order` int(11) DEFAULT '100' COMMENT '排序',
  `is_system` tinyint(1) DEFAULT '1' COMMENT '0=租户自定义 1=系统预置(不可删)',
  `status` tinyint(1) DEFAULT '1' COMMENT '1=启用 0=禁用',
  `create_time` int(11) DEFAULT NULL,
  `update_time` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_type_name` (`store_id`,`config_type`,`config_name`),
  KEY `idx_config_type` (`config_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='全局字典配置表';

CREATE TABLE IF NOT EXISTS `tao_skill_migration` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `skill_name` varchar(64) NOT NULL COMMENT '技能包名',
  `version` varchar(20) NOT NULL COMMENT '迁移版本号',
  `filename` varchar(128) NOT NULL COMMENT '迁移文件名',
  `executed_at` int(11) NOT NULL COMMENT '执行时间',
  `store_id` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_skill_version` (`skill_name`,`version`),
  KEY `idx_skill_name` (`skill_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='技能包迁移记录';

CREATE TABLE IF NOT EXISTS `tao_store_setting` (
  `key` varchar(30) NOT NULL COMMENT '设置项标示',
  `describe` varchar(255) NOT NULL DEFAULT '' COMMENT '设置项描述',
  `values` mediumtext NOT NULL COMMENT '设置内容（json格式）',
  `store_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '商城ID',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  UNIQUE KEY `unique_key` (`key`,`store_id`),
  KEY `store_id` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='商家设置记录表';

CREATE TABLE IF NOT EXISTS `tao_upload_file` (
  `file_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '文件ID',
  `group_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '文件分组ID',
  `channel` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '上传来源(10商户后台 20用户端)',
  `storage` varchar(10) NOT NULL DEFAULT '' COMMENT '存储方式',
  `domain` varchar(255) NOT NULL DEFAULT '' COMMENT '存储域名',
  `file_type` tinyint(3) unsigned NOT NULL DEFAULT '10' COMMENT '文件类型(10图片 20附件 30视频)',
  `file_name` varchar(255) NOT NULL DEFAULT '' COMMENT '文件名称(仅显示)',
  `file_path` varchar(255) NOT NULL DEFAULT '' COMMENT '文件路径',
  `file_size` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '文件大小(字节)',
  `file_ext` varchar(20) NOT NULL DEFAULT '' COMMENT '文件扩展名',
  `cover` varchar(255) NOT NULL DEFAULT '' COMMENT '文件封面',
  `uploader_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '上传者用户ID',
  `is_recycle` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否在回收站',
  `is_delete` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '是否删除',
  `store_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '商城ID',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  PRIMARY KEY (`file_id`),
  KEY `group_id` (`group_id`),
  KEY `is_recycle` (`is_recycle`),
  KEY `store_id` (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='文件库记录表';

SET FOREIGN_KEY_CHECKS=1;
