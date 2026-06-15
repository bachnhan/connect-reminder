---
name: pull-request-review
description: Review a Pull Request (PR) or code change for technical correctness, styling conventions, state schema, and growth mechanics. Use when the user asks to review a PR, check a diff, or evaluate a merge-ready change.
---

# Pull request review

Evaluate changes against the **Connect Reminder project standards**. Deliver actionable, prioritized feedback.

## 1. Review workflow

1. **Context**: Understand what the change solves.
2. **Build Gate Verification**: Verify project generation (`xcodegen generate`) and simulator compilation (`xcodebuild -project ConnectReminder.xcodeproj -scheme ConnectReminder -sdk iphonesimulator -quiet build`). Failing these blocks the review.
3. **Convention Alignment**: Verify state changes align with [state-schema.md](file:///Users/cation/connect-reminder/docs/schema/state-schema.md) and conventions match [conventions.md](file:///Users/cation/connect-reminder/docs/development/conventions.md).
4. **Verdict Classification**:
   - **Blocker**: Code breaks compile, causes UI crashes, or corrupts local storage. Must fix before merge.
   - **Deferred**: Minor visual enhancements or extra stats. Append to `TODO.md` and complete later.

## 2. Repo-specific checks

- **State Persistence:** Ensure the `AppState` handles serialization/deserialization correctly, and no temporary UI values are persisted in `UserDefaults`.
- **UI adaptation:** Verify layout renders properly on various iPhone Simulator screens.

## 3. Output Format

### Overall summary
- **Verdict**: [Approve / Requires Changes / Blocked]
- **Risk Level**: [Low / Medium / High]
- **Summary**: One-paragraph summary of the changes and key findings.

### Findings
List items with a severity prefix (**Blocker**, **High**, **Medium**, **Nit**):
1. **[Severity] - Short Title**: Description, location, and suggested code replacement.
