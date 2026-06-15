---
description: Run the pre-launch checklist before final static deploy or merge
---

Invoke [`shipping-and-launch`](../skills/shipping-and-launch/SKILL.md) and mandatory [`pre-commit-check`](../skills/pre-commit-check/SKILL.md) before claiming ready to ship.

**Quick flow:**

1. **Verify build and lint** — Ensure `pnpm run lint` and `pnpm run build` pass cleanly.
2. **Quality review** — Double check state schema consistency, goal adjustments, and responsive behavior.
3. **Asset safety check** — Verify that pet images are fully transparent PNGs.
4. **Decision** — Confirm readiness for deployment (to staging/production on Netlify).
