# Completed Tasks

The following tasks have been fully implemented, hardened, and verified in this session:

- **Urgency Decay Logic**: Implemented the three-tier time-decay status calculations (`.safe`, `.warning`, `.overdue`) on the `Contact` model in `Models.swift`.
- **Check-in History Tracking**: Added the `connectionHistory: [Date]` list property on `Contact` to track past check-ins.
- **Local Push Notifications**: Created `NotificationManager.swift` to handle request permissions and schedule/cancel local reminders on intervals. Corrected to avoid past scheduling.
- **Single-Screen Navigation**: Replaced the bottom `TabView` in `MainDashboardView.swift` with a unified celestial dashboard with top sheet controls and a bottom-right FAB.
- **Visual Makeover**: Applied the "Celestial Hearth" dark-mode glassmorphism styling to Onboarding, Dashboard, Add Connection, Detail Sheet, Profile, and Settings screens.
- **Sound Preferences**: Integrated synthesized click and success sound effects, and added a mute toggle in Settings.
- **Swift Concurrency**: Marked the `AppState` class as `@MainActor` and isolated unit tests to the Main Actor.
- **Accessibility & Tap Targets**: Adjusted top bar buttons and list checkmark buttons to meet the 44pt tap target minimum constraint.
- **Unit Testing**: Created the `ConnectReminderTests` test target and verified all test cases pass.
