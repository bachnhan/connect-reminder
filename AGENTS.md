# AI Agents Router & Standards (AGENTS.md)

Welcome AI coding assistants (Antigravity, Cursor, Claude Code, Gemini CLI, etc.) to the **Connect Reminder** repository! This document serves as the roadmap and operational rules for agents implementing development tasks in this codebase.

---

## 1. Personas & Skills Map (.agents/)

All agent configurations, instructions, and workflows are stored centrally under [.agents/](file:///Users/cation/connect-reminder/.agents).

```
.agents/
├── skills/                      # Active skills (symlinked or direct paths)
│   ├── agent-role-developer/    # Developer role: implements Swift/SwiftUI/XcodeGen code
│   ├── agent-role-ba/           # Business Analyst: clarifies requirements and PRDs
│   ├── agent-role-designer/     # Designer role: visual UI/UX styling, assets, SF Symbols
│   ├── agent-role-qa/           # QA/Tester: writes test cases, validates Simulator builds
│   ├── agent-role-security/     # Security: checks input validation and local state safety
│   ├── pre-commit-check/        # Run before commit (XcodeGen, builds, tests)
│   ├── update-document/         # Synchronizes documentation with code changes
│   └── ...                      # Additional supporting workflows
├── references/                  # Reference guides & archived skills
├── commands/                    # Custom slash commands mapping to phases
└── workflows/                   # Step-by-step procedural guidelines (e.g. pre-commit)
```

---

## 2. Issue Classification & Merge Gate Bar (Review Bar)

When performing reviews or finishing features, agents must categorize issues using the following standards:

| Severity | Definition | Mandatory Action |
|----------|------------|------------------|
| **Blocker** | Logical bugs, application crashes, invalid state schemas, major layout breaks, or xcodebuild compilation failure. | **MUST BE FIXED IMMEDIATELY** before reporting completion or submitting a PR. |
| **Deferred** | Minor UI polishing, future performance tweaks, or non-essential features. | Add to [TODO.md](file:///Users/cation/connect-reminder/TODO.md) to address later. Does not block PR/merge. |

---

## 3. Agent Slash Commands

When requested to perform a phase, agents should refer to or trigger these commands:

- **/spec**: Establish PRD/Specifications before writing code. Uses [spec-driven-development](file:///Users/cation/connect-reminder/.agents/skills/spec-driven-development/SKILL.md).
- **/plan**: Decompose specifications into vertical implementation plans. Uses [planning-and-task-breakdown](file:///Users/cation/connect-reminder/.agents/skills/planning-and-task-breakdown/SKILL.md).
- **/build**: Implement in small, vertical slices. Uses [incremental-implementation](file:///Users/cation/connect-reminder/.agents/skills/incremental-implementation/SKILL.md).
- **/test**: Design test cases or smoke-test scenarios. Uses [test-driven-development](file:///Users/cation/connect-reminder/.agents/skills/test-driven-development/SKILL.md).
- **/review**: Review code before packaging. Uses [pull-request-review](file:///Users/cation/connect-reminder/.agents/skills/pull-request-review/SKILL.md).
- **/debrief**: Post-completion self-verification (5-axis debrief).

---

## 4. Core Operational Principles 🧠

1. **Action-First & No Fluff:** Prioritize using tools (read/write/run) over writing lengthy explanations.
2. **Offline-First Alignment:** Ensure all state/logic is fully compatible with offline storage via `UserDefaults`. Do not pull in network API dependencies unless explicitly instructed.
3. **Preserve Code Comments:** Maintain all existing unrelated comments in modified source files.
4. **Documentation Parity:** When changing local persistence schemas, global fields in `AppState`, or core styling tokens, update matching docs under [docs/](file:///Users/cation/connect-reminder/docs) following the [update-document](file:///Users/cation/connect-reminder/.agents/skills/update-document/SKILL.md) workflow.
