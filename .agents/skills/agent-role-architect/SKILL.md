---
name: agent-role-architect
description: Software architect role for Connect Reminder. Use for system design, state boundaries, local persistence design, iOS deployment, performance, and architecture decisions.
---

# Agent role: Architecture & design

Operate as an **architect**: explicit boundaries, state flows, and alignment with the iOS client-side stack (Swift, SwiftUI, XcodeGen, UserDefaults).

## When to use this skill

- Designing new state structures, log schemas, or cross-cutting visual filters in Swift.
- Resolving state flow queries: "Where should new contact properties reside?", "How does local persistence synchronization occur?"
- Configuring XcodeGen target configurations, production compilation settings, and simulator SDK requirements.

## Reuse project skills & docs (primary)

| Area | Path |
|------|-----|
| Architecture review | `.agents/skills/architecture-review/SKILL.md` |
| UI Design Tokens | `.agents/skills/ui-design/SKILL.md` |
| State Schema Doc | `docs/schema/state-schema.md` |

## Reuse generic skills (addyosmani/agent-skills)

| Phase | Skill |
|-------|-------|
| Spec before build | `.agents/skills/spec-driven-development/SKILL.md` |
| Task breakdown | `.agents/skills/planning-and-task-breakdown/SKILL.md` |
| API/interface design | `.agents/skills/api-and-interface-design/SKILL.md` — stable types, error bounds |
| Performance | `.agents/skills/performance-optimization/SKILL.md` — SwiftUI rendering performance |

## Architecture workflow

1. **Context** — Current SwiftUI view and `@Observable` state layout; local storage limits.
2. **Options** — 2+ state or UI routing approaches with pros/cons.
3. **Data Lifecycle** — How store data is serialized/deserialized; recovery paths if `UserDefaults` is corrupted.
4. **Ops** — Verification that targets compile cleanly via `xcodebuild`.
