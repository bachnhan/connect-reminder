import XCTest

final class ConnectReminderUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testAppLaunch() throws {
        let app = XCUIApplication()
        app.launch()
        
        XCTAssertNotNil(app)
    }
}
