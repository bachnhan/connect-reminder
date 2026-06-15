---
description: Pre-commit checklist — follow before each commit
---

# Pre-commit checklist

Follow these steps before each commit to maintain code quality and consistency. Ensure that all steps pass before calling it complete.

## Checklist

1. **Build gate** — Run **`xcodegen generate`** to regenerate the Xcode project file. Then run **`xcodebuild -project ConnectReminder.xcodeproj -scheme ConnectReminder -sdk iphonesimulator -quiet build`** to ensure clean SwiftUI target compilation.
2. **QA / Smoke Test** — Verify the core flows (Onboarding, contact management, custom interval configuration, settings reset) on the iOS Simulator.
3. **Clean code** — From `git diff` or changed files, scan for stray `print(...)`, dead code, or debug statements; linter/Swift compiler clean; consistent style.
4. **Docs** — If behavior/APIs, `AppState`, or layout changed, update `docs/` (e.g. state-schema, conventions) and misleading comments, or list gaps.
5. **Localization** — Ensure any user-facing strings are correctly externalized if necessary, or formatted nicely in Vietnamese.
6. **Constants & Persistence** — Double-check that new parameters added to `AppState` are correctly represented in `PersistedState` for encoding and decoding to/from `UserDefaults`.
7. **Security** — Validate that decay intervals and inputs are correctly sanitised and validated.
8. **Review** — Diff is correct, no unintended side effects, clear naming, no unnecessary duplication. Apply **`AGENTS.md` → Review & merge bar** when classifying review findings (blockers vs `TODO.md` deferred).

Ref: `docs/development/pre-commit-checklist.md`, `AGENTS.md` (Review & merge bar).
