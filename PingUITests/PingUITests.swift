import XCTest

final class PingUITests: XCTestCase {
    override func setUp() {
        continueAfterFailure = false
    }

    func testTapShowsSentThenClears() {
        let app = XCUIApplication()
        app.launch()

        let button = app.buttons["pingButton"]
        XCTAssertTrue(button.waitForExistence(timeout: 10), "ping button should exist")

        button.tap()

        let sent = app.staticTexts["Ping sent…"]
        XCTAssertTrue(sent.waitForExistence(timeout: 3), "should show 'Ping sent…' after tap")

        // It is transient and returns to the idle prompt.
        let idle = app.staticTexts["Tap to ping"]
        XCTAssertTrue(idle.waitForExistence(timeout: 4), "should reset to 'Tap to ping'")
    }
}
