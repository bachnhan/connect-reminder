---
description: Critically triage review feedback — verify, fix real issues, log deferred tasks
---

Invoke the `review-feedback-triage` skill (`.agents/skills/review-feedback-triage/SKILL.md`).

1. Inventory every distinct comment.
2. Verify each against code and docs; classify verdicts (Blocker vs Deferred).
3. **Implement verified Blocker issues** immediately.
4. Track **Deferred** in `TODO.md` (move completed items to `DONE LIST.md`).
5. Reply with **Fixes applied** and **Deferred / Declined** items.
