# WarmPass — Cross-Agent Live Workspace Handoff

> **Switch coding agents without the cold start.**  
> Rescue interrupted coding or ML research sessions from local read-only logs across **Cursor**, **Claude Code**, **Codex**, **DeepSeek Harness (`dsh`)**, **VS Code**, and **Google Antigravity** — distilled 100% locally with anchored iterative compaction into a `< 1,500 Tokens` handoff capsule with 3-second review and dead-end protection.

## Install

### Claude Code / Codex / Cursor / Antigravity (CLI + MCP)

```bash
npx -y warmpass-mcp@latest install --hosts claude-code
npx -y warmpass-mcp@latest install --hosts codex
npx -y warmpass-mcp@latest install --hosts cursor
npx -y warmpass-mcp@latest install --hosts antigravity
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

## Quick Tutorial: Pick & Resume Across Parallel Chats in 2 Steps

Running multiple AI conversations in the same repository (e.g., building Feature A in one window while debugging Module B in another)? Use the **2-step Pick-and-Resume** flow in your new agent chat so sessions never mix up:

**Step 1 — Ask to list parallel sessions:**

```text
Use WarmPass to list recent parallel sessions in this repository
```

Your agent replies with scannable numbered cards (no 36-char UUIDs needed):

> **1. [antigravity]** (`2m ago` · `#899cb2c9`) — Implement WarmPass 6-host handoff & gates · _`products/warmpass/src/engine.ts`_  
> **2. [cursor]** (`1m ago` · `#9827e4d4`) — Check BothPage release parity scripts · _`products/bothpage/scripts/parity-checks.mjs`_  
> _Reply `"Continue session #1: <your next goal>"` to pull that exact session's capsule._

**Step 2 — Pick by number or `#shortId` and continue:**

```text
Continue session #1 (#899cb2c9): audit edge-case bugs and make it release-ready
```

WarmPass pulls that exact `sessionId` with your new `focus`, distilling locked decisions, dead ends, and scoped dirty files into `< 1,500 Tokens` locally in ~120ms. (You can also switch parallel sessions visually from the **Session source** dropdown in the 3-second review panel.)

## Highlights

- **Pull-Based 6-Host Rescue**: Reads local session logs read-only across Cursor, Claude Code, Codex, `dsh`, VS Code, and Antigravity — even after a `429` rate limit or freeze.
- **Anchored Multi-Hop Compaction**: Preserves locked architectural constraints, prior dead ends, and ML baselines across consecutive agent switches (`Claude Code → Cursor → dsh`).
- **Goal-Directed Focus & Editable Drafts**: Pass an optional `--focus` objective and fine-tune `<next_action>` in the 3-second review panel with live token-savings telemetry.
- **ML Negative-Metric Guard**: Automatically flags metric regressions and `NaN`/`Inf` divergence alongside failed commands so the next agent never repeats dead ends.
- **100% Local & Private**: Code, diffs, and transcripts never leave your machine. Secret values are scrubbed automatically before forming the capsule.
- **7-Day Free Trial**: Full functionality for 7 days, then one-time Pro purchase (¥39.9 / $19.9, no subscription).

## Links

- Homepage: https://zhiyuanv.com/software.html
- Issues & Support: https://github.com/zhiyuanvision-lang/WarmPass/issues
- Privacy Policy: https://zhiyuanv.com/software.html#privacy
