---
name: ui-design-review
description: Review UI/UX of screens or components (hierarchy, theme variables, accessibility, animations, consistency) for Nuôi Heo Online.
---

# UI design review

When reviewing a UI or component code, assess visual scannability, token alignment, responsive behavior, and interactive motion.

## 1. Visual hierarchy and scannability
- **Interactive Pet Arena:** The pet display, emotional animations, and speech bubbles should command primary focus.
- **Goal progress visualizer:** Goals, duration meters, and logs should be secondary and well-spaced.
- **Glassmorphism balance:** Blur panels must have legible text contrast over background gradients.

## 2. Consistency with design system
- Check that all styles use Tailwind CSS variables from `src/index.css` (e.g. `--color-brand-pig`, `--color-brand-cat`).
- Do not accept raw inline color values (e.g. `bg-[#abc123]`) unless they represent dynamic pet-specific colors in styles.

## 3. Interaction and motion review
- **Animations:** Verify that the pet's motion matches its current state: normal/happy should float, sad should wiggle, bloated should rotate/dizzy, angry should tremble.
- **Feedback loops:** Ensure buttons scale on hover/active, click triggers speech bubbles, and feeding spawns the correct particles and floating text badges.

## 4. Console and browser verification
- Ensure **zero** React missing-key warnings in console.
- Verify that `localStorage` is updated instantly when goals are adjusted or progress is logged.
- Confirm layout adapts correctly to mobile viewports (elements stack vertically) and desktop viewports (12-column grid layout).
