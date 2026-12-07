### Step 1: List All Parallel Chats in One Sentence

When you have multiple parallel AI chats open on the same repository, ask your new agent:

```text
Use WarmPass to list recent parallel sessions in this repository
```

The agent scans your local read-only transcripts across all 6 hosts and replies with **scannable numbered cards** (no 36-char UUIDs required):

> **1. [antigravity]** (`2m ago` · `#899cb2c9`) — Implement WarmPass 6-host handoff & gates  
> 　_Touched: `products/warmpass/src/engine.ts`, `products/warmpass/src/mcp.ts`_
>
> **2. [cursor]** (`1m ago` · `#9827e4d4`) — Check BothPage release parity scripts  
> 　_Touched: `products/bothpage/scripts/parity-checks.mjs`_
>
> 💡 _Reply `"Continue session #1: <your next goal>"` to pull that exact session's capsule._
