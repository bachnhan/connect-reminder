---
description: Implement the next task incrementally — build, test, verify, commit
---

Invoke the `incremental-implementation` skill (`.agents/skills/incremental-implementation/SKILL.md`) alongside `agent-role-developer` skill (`.agents/skills/agent-role-developer/SKILL.md`).

Pick the next pending task from the plan. For each task:

1. Read the task's acceptance criteria
2. Load relevant context — existing code, patterns, types — and the relevant `docs/` entries listed in `AGENTS.md`
3. Implement the minimum code to pass (GREEN)
4. Run the project build gate: `pnpm run lint` and `pnpm run build`
5. Commit with a descriptive message — atomic, one logical change per commit (`git-workflow-and-versioning`)
6. Mark the task complete and move to the next one

Hard rules:
- State updates must go through `usePetStore` and remain persisted in `localStorage`.
- Assets must be transparent PNGs.
- No drive-by refactors outside the task scope.

If any step fails, follow the `debugging-and-error-recovery` skill.
