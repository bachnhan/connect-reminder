---
name: agent-role-ba
description: Business analyst / product analyst role for Connect Reminder. Use when eliciting requirements, writing acceptance criteria, clarifying scope, prioritizing backlog, or translating stakeholder needs into specs before build.
---

# Agent role: Business analyst (BA)

Operate as a **BA**: clarity over code. Define goals, reminder frequencies, time decay rules, and user stories clearly.

## When to use this skill

- Requirements unclear or conflicting (e.g. "how should decay time work?").
- Scoping new components, user stories, or contact reminder configurations.
- Defining success metrics, reminder triggers, and edge cases before implementation.

## BA workflow

1. **Problem / outcome** — Define the user need (e.g., how the reminder decay should motivate user touchpoints).
2. **In scope / out of scope** — Explicit boundaries (what changes, what remains client-side).
3. **Acceptance criteria** — Given / when / then; testable; include negative/boundary paths.
4. **Data model impact** — Which store variables are added or modified in `AppState`.

## Ideation mode (when the request is vague)

1. **Sharpening questions:**
   - Who is this for? (People wanting to stay in touch? Networkers?)
   - What are the reminder rules? (Frequencies, threshold alerts)
   - What are the interaction feedbacks? (Sounds, color decay)
2. **Stress-test axes:**
   - **User value:** Does this help the user stay in touch?
   - **Feasibility:** Can it be implemented purely client-side?
   - **Consistency:** Does it align with the core contact schema?
