# Oracle 19c SQLcl MCP Read-Only Starter Kit

A practical starter kit for connecting **Claude Code** and **OpenCode** to an **Oracle 19c** database through the official **Oracle SQLcl MCP server (`sql -mcp`)** — locked down to strict **read-only** access.

> **Core security rule:** MCP is a communication protocol, not an authorization boundary. Real enforcement comes from the dedicated least-privilege Oracle user (`mcp_ro`) behind your saved SQLcl connection.

## Guides & Full Walkthrough

- **English Guide:** [Connect Claude Code & OpenCode to Oracle 19c via SQLcl MCP](https://alamaby.gitlab.io/database/developer-tools/tutorial/connect-claude-code-and-opencode-to-oracle-19c-using-sqlcl-mcp-read-only/)
- **Panduan Bahasa Indonesia:** [Integrasi Claude Code & OpenCode ke Oracle 19c via SQLcl MCP](https://alamaby.gitlab.io/database/developer-tools/tutorial/bahasa/stop-copas-manual-ke-dbeaver-integrasi-claude-code-dan-opencode-dengan-oracle-19c-pakai-mcp/)
- **More Troubleshooting & DevTools Guides:** [alamaby.gitlab.io/guides/troubleshooting-and-devtools/](https://alamaby.gitlab.io/guides/troubleshooting-and-devtools/)
- **Consulting & Architecture Reviews:** [alamaby.gitlab.io/services/](https://alamaby.gitlab.io/services/)

## Three-Layer Security Model

1. **Layer 1 — Soft Guardrail (`guardrails/CLAUDE.md`, `guardrails/AGENTS.md`):** Tells the AI agent which read-only statements are permitted and how to refuse DML/DDL requests.
2. **Layer 2 — Protocol Layer (`sql -mcp`):** Runs locally over stdio using a named SQLcl connection (`mcp_ro`).
3. **Layer 3 — Hard Enforcement (`sql/01-create-readonly-user.sql`):** Dedicated Oracle 19c user with `CREATE SESSION` and explicit per-table/view `GRANT SELECT`. Writes and DDL fail with `ORA-01031: insufficient privileges`.

## Repository Contents

| Path | Purpose |
| :--- | :--- |
| `sql/01-create-readonly-user.sql` | Create the least-privilege `mcp_ro` user with explicit `SELECT` grants |
| `sql/02-verify-readonly-grants.sql` | Verify active grants and confirm DML/DDL fails with `ORA-01031` |
| `configs/opencode.json` | OpenCode MCP configuration template |
| `configs/mcp.json` | Project-level `.mcp.json` template for Claude Code CLI |
| `configs/claude_desktop_config.json` | Claude Desktop MCP configuration template |
| `guardrails/CLAUDE.md` | Read-only prompt guardrail template for Claude Code |
| `guardrails/AGENTS.md` | Read-only prompt guardrail template for OpenCode |

## Quickstart (4 Steps)

1. **Create the read-only Oracle 19c user:** Edit the schema/table names and password placeholder in `sql/01-create-readonly-user.sql`, then run it as a DBA.
2. **Save a named connection in SQLcl (local machine only — never commit credentials):**
   ```sql
   conn -save mcp_ro -savepwd mcp_ro/<STRONG_PASSWORD>@localhost:1521/ORCLCDB
   conn mcp_ro
   ```
3. **Register the MCP server in your client:**
   - **Claude Code CLI:** `claude mcp add oracle-sqlcl -- sql -mcp` (or copy `configs/mcp.json` to `.mcp.json`).
   - **Claude Desktop:** Copy `configs/claude_desktop_config.json` into your app config directory and restart Claude Desktop.
   - **OpenCode:** Copy `configs/opencode.json` to `~/.config/opencode/opencode.json` or your project root.
   - *OS executable examples:* Windows `C:\\Apps\\sqlcl\\bin\\sql.exe` · macOS `/opt/homebrew/bin/sql` · Linux `/usr/local/bin/sql`.
4. **Copy the guardrails and verify:** Place `guardrails/CLAUDE.md` or `guardrails/AGENTS.md` in your project root, then run `sql/02-verify-readonly-grants.sql` to verify `SELECT` succeeds and `INSERT`/`DROP TABLE` returns `ORA-01031`.

## License

MIT © 2026 [Alam Aby Bashit](https://alamaby.gitlab.io/about/)
