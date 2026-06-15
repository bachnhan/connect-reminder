---
name: review-feedback-triage
description: Critically triage review feedback for Nuôi Heo Online: verify each comment, fix real issues (Blockers), and defer nice-to-haves to TODO.md.
---

# Review feedback triage

Treat reviewer comments as hypotheses to verify. Decide what is correct and in-scope, using the **Blocker vs Deferred** bar defined in `AGENTS.md`.

## 1. Classification Bar

- **Blocker**: Verified bugs, compile/lint errors, broken layouts, or state corruption. Fix immediately in this branch.
- **Deferred**: Enhancements, visual polish, or new stats. Add to `TODO.md` to be addressed later. Move completed items to `DONE LIST.md` instead of keeping them as checked boxes in `TODO.md`.

## 2. Common False Positives

- AI review comments that are confident but lack local context (e.g. suggesting GCP services).
- Style preferences that do not cite project variables or conventions.
- Out of scope requests (defer them to `TODO.md`).

## 3. Triage Report Format

Provide a brief triage response in your chat:
1. **Fixes Applied**: Blocker issues resolved.
2. **Deferred / Declined**: Items moved to `TODO.md` or declined with explanation.
