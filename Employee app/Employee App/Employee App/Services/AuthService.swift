import Foundation

struct AuthUserInfo {
    let fullName: String
    let email: String
    let roleRaw: String
    let signupDate: Date
}

protocol AuthServiceProtocol {
    func login(email: String, password: String, rememberMe: Bool) -> Result<AuthUserInfo, AuthError>
}

enum AuthError: Error, Equatable {
    case invalidCredentials
}

enum AuthService {
    // Swap this to a real implementation later
    static var shared: AuthServiceProtocol = DevAuthService()
}

