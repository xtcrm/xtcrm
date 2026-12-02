# CRM 数据包

面向 `mpp/crm` 的可重复部署数据包。目标：在干净数据库上导入后，`/platform` 可登录、CRM 菜单完整、演示数据可直接看到。

## 内容

| 文件 | 说明 |
|------|------|
| `core-structure.sql` | 平台核心表结构（12 张：租户、用户、角色、菜单、部门、字典、设置、文件库、迁移记录），无业务数据 |
| `crm-structure.sql` | CRM 模块完整表结构（64 张：57 张 `tao_crm_*` + `app_entity`/`openclaw_node` + `app_definition`/`app_page`/`app_dict`/`ai_chat_message`/`operation_log`），无业务数据 |
| `crm-seed.sql` | CRM 系统数据：219 条核心菜单、3 个系统 AI 角色、45 条模块迁移状态 |
| `core-crm-demo.sql` | 演示租户、管理员、角色、部门、用户部门、CRM 菜单权限绑定 |
| `crm-demo.sql` | 演示租户字典 + 客户、联系人、线索、跟进、产品、报价 |
| `verify-crm.sql` | 缺失表清单 + 各数据集计数校验 |

## 前置条件

- MySQL 5.7+，表前缀按项目实际配置替换（下面命令假定 `tao_`）。
- 目标库为**全新库或空 CRM 表**。如果库里已有旧版本 CRM 表，请改走 `mpp/crm/migrations/` 增量迁移，不要执行本包（`CREATE TABLE IF NOT EXISTS` 不会补列）。
- 本包不初始化 Redis、缓存目录、附件存储或前端构建产物。

同目录若存在 `xtcrm_data.sql`，那是历史整库 dump，仅作快速体验；表结构可能较旧，新部署请使用本包。

## 导入顺序

```bash
mysql -h 127.0.0.1 -P 3306 -u <账号> -p <数据库> < data/core-structure.sql
mysql -h 127.0.0.1 -P 3306 -u <账号> -p <数据库> < data/crm-structure.sql
mysql -h 127.0.0.1 -P 3306 -u <账号> -p <数据库> < data/crm-seed.sql
mysql -h 127.0.0.1 -P 3306 -u <账号> -p <数据库> < data/core-crm-demo.sql
mysql -h 127.0.0.1 -P 3306 -u <账号> -p <数据库> < data/crm-demo.sql
mysql -h 127.0.0.1 -P 3306 -u <账号> -p <数据库> < data/verify-crm.sql
```

`crm-seed.sql` 会把 `mpp/crm/migrations/` 的 45 个唯一版本标记为已执行，避免 ModuleLoader 首次启动时重跑非幂等迁移。**只有导入本包的最终结构时才应执行它**；升级场景不要执行。

## 演示租户替换

默认演示值：

- `store_id = 10001`
- `role_id = 910001`、`department_id = 910001`、`store_user_id = 910001`

部署到其他租户/其他 ID 前，先在 `core-crm-demo.sql`、`crm-demo.sql`、`verify-crm.sql` 中全量替换：

```text
10001  -> 目标租户ID
910001 -> 目标角色/部门/用户ID
```

表前缀不是 `tao_` 时，请先统一替换所有 SQL 文件中的 `tao_`。

## 安全说明

- 不包含真实客户、税号、手机号或附件。
- 不覆盖已有客户、账号、密码或菜单。
- 不执行 `DROP`、`TRUNCATE` 或无条件 `DELETE`。
- 演示脚本可重复执行；菜单绑定使用 `LEFT JOIN ... IS NULL` 去重。
- 数据库导入前建议备份；生产环境先在测试库验收。

## 验收

`verify-crm.sql` 应满足：

- `missing_core_table` / `missing_crm_table` 无输出。
- `demo_tenant`、`demo_admin`、`demo_department`、`demo_role` 均为 1。
- `crm_menus` >= 219，`crm_role_menu` >= 219。
- `crm_ai_roles` = 3，`demo_dictionary` = 37，`crm_migration_state` = 45。
- `demo_customer`、`demo_contact`、`demo_contact_relation`、`demo_lead`、`demo_followup`、`demo_product`、`demo_quotation`、`demo_quotation_item` 均为 1。

演示管理员：`crm_admin` / `CrmDemo!2026`。登录后立即修改密码。

演示客户归属演示管理员（`owner_user_id = 910001`），因此会出现在「客户列表」，而不是只在公海池。
