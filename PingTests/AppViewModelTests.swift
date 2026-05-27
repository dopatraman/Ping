import Testing
@testable import Ping

@MainActor
struct AppViewModelTests {
    /// In-memory fake of the SessionStore seam.
    final class InMemorySessionStore: SessionStore {
        private(set) var stored: String?
        init(_ initial: String? = nil) { stored = initial }
        var email: String? { stored }
        func save(_ email: String) { stored = email }
        func clear() { stored = nil }
    }

    @Test func routesToLoginWhenNoEmail() {
        let vm = AppViewModel(session: InMemorySessionStore())
        #expect(vm.route == .login)
        #expect(vm.email == nil)
    }

    @Test func routesToMainWhenEmailPresent() {
        let vm = AppViewModel(session: InMemorySessionStore("a@b.com"))
        #expect(vm.route == .main)
        #expect(vm.email == "a@b.com")
    }

    @Test func logInNormalizesSavesAndRoutesToMain() {
        let store = InMemorySessionStore()
        let vm = AppViewModel(session: store)
        #expect(vm.logIn(rawEmail: "  Foo@Bar.COM ") == true)
        #expect(vm.route == .main)
        #expect(vm.email == "foo@bar.com")
        #expect(store.email == "foo@bar.com")
    }

    @Test func logInRejectsInvalidAndStaysOnLogin() {
        let store = InMemorySessionStore()
        let vm = AppViewModel(session: store)
        #expect(vm.logIn(rawEmail: "nope") == false)
        #expect(vm.route == .login)
        #expect(store.email == nil)
    }

    @Test func signOutClearsAndRoutesToLogin() {
        let store = InMemorySessionStore("a@b.com")
        let vm = AppViewModel(session: store)
        vm.signOut()
        #expect(vm.route == .login)
        #expect(vm.email == nil)
        #expect(store.email == nil)
    }
}
