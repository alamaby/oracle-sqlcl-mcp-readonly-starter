-- 01-create-readonly-user.sql
-- Business/security rationale:
-- MCP is only a communication protocol, not an authorization boundary.
-- Using a dedicated least-privilege Oracle 19c account guarantees the database
-- engine rejects accidental DML/DDL even if AI agent prompt guardrails fail.

-- Run as a privileged DBA user (never connect MCP itself as SYS/SYSTEM/owner).
CREATE USER mcp_ro IDENTIFIED BY "<REPLACE_WITH_STRONG_PASSWORD>";

-- Allow connecting to the database only.
GRANT CREATE SESSION TO mcp_ro;

-- Recommended default: grant SELECT explicitly per table or view
-- so sensitive tables (credentials, PII, billing secrets) remain invisible.
GRANT SELECT ON app_schema.orders TO mcp_ro;
GRANT SELECT ON app_schema.order_items TO mcp_ro;
GRANT SELECT ON app_schema.v_order_summary TO mcp_ro;

-- Optional for isolated disposable sandboxes only (avoid in shared/prod DBs):
-- GRANT SELECT ANY TABLE TO mcp_ro;
