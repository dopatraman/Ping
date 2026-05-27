import Foundation

/// Where the signed-in email lives. The protocol is the seam so tests can use an
/// in-memory fake instead of real `UserDefaults`.
protocol SessionStore {
    var email: String? { get }
    func save(_ email: String)
    func clear()
}

/// Persists the signed-in email in `UserDefaults` (Slice 2 — local only).
final class UserDefaultsSessionStore: SessionStore {
    private let defaults: UserDefaults
    private let key = "ping.session.email"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    var email: String? { defaults.string(forKey: key) }
    func save(_ email: String) { defaults.set(email, forKey: key) }
    func clear() { defaults.removeObject(forKey: key) }
}
