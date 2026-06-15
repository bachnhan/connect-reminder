---
description: Simplify code for clarity and maintainability — reduce complexity without changing behavior
---

Invoke the `code-simplification` skill (`.agents/skills/code-simplification/SKILL.md`).

Simplify recently changed code (or the specified scope) while preserving exact behavior:

1. Read `AGENTS.md` and the relevant `docs/` entries; study project conventions (`docs/development/conventions.md`)
2. Identify the target code — recent changes unless a broader scope is specified
3. Scan for simplification opportunities:
   - Deep nesting → guard clauses or extracted helpers
   - Long functions → split by responsibility
   - Nested ternaries → if/else or switch
   - Generic names → descriptive names
   - Duplicated logic → shared functions
4. Apply each simplification incrementally.
5. Verify the code compiles successfully (`pnpm run lint` and `pnpm run build`).

If build or lint fails after a simplification, revert that change and reconsider. Use the `pull-request-review` skill to review the final result.
