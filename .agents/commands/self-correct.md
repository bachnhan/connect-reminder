---
description: Harden code quality and control side effects through an autonomous audit cycle
---

Invoke the `self-correction-loop` skill (`.agents/skills/self-correction-loop/SKILL.md`) alongside the `agent-role-developer` skill.

Follow the hardening cycle:
1. **AUDIT**: Analyze the current change for code quality and side-effect risks (shared state, animations, styling variables).
2. **VALIDATE**: Run the build gate: `pnpm run lint` and `pnpm run build` to find regressions.
3. **TRIAGE**: Use the review checks (Correctness, Readability, State Flow, UI/UX, Performance) from [`pull-request-review`](../skills/pull-request-review/SKILL.md) to classify issues.
4. **HARDEN**: 
   - Fix all Blockers quality issues immediately.
   - Defer nice-to-haves to `TODO.md`.
5. **LOOP**: Iterate until the code is hardened, stable, and compiles without warnings.
