# `/ship` command — parallel orchestration (reference)

Used by [`.agents/commands/ship.md`](../../commands/ship.md). Parent skill: [`shipping-and-launch`](../SKILL.md).

Release flow: feature branch → staging → main.

## Phase A — Verification

1. **Verify build and lint** — Ensure `pnpm run lint` and `pnpm run build` pass cleanly.
2. **Quality review** — Double check state schema consistency, goal adjustments, and responsive behavior.
3. **Asset safety check** — Verify that pet images are fully transparent PNGs.

## Phase B — Decision

Confirm readiness for deployment (to staging/production on Netlify).
