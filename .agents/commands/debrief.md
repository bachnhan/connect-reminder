# /debrief — Feature Debrief

Invoke the [`feature-debrief`](../skills/feature-debrief/SKILL.md) skill.

## When to use

Run after a feature build is complete and **before** opening a PR or claiming a feature is complete.

## What it does

Conducts a five-axis check to verify you (the implementer) understand:
1. **Architecture** — what state or layout changed and why
2. **Impact** — affected components and store variables
3. **Deployment** — static compilation and Netlify deploy status
4. **Security** — input sanitization and secure client state
5. **Observability & Aesthetics** — checking console errors and transparent assets

## Usage

```
/debrief
```

The agent will read your current diff automatically and tailor questions to the actual change.
