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
    var intervalDays: Int       // Reminder frequency (days)
    var lastConnectedDate: Date // Last connection timestamp
}
```

---

## 3. Global AppState Fields

### AppState Properties

| Variable | Type | Default Value | Description |
|----------|------|---------------|-------------|
| `userSelected` | `Bool` | `false` | Tracks whether onboarding setup has been completed. |
| `userName` | `String` | `""` | User's name. |
| `contacts` | `[Contact]` | `[]` | List of all registered contacts. |

---

## 3.5. Input Validation & Hardening

To ensure data integrity and prevent UI breakages or runtime crashes:
*   **String Length Validation:** User and contact names are limited to **20 characters** via `.onChange` blocks.
*   **Integer Overflow Prevention:** Numerical inputs (intervals) are checked and bounded to prevent overflow on casting.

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
func addContact(name: String, email: String?, phone: String?, intervalDays: Int)
```

#### `resetApp`
Wipes all local state data and resets application to onboarding:
```swift
func resetApp()
```
