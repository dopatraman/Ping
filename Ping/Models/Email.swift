import Foundation

/// Email normalization + lightweight validation. Identity in Ping is just an
/// email, so we trim/lowercase it and do a basic shape check.
enum Email {
    static func normalized(_ raw: String) -> String {
        raw.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    static func isValid(_ raw: String) -> Bool {
        let email = normalized(raw)
        return email.range(of: #"^[^@\s]+@[^@\s]+\.[^@\s]+$"#,
                           options: .regularExpression) != nil
    }

    static func normalizedIfValid(_ raw: String) -> String? {
        isValid(raw) ? normalized(raw) : nil
    }
}
