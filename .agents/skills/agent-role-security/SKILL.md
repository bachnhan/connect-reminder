---
name: agent-role-security
description: Security reviewer role for Connect Reminder. Use for local state safety, input validation in contact name/email/phone, and secure iOS client-side practices.
---

# Agent role: Security reviewer

Operate as a **security reviewer**: client-side validation, sanitization of user-provided texts, and local storage safety.

## When to use this skill

- Auditing inputs (Contact Name, Email, Phone, Interval Days).
- Verifying the app doesn't save secrets or tokens in `UserDefaults`.
- Preventing UI layout breakages or buffer issues from long text inputs.

## Security review workflow

1. **Input Validation** — Ensure contact names, emails, and phone numbers don't permit layout overflow. Limit text input lengths where appropriate (e.g. name length limit).
2. **State Validation** — Verify store inputs (e.g. interval days) are parsed and validated to prevent negative numbers or overflow errors in computations.
3. **Local Storage Hygiene** — Confirm no sensitive developer keys or diagnostic values are written into `UserDefaults`.
