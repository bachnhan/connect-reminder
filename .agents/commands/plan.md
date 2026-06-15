---
description: Break work into small verifiable tasks with acceptance criteria and dependency ordering
---

Invoke the `planning-and-task-breakdown` skill (`.agents/skills/planning-and-task-breakdown/SKILL.md`). Pair with the `agent-role-architect` skill (`.agents/skills/agent-role-architect/SKILL.md`) when designing state and layout boundaries.

Read the existing spec/goal and the relevant codebase sections. Then:

1. Enter plan mode — read only, no code changes
2. Identify the dependency graph between components
3. Slice work vertically (one complete path per task)
4. Write tasks with acceptance criteria and verification steps tied to repo gates: `pnpm run lint` and `pnpm run build`
5. Present the plan for human review
