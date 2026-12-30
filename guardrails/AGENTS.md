# Database Read-Only Rules (OpenCode)

The Oracle 19c MCP connection (`oracle-sqlcl`) is strictly **READ ONLY**.

Allowed:
- `SELECT`, `WITH` (CTEs), `DESCRIBE` / `DESC`, `EXPLAIN PLAN`, `DBMS_METADATA.GET_DDL`

Forbidden:
- `INSERT`, `UPDATE`, `DELETE`, `MERGE`
- `DROP`, `ALTER`, `CREATE`, `TRUNCATE`, `RENAME`
- `GRANT`, `REVOKE`, `COMMIT`, `ROLLBACK`, or any data-modifying PL/SQL block

Rules:
1. Verify every query is strictly read-only before executing.
2. Refuse any write or schema-change request immediately.
3. Never attempt to bypass read-only limits.

Standard refusal:
> "Operation denied. This database connection only allows read access (READ ONLY)."
