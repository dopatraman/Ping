import Testing
@testable import Ping

@MainActor
struct MainViewModelTests {
    @Test func tapEntersSending() {
        let model = MainViewModel(resetDelay: .milliseconds(20))
        model.tap()
        #expect(model.status == .sending)
    }

    @Test func tapResetsToIdleAfterDelay() async throws {
        let model = MainViewModel(resetDelay: .milliseconds(20))
        model.tap()
        try await Task.sleep(for: .milliseconds(120))
        #expect(model.status == .idle)
    }

    @Test func tapIgnoredWhileAlreadySending() {
        let model = MainViewModel(resetDelay: .seconds(5))
        model.tap()
        model.tap()
        #expect(model.status == .sending)
    }
}
