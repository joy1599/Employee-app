import Foundation
import Security

enum CredentialsStore {
    private static let service = "com.employeeapp.credentials"

    @discardableResult
    static func savePassword(_ password: String, for email: String) -> Bool {
        let account = email.lowercased()
        let data = Data(password.utf8)
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: data
        ]
        // Remove any existing item for this email
        SecItemDelete(query as CFDictionary)
        // Add new
        let status = SecItemAdd(query as CFDictionary, nil)
        return status == errSecSuccess
    }

    static func readPassword(for email: String) -> String? {
        let account = email.lowercased()
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        guard status == errSecSuccess, let data = item as? Data else { return nil }
        return String(decoding: data, as: UTF8.self)
    }

    static func deletePassword(for email: String) {
        let account = email.lowercased()
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
        SecItemDelete(query as CFDictionary)
    }

    static func validate(email: String, password: String) -> Bool {
        guard let stored = readPassword(for: email) else { return false }
        return stored == password
    }
}
