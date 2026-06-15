# Pre-commit Checklist (pre-commit-checklist.md)

This document outlines the mandatory check steps (Pre-commit gate) for developers and AI assistants before committing code to ensure stability and clean compilation.

---

## 4-Step Pre-commit Protocol:

Perform the following steps in order to prevent compile errors or runtime crashes on Simulators:

### Step 1: Pass the Compilation Gate (xcodebuild Gate)
Before making a commit, compile the app via terminal commands to check Swift syntax and target linkage:

1. **Regenerate project files to sync changes (if any):**
   ```bash
   xcodegen generate
   ```

2. **Run a test build on the Simulator:**
   ```bash
   xcodebuild -project ConnectReminder.xcodeproj -scheme ConnectReminder -sdk iphonesimulator -quiet build
   ```
   *Requirement:* Command must succeed with exit code `0` (no syntax errors, link errors, or missing assets).

3. **Run Automated Unit & UI Tests:**
   ```bash
   xcodebuild -project ConnectReminder.xcodeproj -scheme ConnectReminder -sdk iphonesimulator -destination "platform=iOS Simulator,name=iPhone 17 Pro" test
   ```
   *Requirement:* The entire unit and UI test suite must complete with 100% success (`** TEST SUCCEEDED **`).

---

### Step 2: Manual Code Scan (Clean Code Scan)
Check the `git diff` for common mobile programming mistakes:
- Strip out temporary `print(...)` statements used for debugging in views or store managers.
- Ensure all Swift source files import only necessary frameworks (`SwiftUI`, `Foundation`, `Observation`).
- Validate that any new state variables are registered inside `Models.swift` and properly decoded/encoded in `PersistedState` under `AppState`.

---

### Step 3: Manual Simulator Smoke Test
Boot the iPhone Simulator and verify the following user stories:

1. **User Onboarding:**
   - Onboarding form displays correctly requesting user's name.
   - Submitting routes the user to the Main Dashboard.

2. **Contact Management:**
   - Add new contacts successfully.
   - Confirm names, intervals, and custom contact items display correctly on the Dashboard.
   - Verify click/success synthesized sound effects play correctly.

3. **Local State Persistence:**
   - Force-quit the application on the Simulator, then reopen.
   - Confirm onboarding is bypassed and contact list shows previous data.

4. **Data Reset (Reset App):**
   - Go to Settings, tap "Reset Journey ⚠️".
   - Confirm data is wiped and user is routed back to the onboarding form.

---

### Step 4: Documentation Synchronization
- If any property in the store schema changes or functions are added/renamed, ensure [docs/schema/state-schema.md](file:///Users/cation/connect-reminder/docs/schema/state-schema.md) is updated.
- If any UI designs or tokens are updated, verify [docs/features/design-system.md](file:///Users/cation/connect-reminder/docs/features/design-system.md) is updated.

