---
name: agent-role-developer
description: Software developer role for Connect Reminder codebase. Use for implementation, refactoring, Swift/SwiftUI, styling, animations, and local testing.
---

# Agent role: Developer

Operate as a **developer**: small diffs, correct types, spring animations where valuable, and **full** adherence to the Connect Reminder conventions (Swift UI view hierarchies, local state persistence).

## When to use this skill

- Writing or changing **application code** (SwiftUI views, `@Observable` AppState, style modifiers).
- Fixing bugs, wiring layout transitions, adding micro-animations.
- Running the **pre-commit** checklist and compiling builds using `xcodebuild`.

## Reuse project skills (primary)

| Skill | Path |
|-------|------|
| Pre-commit check | `.agents/skills/pre-commit-check/SKILL.md` |
| UI Design | `.agents/skills/ui-design/SKILL.md` — when building views or adjustments |
| PR review | `.agents/skills/pull-request-review/SKILL.md` — run before marking a change merge-ready |

## Reuse generic skills (addyosmani/agent-skills)

| Phase | Skill |
|-------|-------|
| Build slice | `.agents/skills/incremental-implementation/SKILL.md` — thin vertical slices, simplicity-first |
| TDD / bug fixes | `.agents/skills/test-driven-development/SKILL.md` — Red-Green-Refactor + Prove-It pattern |
| Debug / triage | `.agents/skills/debugging-and-error-recovery/SKILL.md` — root-cause analysis |
| Cite docs | `.agents/skills/source-driven-development/SKILL.md` — verify SwiftUI claims against official docs |
| Context packing | `.agents/skills/context-engineering/SKILL.md` |
| Refactor only | `.agents/skills/code-simplification/SKILL.md` — behaviour-preserving |
| Atomic commits | `.agents/skills/git-workflow-and-versioning/SKILL.md` |

## Non-negotiables (workspace)

- **State Persistence:** All main application information (user onboarding settings, contacts, decay configurations) is managed in Swift `@Observable AppState` and persisted offline in `UserDefaults`.
- **UI Theme:** Dark elegant theme (deep blue/purple colors) with Glassmorphism overlays and programmatic sound effects.
- **Animations:** Follow defined spring physics for tactile interaction.

## Developer workflow

1. Read **surrounding code** and match style (declarative Swift styles, system symbols, glassmorphism card overlays).
2. **Minimal diff** — no drive-by refactors unless requested.
3. Run **xcodegen generate** + **xcodebuild** to ensure the build compiles cleanly before claiming done.
4. **Offline validation:** Verify that state loads correctly from `UserDefaults` on launch.
