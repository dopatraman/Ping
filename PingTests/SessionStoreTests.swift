import Foundation
import Testing
@testable import Ping

struct SessionStoreTests {
    /// A throwaway UserDefaults suite so tests don't touch real app state.
    private func ephemeralStore() -> UserDefaultsSessionStore {
        let defaults = UserDefaults(suiteName: "ping.tests.\(UUID().uuidString)")!
        return UserDefaultsSessionStore(defaults: defaults)
    }

    @Test func startsEmpty() {
        #expect(ephemeralStore().email == nil)
    }

    @Test func savesAndReadsBack() {
        let store = ephemeralStore()
        store.save("a@b.com")
        #expect(store.email == "a@b.com")
    }

    @Test func clearRemoves() {
        let store = ephemeralStore()
        store.save("a@b.com")
        store.clear()
        #expect(store.email == nil)
    }
}
