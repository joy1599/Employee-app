import Foundation

enum DevCredentialsStore {
    // Seeded development passwords
    private static let seeded: [String: String] = [
        "m@example.com": "M12345",
        "e@example.com": "012345"
    ]

    /// Validate credentials for development.
    /// Rule:
    /// - If Keychain has a password for this email, require an exact match.
    /// - Else if a seeded password exists for this email, require it and then save to Keychain.
    /// - Else accept first entry and save to Keychain (for brand new emails during dev).
    static func validate(email: String, password: String) -> Bool {
        let emailLower = email.lowercased()

        if let stored = KeychainService.shared.password(for: emailLower) {
            return stored == password
        }

        if let seededPass = seeded[emailLower] {
            if password == seededPass {
                _ = KeychainService.shared.save(password: password, for: emailLower)
                return true
            } else {
                return false
            }
        }

        // Brand new email path (dev only): accept and save so future logins must match
        _ = KeychainService.shared.save(password: password, for: emailLower)
        return true
    }
}
