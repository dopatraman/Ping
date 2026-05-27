import Testing
@testable import Ping

struct EmailTests {
    @Test func normalizeTrimsAndLowercases() {
        #expect(Email.normalized("  Foo@Bar.COM \n") == "foo@bar.com")
    }

    @Test func acceptsValidEmails() {
        #expect(Email.isValid("a@b.com"))
        #expect(Email.isValid("  Foo@Bar.COM "))   // trimmed before validating
        #expect(Email.isValid("first.last@sub.domain.io"))
    }

    @Test func rejectsInvalidEmails() {
        #expect(!Email.isValid("notanemail"))
        #expect(!Email.isValid("a@b"))            // no TLD
        #expect(!Email.isValid(""))
        #expect(!Email.isValid("a b@c.com"))      // whitespace inside
    }

    @Test func normalizedIfValid() {
        #expect(Email.normalizedIfValid("  A@B.io ") == "a@b.io")
        #expect(Email.normalizedIfValid("nope") == nil)
    }
}
