---
name: ui-design
description: Apply consistent, premium UI and design-token usage when creating or editing SwiftUI views, forms, or styling for Connect Reminder.
---

# UI Design (Connect Reminder)

Apply when adding or changing UI so output is consistent, highly-aesthetic, responsive, and uses the project’s SwiftUI styling conventions.

## 1. Use design variables, not raw hex colors

- **Brand Colors:** Use the brand gradient/color depending on context (e.g. blue/purple gradient for primary elements).
- **Surfaces:** Use thin translucent white backgrounds with rounded capsules (e.g. `Color.white.opacity(0.02)` with thin borders).
- **Text:** Primary text should be white `.white`, secondary text should be gray `.gray` or with `.opacity(0.6)`. Use rounded systems fonts for a clean, premium aesthetic.

## 2. Glassmorphism guidelines
Use custom capsule or rounded rectangle overlays to keep panels looking modern and floating:
- Card panels:
  ```swift
  .background(
      RoundedRectangle(cornerRadius: 24)
          .fill(Color.white.opacity(0.02))
          .overlay(
              RoundedRectangle(cornerRadius: 24)
                  .stroke(Color.white.opacity(0.05), lineWidth: 1)
          )
  )
  ```

## 3. Responsive layout
- **Safe Area:** Keep interactive elements inside safe areas but extend main background canvas to ignore safe area bounds.
- **Touch Targets:** Make interactive buttons (such as "Bắt đầu ngay" or adding contacts) take full width with comfortable padding (e.g. `.frame(maxWidth: .infinity)` and `.padding()`).

## 4. Animations guidelines
Always wire SwiftUI views to animate states:
- **Button Interactions:** Animate scale values on press using `withAnimation(.spring(response: 0.25, dampingFraction: 0.6))`.
- **Transitions:** Smooth fade and slide transitions for routing views (e.g. onboarding to main dashboard).
- **Feedback:** Play programmatic sounds when actions are executed (click or success).
