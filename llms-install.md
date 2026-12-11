# AI Chat History & Session Handoff · WarmPass — One-Click MCP Installation Guide (`llms-install.md`)

WarmPass (`warmpass-mcp`) is a 100% local Node.js (>= 22) MCP server and cross-agent live workspace handoff engine. When you switch coding agents mid-task across Cursor, Claude Code, Codex, DeepSeek Harness (`dsh`), VS Code, or Google Antigravity, WarmPass reads the previous agent's local session log (read-only) and distills a high-signal handoff capsule capped at 1,500 tokens — current goal, locked decisions, ruled-out dead ends, scoped dirty files, and next step — with automatic secret scrubbing and zero server-side LLM calls. **No API key, cloud account, cloning, or local build is required.**

## MCP Configuration (`cline_mcp_settings.json` / `mcp.json`)

Add the following entry under `"mcpServers"`:

```json
{
  "mcpServers": {
    "warmpass": {
      "command": "npx",
      "args": ["-y", "warmpass-mcp@latest", "mcp"],
      "disabled": false,
      "autoApprove": [
        "warmpass_peek",
        "warmpass_pull"
      ]
    }
  }
}
```

## Verification

1. Ensure Node.js 22+ (`node -v`) and `npx` are available on the user's `PATH`.
2. Once connected over `stdio`, WarmPass exposes `warmpass_peek` (list recent parallel sessions across hosts with `#shortId` and touched paths) and `warmpass_pull` (distill a `<warmpass_handoff>` capsule under 1,500 tokens with cross-hop anchor inheritance and negative-metric dead-end guards).
