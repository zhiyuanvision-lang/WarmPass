### Step 2: Pick by Number or `#shortId` & Continue Immediately

Reply with the card number (or 8-char `#shortId`) and your next objective:

```text
Continue session #1 (#899cb2c9): audit edge-case bugs and make it release-ready
```

WarmPass passes that exact `sessionId` and `focus` to `warmpass_pull`, distilling a `< 1,500 Tokens` `<warmpass_handoff>` capsule locally in **~120ms**:

- **Inherits `<decisions_locked>`**: Preserves locked architectural rules across multi-agent hops;
- **Blocks `<dead_ends_do_not_repeat>`**: Prevents the new model from repeating failed commands or regressed ML runs;
- **Scopes dirty files**: Prioritizes files touched in that session so the new agent starts at `<next_action>` right away.
