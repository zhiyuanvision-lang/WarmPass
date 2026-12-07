# WarmPass — Cross-Agent Live Handoff

Switch coding agents without the cold start. WarmPass rescues interrupted coding or ML research sessions from local read-only logs across **Cursor**, **Claude Code**, **Codex**, **DeepSeek Harness (`dsh`)**, **VS Code**, and **Google Antigravity**, distilling them 100% locally into a `< 1,500 Tokens` handoff capsule with 3-second review and dead-end protection.

## Quick Tutorial: 2-Step Pick & Resume Across Parallel Chats

Working with multiple parallel AI conversations in the same repository? Pick the exact session you want in two natural-language steps:

1. **List parallel chats**: Ask `"Use WarmPass to list recent parallel sessions in this repository"` (`用 WarmPass 列出当前仓库最近的并行会话`). The agent shows numbered cards with host, active time, summary title, touched directories, and `#shortId`.
2. **Pick one & continue**: Reply `"Continue session #1 (#shortId): <your next goal>"` (`接第 1 条继续做：<下一步任务>`). WarmPass pulls that exact `sessionId` without mixing up parallel threads.

You can also switch parallel sessions visually from the **Session source** dropdown inside the 3-second review panel, where copyable 2-step prompts are live-filled with your real `#shortId`.

## Commands

- **WarmPass: Open the Handoff Review** (`warmpass.openReview`) — Open the local 3-second review console to switch parallel sessions, untick dead ends, edit `<next_action>`, and copy handoff capsules.
- **WarmPass: Pull Another Agent's Session into This Chat** (`warmpass.pullAndInject`) — Pull the best-matching handoff capsule from another agent on the same repository.

## Privacy & Pricing

- 100% local log parsing and distillation; source code and transcripts never leave your machine.
- 7-day full free trial, then one-time Pro purchase (¥39.9 / $19.9, no subscription).
