# WarmPass — Cross-Agent Live Workspace Handoff

> **Switch coding agents without the cold start.**  
> Rescue interrupted coding or ML research sessions from local read-only logs across **Cursor**, **DeepSeek Harness (`dsh`)**, **VS Code**, **Claude Code**, and **Google Antigravity** — distilled 100% locally into a `< 1,500 Tokens` handoff capsule with 3-second review and dead-end protection.

## Install

### Claude Code / Cursor / Antigravity (CLI + MCP)

```bash
npx -y warmpass-mcp@latest install --claude
npx -y warmpass-mcp@latest install --cursor
npx -y warmpass-mcp@latest install --antigravity
```

Or run the MCP server directly:

```json
{
  "mcpServers": {
    "warmpass": {
      "command": "npx",
      "args": ["-y", "warmpass-mcp@latest", "mcp"]
    }
  }
}
```

### VS Code / Cursor / Windsurf / Trae

Install **WarmPass — Cross-Agent Live Handoff** (`inkmap.warmpass-vscode`) from the [VS Code Marketplace](https://marketplace.visualstudio.com/items?itemName=inkmap.warmpass-vscode) or [Open VSX](https://open-vsx.org/extension/inkmap/warmpass-vscode).

### DeepSeek Harness (`dsh`)

Add the Zhiyuan Vision official plugin index (`https://zhiyuanv.com/dsh-index.json`) or install `dsh-warmpass` from npm.

## Highlights

- **Pull-Based Rescue**: Reads local session logs read-only — even if the source agent hit a `429` rate limit or froze.
- **100% Local & Private**: Code, diffs, and transcripts never leave your machine. Secret values are scrubbed automatically before forming the capsule.
- **Dead-End Protection**: Captures failed commands, reverted approaches, and falsified ML tricks so the next agent never repeats them.
- **Dual Mode**: Software Engineering mode (diffs, blockers, next action) and ML Research mode (hypotheses, metric baselines, OOM / trick history).
- **7-Day Free Trial**: Full functionality for 7 days, then one-time Pro purchase (¥29.9 / $15, no subscription).

## Links

- Homepage: https://zhiyuanv.com/software.html
- Issues & Support: https://github.com/zhiyuanvision-lang/WarmPass/issues
- Privacy Policy: https://zhiyuanv.com/software.html#privacy
