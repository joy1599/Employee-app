import Foundation

final class DevAuthService: AuthServiceProtocol {
    func login(email: String, password: String, rememberMe: Bool) -> Result<AuthUserInfo, AuthError> {
        let ok = DevCredentialsStore.validate(email: email, password: password)
        guard ok else { return .failure(.invalidCredentials) }

        // Keychain persistence according to rememberMe
        if rememberMe {
            _ = KeychainService.shared.save(password: password, for: email)
        } else {
            _ = KeychainService.shared.deletePassword(for: email)
        }

        // Ensure user exists in SwiftData
        let fullName = email.components(separatedBy: "@").first ?? "User"
        let roleRaw = (email.lowercased() == "m@example.com") ? "manager" : "employee"
        let signupDate = Date()
        SwiftDataStore.shared.upsertUser(fullName: fullName, email: email, role: roleRaw, signupDate: signupDate)

        let info = AuthUserInfo(fullName: fullName, email: email.lowercased(), roleRaw: roleRaw, signupDate: signupDate)
        return .success(info)
    }
}
