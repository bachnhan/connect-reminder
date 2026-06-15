---
description: Conduct a code review — correctness, readability, state flow, UI/UX, performance
---

Invoke the `pull-request-review` skill (`.agents/skills/pull-request-review/SKILL.md`).

Review the current changes stage by stage:

1. **Correctness** — Does it match the pet raising mechanics? Edge cases handled?
2. **Readability** — Clear names? Straightforward logic? No magic numbers or strings.
3. **State Flow** — Correct Zustand store updates? Data schema matches `docs/schema/state-schema.md`?
4. **UI/UX & Aesthetics** — Premium look (glassmorphism), responsive layout, smooth animations, and transparent pet assets.
5. **Lint & Build** — Check that `pnpm run lint` and `pnpm run build` pass cleanly.

Categorize findings as Blocker (critical to fix) or Deferred (nice-to-have, log in `TODO.md`). Output a structured review with specific file references and recommended code changes.
