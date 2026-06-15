# Design System & UI Mockups (design-system.md)

This document specifies the visual style, design system, and mockup screens designed using **Stitch MCP** for the **Connect Reminder** application.

---

## 1. Creative North Star: "The Celestial Hearth"
The creative concept behind **Connect Reminder** is **"The Celestial Hearth"**—a warm, ambient deep-space canvas where relationships are stars that glow, pulse, and decay (cool down) over time.

### Key Rules:
- **Warm / Active Connection:** Glows with vibrant **Aurora Teal** (`#0D9488`) or **Star Amber** (`#F59E0B`).
- **Cooling / Overdue Connection:** Fades to a soft **Stardust Indigo** (`#6366F1`) and eventually to a cold **Space Grey** (`#334155`).
- **The "No-Line" Rule:** Absolutely no harsh solid borders or dividers. Section division is done via background depth (layering) or soft gradient glows. We use white outlines at 10% opacity (`#FFFFFF` with 0.1 alpha) for glass card edges.
- **Glassmorphism:** Frosted surfaces with `backdrop-filter: blur(20px)` and thin semi-transparent outlines.
- **Typography:** **Outfit** for headers/displays, **Inter** for body text and input fields.
- **Roundness:** Bounded to `ROUND_TWELVE` (12px or full roundness) for smooth, premium physical card appearance.

---

## 2. Design System Tokens
Created on Stitch MCP under project `projects/7797772821533754131`:
- **Design System Asset Name:** `assets/14183084693201452147`
- **Display Name:** Celestial Hearth
- **Color Mode:** Dark
- **Primary Color:** `#0D9488` (Teal)
- **Secondary Color:** `#F59E0B` (Amber)
- **Tertiary Color:** `#6366F1` (Indigo)
- **Neutral Background:** `#0B0F19` (Deep Space)

---

## 3. Stitch MCP Generated Screens

The following screens have been created in the Stitch project:

### Screen 1: Onboarding (Name Input)
- **Stitch Resource Name:** `projects/7797772821533754131/screens/f613e3c8b8a14ade8ea8e68fe32d51b7`
- **Layout & Interaction:**
  - A deep space background with stardust.
  - Centered glassmorphism card with a text input field for the user's name.
  - Glowing primary CTA button "Start Connecting".

### Screen 2: Dashboard (My Reminders)
- **Stitch Resource Name:** `projects/7797772821533754131/screens/1eb6a406390a457aa88cb3e77d6e7f80`
- **Layout & Interaction:**
  - Personalized header "Hello, John" in Outfit font.
  - A list of glassmorphism contact cards:
    - **Jane Doe & Alex:** Show active status with glowing **Aurora Teal** circle status rings.
    - **Mom:** Shows overdue status with a pulsing **Star Amber** ring.
  - Each card contains a "Mark Connected" button to reset the timer.
  - Frosted glass Floating Action Button (FAB) with a glowing teal shadow and a `+` symbol in the bottom-right.

### Screen 3: Add Connection Form
- **Stitch Resource Name:** `projects/7797772821533754131/screens/2cce9445dacc4423981f618e29bcbb7f`
- **Layout & Interaction:**
  - Frosted glass sheet overlay over the deep-space background.
  - Input fields for contact's Name, Email (optional), and Phone (optional).
  - Segmented control / horizontal list for selecting 1, 7, 14, or 30 days interval.
  - Glowing Aurora Teal to Star Amber gradient button "Save Connection".
  - Clean "X" close button at the top.
