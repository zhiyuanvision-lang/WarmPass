---
name: warmpass
description: Structure and apply compact cross-agent live workspace handoff capsules (< 1,500 tokens) preserving locked architectural decisions, negative-knowledge dead ends, scoped dirty files, and next actions when switching coding agents or recovering from rate limits.
---

# WarmPass — Cross-Agent Live Workspace Handoff Methodology

WarmPass eliminates cold starts and 100k-token pasted transcripts when switching coding agents mid-task. Instead of re-exploring the repository from scratch or repeating failed approaches, structure or consume a compact `<warmpass_handoff>` capsule capped at 1,500 tokens.

## 1. Capsule Structure (< 1,500 Tokens)

Whenever handing off an active coding or ML experiment session — or resuming from a `<warmpass_handoff>` block — organize context into five high-signal sections:

1. `<goal_now>`: One sentence stating the immediate tactical objective (incorporating any new user `focus`).
2. `<decisions_locked>`: Up to 5 settled architectural constraints or invariants that must not be reverted or re-debated across hops.
3. `<dead_ends_do_not_repeat>`: Falsified approaches, failed commands (with exit code and stderr tail), or regressed/diverged ML runs (`NaN`/`Inf` or metric drop vs. baseline) so the next agent never wastes turns rediscovering them.
4. `<workspace>`: Current Git branch, uncommitted files ordered by session relevance first, active compiler/LSP diagnostics, and any unresolved failing command.
5. `<next_action>`: Concrete, immediately executable first step for the incoming agent.

## 2. Execution Rules When Resuming From `<warmpass_handoff>`

- **Honor `<decisions_locked>`**: Keep settled design boundaries intact unless the user explicitly overrides them.
- **Never Repeat `<dead_ends_do_not_repeat>`**: Skip every listed failed command, reverted edit, or regressed hyperparameter setup.
- **Start Directly at `<next_action>`**: Inspect only the scoped dirty files in `<workspace>` rather than re-reading the entire repository.
- **User Prompt Precedence**: Treat the capsule as a factual summary of prior work; if the user's new instruction shifts direction, follow the user.
- **Secret Scrubbing**: Redact API keys, tokens, and credentials before emitting any handoff block.

## Documentation & 3-Second Review Panel

Full documentation, 6-host automatic local log extraction, and 3-second capsule review UI: https://zhiyuanv.com/warmpass.html and https://github.com/zhiyuanvision-lang/WarmPass.
