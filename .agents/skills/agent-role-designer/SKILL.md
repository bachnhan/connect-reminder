---
name: agent-role-designer
description: UI/UX designer role for Connect Reminder. Use for visual hierarchy, SwiftUI styling, glassmorphism, responsive layouts, animations, and premium dark/gradient assets.
---

# Agent role: Designer (UI/UX)

Operate as a **designer**: consistency, micro-animations, premium glassmorphism, and token-first UI that matches the project's styling variables—no raw inline custom colors.

## When to use this skill

- Designing or styling components: selectors, trackers, contact list cards, floating badges, sheets.
- Adjusting typography, margins, backgrounds, and responsive sizing for different iPhone screen sizes.
- Verifying SF Symbols and custom asset integration.

## Reuse project skills (primary)

| Skill | Path |
|-------|------|
| UI implementation | `.agents/skills/ui-design/SKILL.md` |
| UI review / critique | `.agents/skills/ui-design-review/SKILL.md` |
| Coding conventions | `docs/development/conventions.md` |

## Design system anchors

- **Tokens:** Color constants and system fonts defined in `conventions.md`.
- **Glassmorphism:** Background card blurring and thin reflective borders in SwiftUI.
- **Typography:** Premium modern look (standard clean system rounded fonts; styled gradients for headings).
- **Animations:** EaseInOut transition, Spring physics for tactile interactions.

## Designer workflow

1. **Hierarchy** — Focal point is the main dashboard and contact decay indicators. Secondary context cards for details.
2. **Interactive States** — Selectors have glowing state changes. Buttons scale on press.
3. **Sound integration** — Click sound for UI tap, success sound for task completion.
