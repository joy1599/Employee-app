import Foundation
import Security

final class KeychainService {
    static let shared = KeychainService()
    private init() {}

    @discardableResult
    func save(password: String, for account: String, service: String = Bundle.main.bundleIdentifier ?? "EmployeeApp") -> Bool {
        let passwordData = Data(password.utf8)

        // Delete any existing item first
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
        SecItemDelete(query as CFDictionary)

        // Add new item
        var attributes: [String: Any] = query
        attributes[kSecValueData as String] = passwordData
        attributes[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlock

        let status = SecItemAdd(attributes as CFDictionary, nil)
        return status == errSecSuccess
    }

    func password(for account: String, service: String = Bundle.main.bundleIdentifier ?? "EmployeeApp") -> String? {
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
        return String(data: data, encoding: .utf8)
    }

    @discardableResult
    func deletePassword(for account: String, service: String = Bundle.main.bundleIdentifier ?? "EmployeeApp") -> Bool {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
        let status = SecItemDelete(query as CFDictionary)
        return status == errSecSuccess
    }
}
