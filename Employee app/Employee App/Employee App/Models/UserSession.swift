//
//  UserSession.swift
//  Employee App
//
//  Created by Joy Prasanna on 02/06/26.
//

import Foundation
import Combine

enum UserRole: String, Codable {
    case employee = "employee"
    case manager = "manager"
}

struct User: Codable {
    let fullName: String
    let email: String
    let role: UserRole
    let signupDate: Date
}

class UserSession:ObservableObject {
    static let shared = UserSession()
    
    @Published var currentUser: User?
    @Published var isLoggedIn: Bool = false
    
    private let userDefaults = UserDefaults.standard
    private let userKey = "currentUser"
    private let usersKey = "usersByEmail"
    
    init() {
        loadUser()
    }
    
    func saveUser(_ user: User) {
        currentUser = user
        isLoggedIn = true
        if let encoded = try? JSONEncoder().encode(user) {
            userDefaults.set(encoded, forKey: userKey)
        }
    }
    
    func loadUser() {
        if let savedData = userDefaults.data(forKey: userKey),
           let decoded = try? JSONDecoder().decode(User.self, from: savedData) {
            currentUser = decoded
            isLoggedIn = true
        }
    }
    
    // MARK: - Multiple Accounts Support
    private func loadAllUsers() -> [String: User] {
        if let data = userDefaults.data(forKey: usersKey),
           let decoded = try? JSONDecoder().decode([String: User].self, from: data) {
            return decoded
        }
        return [:]
    }

    private func saveAllUsers(_ users: [String: User]) {
        if let encoded = try? JSONEncoder().encode(users) {
            userDefaults.set(encoded, forKey: usersKey)
        }
    }

    /// Save/update an account for the given email and also set it as currentUser
    func saveUserAccount(_ user: User) {
        var users = loadAllUsers()
        users[user.email.lowercased()] = user
        saveAllUsers(users)
        saveUser(user)
    }

    /// Fetch a stored account by email (case-insensitive)
    func user(for email: String) -> User? {
        let users = loadAllUsers()
        return users[email.lowercased()]
    }

    /// Set the current user from a stored email
    func setCurrentUser(email: String) {
        if let u = user(for: email) {
            saveUser(u)
        }
    }
    
    func logout() {
        currentUser = nil
        isLoggedIn = false
        userDefaults.removeObject(forKey: userKey)
    }
}
