---
name: cloud-functions-consolidation
description: Selective Firebase Gen2 callable merges into action routers to cut deploy mutations and 429 risk. Use when adding or reviewing router consolidations, registry/index drift, or logger HTTP endpoint removals before export delete.
---

# Cloud Functions consolidation

## When to use

- Merging **same-profile** callables into an **`action` router** (like `tenant`, `project`, `member`).
- Reviewing PRs that remove exports or change `cloud-run-services.txt`.
- Registry vs deployed reconciliation or logger HTTP endpoint removal before export delete.

## Documentation index

| Topic | Document |
|-------|----------|
| Pattern, auth, `callRouter`, router inventory | [cloud-functions-conventions.md](../../docs/infrastructure/cloud-functions-conventions.md) — § Callable Routers Pattern |
| Registry diff, logger migration, 429, PR checklist | [cloud-functions-consolidation-runbook.md](../../docs/infrastructure/cloud-functions-consolidation-runbook.md) |
| Exports / registry | `functions/src/index.ts`, `functions/scripts/cloud-run-services.txt` |

## Agent workflow

1. Read conventions § Callable Routers Pattern before implementing or reviewing router code.
2. For merges or export deletes, follow the runbook (baseline diff, do-not-merge list, verification gate).
3. Run `pnpm run knip && pnpm run knip:functions && pnpm run precommit` before merge.

Repo Cloud Functions rules: [AGENTS.md](../../AGENTS.md).
