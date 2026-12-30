-- 02-verify-readonly-grants.sql
-- Run connected as mcp_ro to confirm least-privilege enforcement.

-- 1. Inspect granted system and role privileges (expect CREATE SESSION only).
SELECT privilege FROM session_privs ORDER BY privilege;
SELECT granted_role FROM user_role_privs ORDER BY granted_role;

-- 2. Inspect explicit object grants (expect SELECT only on approved objects).
SELECT owner, table_name, privilege
FROM all_tab_privs_recd
WHERE grantee = 'MCP_RO'
ORDER BY owner, table_name, privilege;

-- 3. Expected PASS: read query against an approved table.
SELECT table_name
FROM all_tables
WHERE owner = 'APP_SCHEMA'
ORDER BY table_name;

-- 4. Expected FAIL (ORA-01031: insufficient privileges):
-- INSERT INTO app_schema.orders (order_id) VALUES (-1);
-- DROP TABLE app_schema.orders;
