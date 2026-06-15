---
description: Run verification and testing workflow.
---

Invoke the `test-driven-development` skill (`.agents/skills/test-driven-development/SKILL.md`) and the `agent-role-qa` skill.

Test commands: `pnpm run lint` and `pnpm run build`.

For new features:
1. Implement the code.
2. Verify visual interactions on the local dev server.
3. Confirm state changes save correctly to `localStorage`.

For bug fixes:
1. Reproduce the bug on the local dev server.
2. Implement the fix.
3. Confirm the fix works and that no other elements are broken.
4. Run the build gates to verify everything compiles cleanly.
