import Foundation
import SwiftData

@Model
final class DevUser {
    @Attribute(.unique) var email: String
    var fullName: String
    var role: String
    var signupDate: Date

    init(fullName: String, email: String, role: String, signupDate: Date = .now) {
        self.fullName = fullName
        self.email = email.lowercased()
        self.role = role
        self.signupDate = signupDate
    }
}
