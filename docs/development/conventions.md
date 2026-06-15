# Code and UI Conventions (conventions.md)

This document establishes the Swift coding standards, SwiftUI styling rules, and asset management protocols to maintain premium, smooth mobile interfaces in the **Connect Reminder** application.

---

## 1. SwiftUI Animation Structure

We utilize SwiftUI's spring physics and EaseInOut animations to model interactive feedback within the application:

- **Transition and Visibility:** Use `.animation(.easeInOut(duration: 0.3), value: ...)` for view transitions or component appearances.
- **Button Press & Haptics:** Use `.spring(response: 0.25, dampingFraction: 0.6)` on button taps to produce tactile, natural mechanical feedback.

---

## 2. Glassmorphism & Styling (Colors & Styling)

The application aims for a premium and vivid dark aesthetic, creating a modern and high-end feel.

### Background Theme:
- **Celestial Dark Theme:** Deep space gradients blending dark midnight blues and blacks to elevate the Glassmorphism cards.
  - Primary Background: `LinearGradient(colors: [Color(red: 0.04, green: 0.06, blue: 0.12), Color(red: 0.02, green: 0.02, blue: 0.04)], startPoint: .topLeading, endPoint: .bottomTrailing)`.

### iOS Glassmorphism Formula:
Use thin semi-transparent white overlays on top of the dark backgrounds, combined with rounded corners and thin borders:
```swift
VStack {
    // Card contents
}
.padding(20)
.background(
    RoundedRectangle(cornerRadius: 18)
        .fill(Color.white.opacity(0.02)) // Thin glass overlay
        .background(.ultraThinMaterial)
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.white.opacity(0.08), lineWidth: 1) // Reflection border
        )
)
```

### Brand Accent Colors:
- **Aurora Teal:** `Color(red: 0.05, green: 0.58, blue: 0.53)` (`#0D9488`).
- **Star Amber:** `Color(red: 0.96, green: 0.62, blue: 0.04)` (`#F59E0B`).
- **Stardust Indigo:** `Color(red: 0.39, green: 0.4, blue: 0.95)` (`#6366F1`).
- **Active Gradient:** Transitioning from Teal to Amber: `LinearGradient(colors: [teal, amber], startPoint: .leading, endPoint: .trailing)`.

---

## 3. Xcode Asset Guidelines

All assets and static icons must be managed centrally within the Xcode Asset Catalog at [ConnectReminder/Assets.xcassets](file:///Users/cation/connect-reminder/ConnectReminder/Assets.xcassets):

1. **SF Symbols:** Prioritize native Apple SF Symbols for interface controls.
2. **Custom Images:** Must be clean, transparent PNG files with precise alpha borders to avoid pixelation or jagged edges on dark backgrounds.
3. **App Icon:** Configured using a single universal 1024x1024px PNG image named `icon-1024.png` placed in `AppIcon.appiconset`.

---

## 4. Layout & Tap Targets (Mobile-first)

Ensure the layout adapts cleanly to all iPhone sizes from mini to Pro Max:

- **Safe Area:** Always use `.ignoresSafeArea()` for main background colors, while keeping content within the Safe Area to prevent dynamic island or home bar overlap.
- **Tap Targets:** Interactive buttons must have a minimum size of **44x44pt** (e.g. via `.frame(width: 44, height: 44)`) and adequate padding to ensure comfortable finger taps.
- **Keyboard Handling:** Apply correct keyboard layouts (e.g., `.keyboardType(.phonePad)` for phone numbers) and dismiss the keyboard when tapping outside or saving.

---

## 5. Naming & Directory Conventions

To keep the project organized and compatible with XcodeGen auto-generation:

1. **Directory Structure:**
   - **`ConnectReminder/`**: Primary application targets.
   - **`ConnectReminder/Views/`**: All SwiftUI View files. Separate complex sheets or subviews into their own files.
   - **`ConnectReminder/Assets.xcassets/`**: Central asset catalog.
   - **`ConnectReminderTests/`**: Swift Testing unit tests target.
2. **File Naming Rules:**
   - SwiftUI View files must end with the suffix `View.swift` (e.g., `OnboardingView.swift`, `MainDashboardView.swift`).
   - The central state file is `AppState.swift`.
   - Domain structs and model definitions reside in `Models.swift`.
3. **Variable and Class Naming:**
   - Classes, Structs, Protocols, and Enums use **PascalCase** (e.g., `AppState`, `Contact`).
   - Variables, properties, and methods use **camelCase** (e.g., `intervalDays`, `lastConnectedDate`, `addContact()`).

---

## 6. Swift & SwiftUI Code Conventions

1. **Explicit State Management:**
   - Use `@State` for transient, view-local properties (e.g., sheet visibility, keyboard state).
   - Use `@Observable AppState` as the global source of truth, isolated to `@MainActor` to prevent concurrency issues.
   - Use `@Bindable` when creating two-way bindings to properties on `@Observable` instances.
2. **Value vs Reference Types:**
   - Always model data records with immutable `struct` conforming to `Codable` (e.g., `Contact`).
   - Use `@Observable` classes for business logic, mutations, and store management.
3. **Swift Concurrency:**
   - Favor `async/await` and `Task` over traditional closure-based callbacks.
   - Classes and methods that modify UI properties (like `AppState`) must be annotated with `@MainActor`.
   - Unit test suites that initialize or access `@MainActor` state must themselves be annotated with `@MainActor`.
4. **Language Standards:**
   - Classes, variables, comments, and Git commits must be written in **English**.
   - User-facing UI strings (Labels, Placeholders, Alerts) are localized in English.

---

## 7. Programmatic Sound Synthesis

To prevent muted audio bugs on the Simulator and eliminate heavy static assets:

1. **Audio Engine:** direct WAV PCM synthesis (16-bit mono 22050Hz) initialized in RAM, utilizing `AVAudioPlayer` to ensure 100% reliability on both Simulators and real devices. Managed at [SoundManager.swift](file:///Users/cation/connect-reminder/ConnectReminder/SoundManager.swift).
2. **Audio Session:** Set `AVAudioSession` category to `.ambient` to respect hardware mute switches and avoid interrupting background music players (e.g., Spotify).
3. **Sound Wave Formulas:**
   - **Click (UI Button tap):** Tactile wood-block sound (0.04s, 550Hz -> 450Hz) using immediate pluck decay.
   - **Success (Action complete):** Kalimba/music-box arpeggio (C5 -> E5 -> G5, 0.45s) using harmonic physical decay.
4. **Invocation:** Call `.play()` on `SoundEffect` enum cases from views or triggers.

---

## 8. Minimal Text & Instruction Convention

To maintain a clean, luxurious interface, the project adheres to the "Minimalist Text" paradigm:

1. **No static instructional text:** Avoid text instructions on the main screen (e.g., "Tap here to..."). User navigation should be intuitive.
2. **Icon-first UI:** Prioritize recognizable SF Symbols or Emojis. Use small font sizes (8-10pt) and high opacity (0.6) for secondary labels placed directly below icons.

