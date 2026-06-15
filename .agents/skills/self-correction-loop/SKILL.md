---
name: self-correction-loop
description: Iteratively analyze and harden code for quality and side-effect control. Performs deep verification against conventions and regression risks, fixing blockers and deferring polish. Focuses on producing high-quality code ready for human PR review.
---

# Self-Correction Loop (Code Hardening)

Automate the "Audit → Harden → Verify" cycle to improve code quality and minimize side effects before human review. This skill acts as a personal auditor, ensuring code follows conventions and doesn't break existing functionality.

## 1. The Hardening Cycle

Repeat these steps up to **3 times** (max) until the quality standards are met:

### Phase A: Deep Verification & Build Gate
1.  **Verify** the code by running mandatory build gates:
    *   `pnpm run precommit` (Runs lint and build)
    *   `pnpm run knip` (Detects unused code/dependencies)
    *   Relevant tests (Vitest/Playwright)
2.  **Analyze Boundaries**: Check if the change impacts:
    *   Shared state (React Context, localStorage, Firestore)
    *   Global events (listeners, emitters, `postMessage`)
    *   Global styles (Z-index, generic selectors)
3.  **Capture** all errors, warnings, and potential "side-effect" risks.

### Phase B: Side-Effect & Quality Audit
Evaluate the change against the **Five-Axis Review** (from `pull-request-review`):
1.  **Correctness**: Does it handle edge cases and error paths?
2.  **Readability**: Is the logic simple? Any "clever" code to simplify?
3.  **Architecture**: Does it follow `docs/development/conventions/` (e.g., `core.md`, `security-and-auth.md`, `tracker-and-dom.md`).
4.  **Security**: Any secrets, injection risks, or auth gaps?
5.  **Performance**: Any N+1 queries or heavy re-renders?

### Phase C: Triage & Action
Classify findings based on the **Review & Merge Bar** (from `AGENTS.md`):

| Severity | Definition | Action |
| :--- | :--- | :--- |
| **Blocker** | Build break, security risk, data loss, regression bug. | **Must fix** immediately. |
| **High** | Major convention violation, logic bug, leaked side effect. | **Must fix** immediately. |
| **Medium** | Polish, refactor, clarity, minor debt. | **Fix if safe**, otherwise defer to `TODO.md` for PR discussion. |
| **Low / Nit** | Minor style, future-proofing. | **Defer to `TODO.md`** immediately. |

### Phase D: Resolution & Reporting
1.  **Apply fixes** for Blocker and High issues.
2.  **Update `TODO.md`** for all Deferred issues.
    *   Use the format: `- [ ] **Title**: Context and location (file/line).`
    *   When an item is completed in the same effort, **move** it to **`DONE LIST.md`** (remove from `TODO.md`; do not use `- [x]` as the permanent record).
3.  **Report to User**: Clearly state what was fixed, what was deferred, and any "side-effect" risks that need human attention in the PR.

## 2. Termination Criteria

Stop the loop and report to the user when:
1.  **All Blockers and Highs are resolved.**
2.  **All Medium issues are either resolved or tracked in `TODO.md`.**
3.  **Verification (Phase A) passes completely.**
4.  **Max Cycles (3) reached**: If blockers still exist after 3 cycles, stop and present the remaining issues to the user for guidance.

## 3. Side-Effect Control Rules

*   **Boundary Guard**: If a change touches a shared utility or global state, verify at least one consumer to ensure no regression.
*   **Idempotency**: Ensure that repeated execution of the logic (e.g., a Cloud Function or a `useEffect`) does not cause duplicate side effects.
*   **Leak Detection**: Verify that event listeners are cleaned up and timeouts are cleared.
*   **CSS Isolation**: Prefer scoped styles or unique class prefixes to avoid bleeding styles.

## 4. Implementation Rules

*   **Not a PR Replacement**: This cycle hardens the code *for* review. It does not replace the human's final approval.
*   **Honesty**: If a side effect is suspected but cannot be automatically verified, flag it to the user.
*   **Documentation-First**: Sync any architectural or schema changes with `docs/` in the same cycle.
