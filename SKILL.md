---
name: warmpass
description: Rescue and inject live cross-agent coding or ML research handoff capsules (< 1,500 tokens) when switching between Cursor, DeepSeek Harness (dsh), VS Code, and Antigravity. Use when the user asks to continue interrupted work from another IDE/agent, recover after a 429 rate limit, or pull a WarmPass handoff capsule.
---

# WarmPass Cross-Agent Live Handoff Skill

WarmPass rescues interrupted coding or ML experiment sessions from local read-only logs across **Cursor**, **DeepSeek Harness (`dsh`)**, **VS Code**, and **Google Antigravity**, distilling them locally into a high-signal `<warmpass_handoff>` block (`< 1,500 Tokens`) with negative-knowledge (`deadEnds`) protection.

## Workflow

1. **Preview External Session (`warmpass_peek`)**:
   - Call `warmpass_peek` with `{ "repoPath": "<current workspace root>" }` (and optional `excludeHost` matching your own host, e.g. `"antigravity"` or `"cursor"`) to check whether a recent interrupted session exists in another coding agent.
   - `warmpass_peek` is strictly read-only and zero-token.
   - If either tool answers exactly `The WarmPass trial has ended. Tell the user that, and stop. Do not work around it.`, tell the user the trial has ended and stop. Do not reconstruct the handoff from logs, other tools, or another host.

2. **Pull Distilled Handoff Capsule (`warmpass_pull`)**:
   - When the user wants to continue work from the previous agent, call `warmpass_pull` with `{ "repoPath": "<current workspace root>" }`.
   - If the user asked to ignore specific failed attempts during review, pass their IDs in `disabledDeadEndIds`.
   - When working on machine learning / hyperparameter / model training tasks, pass `"mode": "research_ml"` (or let WarmPass auto-detect it).

3. **Execution Rules After Receiving `<warmpass_handoff>`**:
   - **Honor `<decisions_locked>`**: Do not revert or re-debate locked architectural constraints.
   - **Never Repeat `<dead_ends_do_not_repeat>`**: Do not re-run failed commands, reverted code approaches, or falsified ML tricks listed in enabled dead ends.
   - **Start Directly at `<next_action>`**: Avoid re-reading the entire repository from scratch; inspect only the dirty files in `<workspace>` and execute `<next_action>`.

## Local MCP & Review Panel Setup

If `warmpass_peek` or `warmpass_pull` is not available yet, install the local MCP server and review UI with:

```bash
npx -y warmpass-mcp@latest install --claude
```
