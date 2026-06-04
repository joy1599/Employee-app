//
//  ValidationHelper.swift
//  Employee App
//
//  Created by Joy Prasanna on 02/06/26.
//

import Foundation

struct ValidationHelper {
    
    // MARK: - Email Validation
    static func validateEmail(_ email: String) -> String {
        if email.isEmpty {
            return "Email address is required"
        }
        let emailPattern = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let predicate = NSPredicate(format: "SELF MATCHES %@", emailPattern)
        if !predicate.evaluate(with: email) {
            return "Please enter a valid email address"
        }
        return ""
    }
    
    // MARK: - Password Validation (Login)
    static func validatePassword(_ password: String) -> String {
        if password.isEmpty {
            return "Password is required"
        }
        if password.count < 6 {
            return "Password must be at least 6 characters"
        }
        return ""
    }
    
    // MARK: - Password Validation (Sign Up - Stronger)
    static func validateStrongPassword(_ password: String) -> String {
        if password.isEmpty {
            return "Password is required"
        }
        if password.count < 6 {
            return "Password must be at least 6 characters"
        }
        if !password.contains(where: { $0.isUppercase }) {
            return "Password must contain an uppercase letter"
        }
        if !password.contains(where: { $0.isNumber }) {
            return "Password must contain a number"
        }
        return ""
    }
    
    // MARK: - Full Name Validation
    static func validateFullName(_ name: String) -> String {
        if name.isEmpty {
            return "Full name is required"
        }
        if name.count < 2 {
            return "Full name must be at least 2 characters"
        }
        return ""
    }
    
    // MARK: - Confirm Password Validation
    static func validateConfirmPassword(_ confirmPassword: String, password: String) -> String {
        if confirmPassword.isEmpty {
            return "Please confirm your password"
        }
        if confirmPassword != password {
            return "Passwords do not match"
        }
        return ""
    }
}
