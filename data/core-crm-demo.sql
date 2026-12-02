-- Weshop core + CRM demo seed for store_id 10001
-- Safe to re-run. Temporary admin: crm_admin / CrmDemo!2026
-- Change the password immediately after first login.
-- Demo IDs: store=10001, role=910001, department=910001, user=910001

SET @now = UNIX_TIMESTAMP();

INSERT INTO tao_store
  (store_id, store_name, `describe`, is_recycle, is_delete, create_time, update_time)
SELECT 10001, '演示CRM租户', 'CRM部署演示租户', 0, 0, @now, @now
WHERE NOT EXISTS (SELECT 1 FROM tao_store WHERE store_id = 10001);

INSERT INTO tao_store_role
  (role_id, role_name, parent_id, sort, store_id, create_time, update_time)
SELECT 910001, 'CRM超级管理员', 0, 100, 10001, @now, @now
WHERE NOT EXISTS (
  SELECT 1 FROM tao_store_role WHERE role_id = 910001 AND store_id = 10001
);

INSERT INTO tao_store_department
  (id, store_id, parent_id, department_name, department_code, sort, status, is_delete, create_time, update_time)
SELECT 910001, 10001, 0, '演示管理部', 'DEMO-MGMT', 100, 1, 0, @now, @now
WHERE NOT EXISTS (
  SELECT 1 FROM tao_store_department WHERE id = 910001 AND store_id = 10001
);

INSERT INTO tao_store_user
  (store_user_id, user_name, password, real_name, mobile, is_super,
   is_delete, sort, store_id, department_id, is_supplier, create_time, update_time)
SELECT 910001, 'crm_admin', '$2y$10$AdpdQQEkPazchTJzkPWQce/h8hMb1x4Pt5mGEwOEM6pGApQ9fAKqa',
       '演示管理员', '13800001000', 1, 0, 100, 10001, 910001, 0, @now, @now
WHERE NOT EXISTS (
  SELECT 1 FROM tao_store_user WHERE store_id = 10001 AND user_name = 'crm_admin'
);

SET @demo_user_id = (
  SELECT store_user_id FROM tao_store_user
  WHERE store_id = 10001 AND user_name = 'crm_admin' LIMIT 1
);

INSERT INTO tao_store_user_department
  (store_id, user_id, department_id, is_manager, create_time, update_time)
SELECT 10001, @demo_user_id, 910001, 1, @now, @now
WHERE @demo_user_id IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM tao_store_user_department
    WHERE store_id = 10001 AND user_id = @demo_user_id
  );

INSERT INTO tao_store_user_role
  (store_user_id, role_id, store_id, create_time)
SELECT @demo_user_id, 910001, 10001, @now
WHERE @demo_user_id IS NOT NULL
  AND NOT EXISTS (
    SELECT 1 FROM tao_store_user_role
    WHERE store_id = 10001 AND store_user_id = @demo_user_id AND role_id = 910001
  );

-- 把全部 CRM 菜单绑定到演示角色（LEFT JOIN 保证可重复执行，不产生重复行）
INSERT INTO tao_store_role_menu
  (role_id, menu_id, store_id, create_time)
SELECT 910001, m.menu_id, 10001, @now
FROM tao_store_menu m
LEFT JOIN tao_store_role_menu rm
  ON rm.role_id = 910001 AND rm.menu_id = m.menu_id AND rm.store_id = 10001
WHERE m.fun_type = 'crm'
  AND rm.id IS NULL;
