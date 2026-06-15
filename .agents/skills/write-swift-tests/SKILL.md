---
name: write-swift-tests
description: Add or extend Swift unit tests for the iOS app. Use when the user asks to write unit tests, add tests for a model/state, or test business logic.
---

# Writing Swift Unit Tests

Follow these standards to write clear, robust Swift unit tests. We prefer the modern **Swift Testing** framework (introduced in iOS 18 / Swift 6), falling back to `XCTest` if maintaining legacy test targets.

## 1. Framework Preferences

*   **Swift Testing (Preferred):** Use `import Testing` for new test files. Leverage `@Suite` and `@Test` macros.
*   **XCTest (Legacy):** Use `import XCTest` only when inheriting or extending `XCTestCase` classes.
*   **Assertion Syntax:**
    *   Swift Testing: Use `#expect(...)` or `#require(...)` (if execution must stop on failure).
    *   XCTest: Use `XCTAssertEqual`, `XCTAssertTrue`, etc.

## 2. Test Structure

Always follow the **Arrange-Act-Assert (AAA)** pattern:
1.  **Arrange:** Setup the test parameters, dependencies, and initial `AppState`.
2.  **Act:** Execute the target function under test (e.g., `state.deposit(amount: 50000, notes: "Carrot")`).
3.  **Assert:** Expect/require specific results (e.g., `#expect(state.goalCurrentValue == 50000)`).

```swift
import Testing
@testable import ConnectReminder

@Suite("AppState Contact Tests")
struct AppStateContactTests {
    
    @Test("Adding contact increases count and sets defaults")
    func testAddContactSuccess() async {
        // 1. Arrange
        let state = AppState()
        
        // 2. Act
        state.addContact(name: "Nguyen Van A", email: "a@example.com", phone: "0900000000", intervalDays: 7)
        
        // 3. Assert
        #expect(state.contacts.count == 1)
        #expect(state.contacts.first?.name == "Nguyen Van A")
        #expect(state.contacts.first?.intervalDays == 7)
    }
}
```

## 3. Workflow for Agents

1.  **Understand Behavior:** Determine what inputs and edge cases need testing (e.g., negative intervals, name character limits).
2.  **Verify XcodeGen Link:** Ensure the test file is placed inside the test target directory (e.g., `ConnectReminderUITests/` or a unit test folder) and verified in `project.yml`.
3.  **Iterative Drafting:** Draft test cases one by one. Do not write dummy tests.
4.  **Verification:** Ask the user to run tests via Xcode command runner or run:
    ```bash
    xcodebuild -project ConnectReminder.xcodeproj -scheme ConnectReminder -sdk iphonesimulator test
    ```
