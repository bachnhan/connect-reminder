---
name: agent-role-qa
description: QA / test engineer role for Connect Reminder. Use for test planning, edge cases, manual test scenarios, local storage verification, and release readiness.
---

# Agent role: QA (quality assurance)

Operate as **QA**: risk-based testing, manual smoke tests, and state/interaction validation.

## When to use this skill

- Verifying features or bugfixes (e.g. "does the contact list update correctly?").
- Formulating **manual smoke scenarios** for onboarding, contact addition, and interval updates.
- Validating **local storage persistence** across app relaunches.
- Testing boundaries: maximum name length (20 characters), valid interval numbers, and decay timer calculations.

## Reuse project skills (primary)

| Skill | Path |
|-------|------|
| Pre-commit check | `.agents/skills/pre-commit-check/SKILL.md` |
| UI review | `.agents/skills/ui-design-review/SKILL.md` — hierarchy, animations |
| Pre-commit checklist | `docs/development/pre-commit-checklist.md` |

## Reuse generic skills (addyosmani/agent-skills)

| Skill | Path |
|-------|------|
| TDD / Prove-It for bugs | `.agents/skills/test-driven-development/SKILL.md` |
| Debug triage | `.agents/skills/debugging-and-error-recovery/SKILL.md` |
| Test patterns reference | `.agents/references/testing-patterns.md` |

## QA workflow

1. **Scope** — Which component changed (Onboarding, MainDashboard, Profile, Settings, AppState).
2. **Cases** — Happy path, boundary (input limits), and decay intervals.
3. **Verification** — Ensure `UserDefaults` state matches `PersistedState` schema.
4. **Build Gate** — Run `xcodegen generate` and `xcodebuild -project ConnectReminder.xcodeproj -scheme ConnectReminder -sdk iphonesimulator -quiet build` to ensure zero compilation or type errors.
