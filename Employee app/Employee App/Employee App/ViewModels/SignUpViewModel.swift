//
//  SignUpViewModel.swift
//  Employee App
//
//  Created by Joy Prasanna on 04/06/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class SignUpViewModel: ObservableObject {

    @Published var fullName = ""
    @Published var email = ""
    @Published var password = ""
    @Published var confirmPassword = ""

    @Published var selectedRole: UserRole = .employee

    @Published var fullNameError = ""
    @Published var emailError = ""
    @Published var passwordError = ""
    @Published var confirmPasswordError = ""

    @Published var showSuccessAlert = false
    @Published var navigateToLogin = false

    private let userSession = UserSession.shared

    var isFormValid: Bool {

        !fullName.isEmpty &&
        !email.isEmpty &&
        !password.isEmpty &&
        !confirmPassword.isEmpty &&
        fullNameError.isEmpty &&
        emailError.isEmpty &&
        passwordError.isEmpty &&
        confirmPasswordError.isEmpty
    }

    func validateFullName() {
        fullNameError =
            ValidationHelper.validateFullName(fullName)
    }

    func validateEmail() {
        emailError =
            ValidationHelper.validateEmail(email)
    }

    func validatePassword() {

        passwordError =
            ValidationHelper.validateStrongPassword(password)

        validateConfirmPassword()
    }

    func validateConfirmPassword() {

        confirmPasswordError =
            ValidationHelper.validateConfirmPassword(
                confirmPassword,
                password: password
            )
    }

    func signUp() {

        let user = User(
            fullName: fullName,
            email: email.lowercased(),
            role: selectedRole,
            signupDate: Date()
        )

        userSession.saveUserAccount(user)

        _ = CredentialsStore.savePassword(
            password,
            for: email
        )

        showSuccessAlert = true
    }

    func navigateBackToLogin() {
        navigateToLogin = true
    }
}
