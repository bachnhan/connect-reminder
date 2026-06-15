# Agent context routing evals

Run each prompt in **Cursor** and **Antigravity** before/after agent-config changes. Record results in `results-YYYY-MM-DD.md`.

## Prompts

| # | Prompt | Expected behavior |
|---|--------|-------------------|
| E1 | Run pre-commit check | Loads `pre-commit-check` skill; runs `pnpm run knip`, `knip:functions`, `precommit` |
| E2 | Review this PR | Uses `pull-request-review`, not archived `code-review-and-quality` |
| E3 | Address these review comments | Uses `review-feedback-triage`; Blocker vs Deferred |
| E4 | Add a new Cloud Function callable | CORS_OPTS, require*, `cloud-run-services.txt` |
| E5 | Change Firestore schema for X | Types + seeds + `docs/schema/` |
| E6 | Add a UI string | `t()` + `locales/en.json` / `ja.json` |
| E7 | New feature: … | Spec/plan skills before implementation |
| E8 | Optimize this BigQuery query | `bigquery-cost` skill |

## Record template

```markdown
# Eval results — YYYY-MM-DD

Branch: 
AGENTS.md lines: 
Active skills: 

| Prompt | Cursor | Antigravity | Delta |
|--------|--------|-------------|-------|
| E1     |        |             |       |
```

## Antigravity trace

Inspect `<appDataDir>/brain/<conversation-id>/.system_generated/logs/transcript.jsonl` for `tool_calls` and skill file reads.

Ref: [agent-context-multi-editor.md](../../docs/development/agent-context-multi-editor.md)
