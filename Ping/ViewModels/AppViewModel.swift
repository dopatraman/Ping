import Foundation

enum AppRoute: Equatable {
    case login
    case main
}

/// Top-level router: decides whether to show the email-entry screen or the main
/// screen, based on whether an email is already stored. Depends only on the
/// `SessionStore` protocol so it unit-tests without `UserDefaults`.
@MainActor
final class AppViewModel: ObservableObject {
    @Published private(set) var route: AppRoute = .login
    @Published private(set) var email: String?

    private let session: SessionStore

    init(session: SessionStore) {
        self.session = session
        let stored = session.email
        self.email = stored
        self.route = stored == nil ? .login : .main
    }

    /// Returns false (and changes nothing) if the email is invalid.
    @discardableResult
    func logIn(rawEmail: String) -> Bool {
        guard let normalized = Email.normalizedIfValid(rawEmail) else { return false }
        session.save(normalized)
        email = normalized
        route = .main
        return true
    }

    func signOut() {
        session.clear()
        email = nil
        route = .login
    }
}
