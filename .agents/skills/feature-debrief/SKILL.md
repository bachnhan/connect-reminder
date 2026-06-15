---
name: feature-debrief
description: Post-implementation self-verification check for changes made to the Connect Reminder application. Use before opening a PR or claiming a feature is complete.
---

# Feature Debrief Skill

After implementing a feature, run this self-check to verify:
1. **Architecture:** The state flows and visual effects align with existing patterns.
2. **Impact:** Changed views and `@Observable AppState` variables are mapped correctly.
3. **Deployment:** The application builds cleanly via XcodeGen and `xcodebuild` target schemes.
4. **Security & State:** Inputs are validated and state persists correctly to `UserDefaults`.
5. **Observability:** Error cases or compiler/runtime warnings are checked.

## Axis Questions

### 1. Architecture
- "How do the new state variables or UI components connect to `AppState.swift`?"
- "Did you use `@State` view-local variables or the global `AppState`? Why?"

### 2. Impact & State
- "Does this change update the `UserDefaults` schema? If yes, is it backwards-compatible?"
- "What is the worst-case behavior if this feature misbehaves on the user's phone?"

### 3. Build & Verification
- "Does `xcodegen generate` and the `xcodebuild` compilation pass successfully?"
- "Did you verify it on the Simulator?"

### 4. Security
- "Are the contact names, emails, phones, or interval inputs sanitized and validated correctly?"

### 5. Observability & Aesthetics
- "Did you verify that there are no runtime warning/layout conflicts in the Xcode/Terminal output?"
- "Are all UI assets transparent images?"
