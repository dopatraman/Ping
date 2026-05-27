import XCTest

final class PingUITests: XCTestCase {
    override func setUp() {
        continueAfterFailure = false
    }

    /// Seeded past the login gate, the hero button works as in Slice 1.
    func testTapShowsSentThenClears() {
        let app = XCUIApplication()
        app.launchArguments += ["-uitest-email", "tester@ping.app"]
        app.launch()

        let button = app.buttons["pingButton"]
        XCTAssertTrue(button.waitForExistence(timeout: 10), "ping button should exist")

        button.tap()

        let sent = app.staticTexts["Ping sent…"]
        XCTAssertTrue(sent.waitForExistence(timeout: 3), "should show 'Ping sent…' after tap")

        let idle = app.staticTexts["Tap to ping"]
        XCTAssertTrue(idle.waitForExistence(timeout: 4), "should reset to 'Tap to ping'")
    }

    /// First launch shows the login screen; after entering an email we land on
    /// the button, and a relaunch goes straight there (entered only once).
    func testLoginThenPersistsAcrossRelaunch() {
        let app = XCUIApplication()
        app.launchArguments += ["-uitest-reset"]
        app.launch()

        let field = app.textFields["emailField"]
        XCTAssertTrue(field.waitForExistence(timeout: 10), "login should show on first launch")
        field.tap()
        field.typeText("tester@ping.app")
        app.buttons["continueButton"].tap()

        XCTAssertTrue(app.buttons["pingButton"].waitForExistence(timeout: 5),
                      "should land on the main screen after login")

        // Relaunch WITHOUT reset → straight to the button, no login.
        app.terminate()
        let relaunch = XCUIApplication()
        relaunch.launch()
        XCTAssertTrue(relaunch.buttons["pingButton"].waitForExistence(timeout: 10),
                      "relaunch should skip login")
        XCTAssertFalse(relaunch.textFields["emailField"].exists,
                       "login should not reappear")
    }

    /// The hidden change-email affordance returns to the login screen.
    func testChangeEmailReturnsToLogin() {
        let app = XCUIApplication()
        app.launchArguments += ["-uitest-email", "tester@ping.app"]
        app.launch()

        XCTAssertTrue(app.buttons["pingButton"].waitForExistence(timeout: 10))
        app.buttons["changeEmailButton"].tap()
        XCTAssertTrue(app.textFields["emailField"].waitForExistence(timeout: 5),
                      "change-email should return to login")
    }
}
