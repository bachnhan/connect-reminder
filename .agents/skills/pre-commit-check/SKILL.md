---
name: pre-commit-check
description: Run the local pre-commit check (Xcode project generation, simulator compilation testing, and manual verify checks). Use when the user asks to run precommit, verify, or pre-commit checks.
---

# Pre-commit check

When the user asks to **run pre-commit check** (or equivalent), execute the **full checklist** from `docs/development/pre-commit-checklist.md`.

## Steps (in order)

1. **Project Generation:** Run `xcodegen generate`. Ensure it succeeds.
2. **Build Check:** Run `xcodebuild -project ConnectReminder.xcodeproj -scheme ConnectReminder -sdk iphonesimulator -quiet build`. Ensure it compiles successfully.
3. **Clean Code Scan:** Perform a manual check of the modified diff for:
   - Stray `print(...)` statements.
   - Unused variables or functions.
4. **Manual Verification:** Confirm onboarding, contact additions, interval configurations, and local state persistence work fine on the iPhone Simulator.
5. **Docs Check:** Ensure any store shape changes are mapped to `docs/schema/state-schema.md`.
