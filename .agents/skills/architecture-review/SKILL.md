---
name: architecture-review
description: Review proposed or existing system architecture (boundaries, state flows, state persistence, layout hierarchy). Use when the user asks for an architecture review or diagram critique.
---

# System architecture review

Evaluate the architecture against client-side boundaries, Swift `@Observable` state flows, local storage constraints (`UserDefaults`), and target deployment setups.

## 1. Boundaries and responsibilities
- **Observable Store vs View-Local State**: Keep global persistent stats (pet level, XP, goals, logs) in `AppState`; keep transient animations, toggle triggers, and visual sheet presentation states in view-local `@State`.
- **Offline First**: All operations must resolve client-side without relying on external network dependencies.

## 2. Data and consistency
- **Store Schema Alignment**: Ensure new properties added to the state are defined in `PersistedState` and documented in `docs/schema/state-schema.md`.
- **Local Storage Sizing**: Keep log entries and history clean and bounded. Avoid storing raw images or large structures in `UserDefaults` (limit to metadata and stats).

## 3. Reliability and ops
- **XcodeGen and Targets**: Ensure any new file addition is represented in `project.yml` so that XcodeGen can link target code sources properly.
- **Performance**: Optimize custom SwiftUI views and loops to prevent CPU spikes or main-thread blockages on iOS devices.

## 4. Output format
1. **Summary** (2–4 sentences): verdict on design fit.
2. **Risks / gaps** — grouped by severity (Blocker / High / Medium / Low).
3. **Recommendations** — concrete next steps.
