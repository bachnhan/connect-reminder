# State Schema & Persistence (state-schema.md)

This document details the state management structure in the **Connect Reminder** application, utilizing Swift 5.9+ native `@Observable` macro combined with offline data storage via iOS `UserDefaults`.

---

## 1. Storage & Restoration (Persistence)

- **State Manager:** [AppState.swift](file:///Users/cation/connect-reminder/ConnectReminder/AppState.swift)
- **UserDefaults Key:** `ConnectReminderState`
- **Mechanism:**
  - Any mutation to properties in `AppState` triggers `saveState()`.
  - `saveState()` encodes the `PersistedState` struct into JSON binary data via `JSONEncoder` and saves it to `UserDefaults.standard`.
  - Upon initialization (`init()`), `loadState()` reads the binary data from `UserDefaults`, decodes it via `JSONDecoder`, and restores the properties on `AppState`.

---

## 2. Basic Domain Models (Swift Models & Enums)

Models are defined in [Models.swift](file:///Users/cation/connect-reminder/ConnectReminder/Models.swift):

### `Contact` (Struct)
Defines contact information and reminder intervals:
```swift
struct Contact: Identifiable, Codable {
    var id = UUID()
    var name: String            // Contact name
    var email: String?          // Contact email
    var phone: String?          // Contact phone number
    var zalo: String?           // Contact Zalo username/phone
    var facebook: String?       // Contact Facebook profile URL/username
    var intervalDays: Int       // Reminder frequency (days)
    var lastConnectedDate: Date // Last connection timestamp
    var connectionHistory: [Date] // History log of check-in dates
}
```

---

## 3. Global AppState Fields
AppState is isolated to `@MainActor` to ensure concurrency safety.

### AppState Properties

| Variable | Type | Default Value | Description |
|----------|------|---------------|-------------|
| `userSelected` | `Bool` | `false` | Tracks whether onboarding setup has been completed. |
| `userName` | `String` | `""` | User's name. |
| `contacts` | `[Contact]` | `[]` | List of all registered contacts. |
| `isMuted` | `Bool` | `false` | Global sound effects preference toggle. |

---

## 3.5. Input Validation & Hardening

To ensure data integrity and prevent UI breakages or runtime crashes:
*   **String Length Validation:** User and contact names are limited to **20 characters** via `.onChange` blocks.
*   **Integer Overflow Prevention:** Numerical inputs (intervals) are checked and bounded to prevent overflow on casting.
*   **Tap Targets:** Minimum size of interactive controls is set to **44pt**.

---

## 4. Business Logic Functions

#### `selectUser`
Sets the username and completes onboarding:
```swift
func selectUser(name: String)
```

#### `addContact`
Registers a new contact reminder:
```swift
func addContact(name: String, email: String?, phone: String?, zalo: String?, facebook: String?, intervalDays: Int)
```

#### `markConnected`
Registers a check-in event, logging the date to history and resetting the timer:
```swift
func markConnected(contactId: UUID)
```

#### `updateContact`
Edits a contact's parameters and reschedules reminders:
```swift
func updateContact(contactId: UUID, name: String, email: String?, phone: String?, zalo: String?, facebook: String?, intervalDays: Int)
```

#### `deleteContact`
Removes a contact and cancels pending notifications:
```swift
func deleteContact(contactId: UUID)
```

#### `resetApp`
Wipes all local state data, resets settings, cancels all notifications, and resets application to onboarding:
```swift
func resetApp()
```
