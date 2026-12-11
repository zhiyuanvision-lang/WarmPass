# Changelog

## 0.1.5 (2026-12-10)

- **New name**: the listing is now "AI Chat History & Session Handoff · WarmPass". The description and keywords use the words people search for (chat history, session handoff, resume session) on every store and directory. Package names, commands and your licence are unchanged.

## 0.1.4 (2026-12-09)

- Antigravity sessions show their host titles, with an Antigravity sidecar and a `/warmpass-resume` command.
- Store listings now share one source (`listing.json`): the title "AI Context & Session Memory · WarmPass", core capabilities, and the same search keywords on every host.
- Entry points are easier to find in DeepSeek Harness, Antigravity and Cursor.

## 0.1.3 (2026-12-08)

- **Easier to find**: The listing is now titled "AI Context & Session Memory · WarmPass", and the description and keywords use the words people search for (context, memory, chat history) on every store and directory. Package names and install commands are unchanged.
- **New icon and demos**: A new two-agent relay icon, and re-recorded English and Chinese demo GIFs that show one handoff step at a time.
- **Listed on DeepSeek Harness Market**: The README puts the `dsh plugin add` command first, with Features and Example sections.

## 0.1.2 (2026-12-07)

- **New price**: WarmPass Pro is now ¥59.9 / $29.9, still a one-time purchase with no subscription. The 7-day full trial is unchanged, and a Pro licence bought earlier stays valid.
- **Says what it is for**: The listing and README now start with the problem WarmPass solves (changing coding agents mid-task means a cold start or a pasted transcript) and what it saves (a capsule capped at 1,500 tokens instead of a session log worth hundreds of thousands).
- **Omni-channel & localized store listings**: Adds localized English/Chinese VS Code Marketplace titles and descriptions, a `WarmPass: Rate 5 Stars ⭐` command, Cline `llms-install.md`, and official directory archives for ChatGPT & Codex, WorkBuddy, and Qoder.

## 0.1.1 (2026-12-07)

- **Reads what each host actually writes today**: Cursor agent transcripts, long Claude Code sessions with large tool output, compressed Codex sessions (`rollout-*.jsonl.zst`), DeepSeek Harness v4 sessions and Antigravity command results are now parsed instead of falling back to a Git-only capsule. Adds a reader for the newer VS Code `.jsonl` chat sessions.
- **Fewer false dead ends**: Headings, table rows, "no errors" statements, a `grep` that found nothing, an `ls` of a missing path, and commands that later succeeded are no longer listed as failed attempts. An error is attached to the command that produced it.
- **A more useful capsule**: Uncommitted files are listed by relevance (files the session touched first, then most recently modified) with the total count; the goal keeps the whole first sentences of the last request; constraints come from what the user asked for.
- **Stays under 1,500 tokens**: The handoff block is capped even with very long decisions or error output, and the MCP tool returns the block plus one line of numbers instead of the capsule twice.
- **Multi-hop handoffs keep their constraints**: Decisions and dead ends inherited from an earlier agent survive a second pull of the same session, for 24 hours. A parallel session working on something else does not inherit them.
- **Safer**: Secrets are redacted before text is shortened, text from logs cannot break the structure of the handoff block, and a missing repository path no longer makes WarmPass look at sessions from other projects.
- **Your own session is not handed back to you**: `warmpass_pull` leaves out the host that called it when `excludeHost` is omitted; `warmpass pull --from <host>` picks a source host.
- **Lighter in the editor**: The status bar check no longer runs Git or re-reads unchanged session files, and only points at sessions from the last 7 days.
- **Parallel session picker & 2-step conversational handoff**: Lists recent parallel sessions across all 6 hosts with `#shortId`, summary title, and touched directories (`warmpass_peek` / `warmpass peek`), pulls a specific thread via `sessionId` or `query` with monorepo scope prioritization, and adds a live parallel-session dropdown plus 3-step Getting Started walkthrough in VS Code / Cursor. A session named by id is found even when it is not among the most recent ones, and an unknown id is reported with the sessions that can be picked.
- **DeepSeek Harness right-sidebar review panel (`dsh-warmpass`)**: Adds a `WarmPass` toolbar action on DeepSeek Harness document previews that opens the embedded 3-second handoff review console right in `sidebarRight`, sharing a leased local review server per repository.
- **English interface**: The review page, command titles, walkthroughs, and editor messages follow the interface language.

## 0.1.0 (2026-12-04)

- Initial release of WarmPass across VS Code / Open VSX, Cursor, Claude Code, DeepSeek Harness (`dsh-warmpass`), Antigravity, and npm (`warmpass-mcp`).
- Read-only local session rescue across Cursor, DeepSeek Harness, VS Code, and Antigravity.
- Dual-mode local distillation (Software Engineering + ML Research) with `< 1,500 Tokens` budget, secret scrubbing, and dead-end protection.
- 3-second review web UI and 7-day free trial / Pro licensing.
