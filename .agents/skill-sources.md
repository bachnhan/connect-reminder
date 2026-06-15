# Agent skills — single source of truth

All skills used by every agent in this repo (Cursor, Claude Code, Antigravity, Gemini CLI, Codex) live under `.agents/`. Each editor reaches them through its native discovery path:

```
.agents/
├── skills/<name>/SKILL.md     ← active skills
├── references/skills/<name>/    ← archived skills (reference only; not symlinked)
├── agents/                    ← upstream specialist personas
├── commands/                  ← slash commands (build, spec, plan, etc.)
├── workflows/                 ← workflow recipes
├── hooks/                     ← session hooks
└── skill-sources.md           ← this file
```

| Editor | Native discovery path | How it reaches `.agents/skills/` |
|---|---|---|
| Cursor | `.cursor/skills/` | Symlinks to `.agents/skills/` |
| Claude Code | `.claude/skills/` | Symlinks to `.agents/skills/` |
| Antigravity / Codex | `AGENTS.md` (root) | Follows path citations in root instructions |

---

## Skill catalog

### Repo-tuned active skills (for Connect Reminder)

These supercede their generic upstream equivalents in this codebase:

| Skill | Use for |
|---|---|
| `agent-role-ba` | Business analyst — reminder frequencies, intervals, and interactive flow requirements. |
| `agent-role-architect` | iOS app architect — target settings, state persistence (UserDefaults), build configs. |
| `agent-role-developer` | Implementation of Swift, SwiftUI views, AppState, spring animations, and visual modifiers. |
| `agent-role-qa` | QA/Tester — verifying local persistence, contact list UI, and interactions on Simulator. |
| `agent-role-designer` | UI/UX designer — themes, animations, styling variables. |
| `agent-role-security` | Security reviewer — input validation and secure client state verification (UserDefaults). |
| `pre-commit-check` | Run the local pre-commit check (Xcode project generation + simulator build). |
| `pull-request-review` | Five-axis PR review tuned for iOS SwiftUI apps. |
| `architecture-review` | Review Swift state flow and SwiftUI layout hierarchy. |
| `ui-design` | Implement responsive layout and custom spring animations. |
| `ui-design-review` | Critique UI for glassmorphism, responsive views, and tap target standard. |
| `write-swift-tests` | Write and run unit tests for models/state engines using Swift Testing or XCTest. |
| `manage-project-config` | Update XcodeGen project.yml configurations, targets, package dependencies. |
| `self-correction-loop` | Iteratively harden code quality and side-effect control. |
| `review-feedback-triage` | Verify and negotiate review findings (Blocker vs Deferred). |
| `update-document` | Maintain documentation index sync (mapping changes to `docs/` folder). |
| `feature-debrief` | Post-implementation self-verification check. |
| `token-optimizer` | Discovery alias — policy lives in `token-optimized.mdc`. |

### Vendored upstream — addyosmani/agent-skills (lifecycle skills)

MIT-licensed copies from <https://github.com/addyosmani/agent-skills> under `.agents/skills/`:

| Phase | Skill | Use for |
|---|---|---|
| Define | `spec-driven-development` | Six-area PRD before coding |
| Plan | `planning-and-task-breakdown` | Decompose specs into vertical slices |
| Build | `incremental-implementation` | Thin slices, scope discipline |
| Build | `test-driven-development` | Red-Green-Refactor + Prove-It |
| Build | `context-engineering` | Pack the right rules/files into the agent's window |
| Build | `source-driven-development` | Cite official docs over memory |
| Build | `api-and-interface-design` | Stable component interface design |
| Verify | `debugging-and-error-recovery` | Stop-the-Line + structured triage |
| Review | `code-simplification` | Behaviour-preserving refactors only |
| Review | `security-and-hardening` | Basic input security and state hardening |
| Review | `performance-optimization` | Asset optimization and LCP audit |
| Ship | `git-workflow-and-versioning` | Atomic commits, change sizing |
| Ship | `shipping-and-launch` | Pre-launch checklist |
| Meta | `using-agent-skills` | How to use this pack |

---

## Coding conventions (summary)

Full index: [docs/development/conventions.md](../docs/development/conventions.md).

- **No Magic Strings for States:** Use strict types or Swift enums.
- **Client-Side Persistence:** Local state stored via AppState in `UserDefaults` (`ConnectReminderState`).
- **English Comments:** Coding comments and Git commits are written in English.
- **Responsive Layout:** Views adapted to various iPhone screen sizes.

---

## Documentation index

- [state-schema.md](../docs/schema/state-schema.md) — Swift AppState and Contact models.
- [conventions.md](../docs/development/conventions.md) — Styling visual modifiers, spring animations, and assets.
- [pre-commit-checklist.md](../docs/development/pre-commit-checklist.md) — Steps to compile and build before commit.
