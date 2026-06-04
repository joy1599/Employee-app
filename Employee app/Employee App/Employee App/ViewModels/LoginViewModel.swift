//
//  LoginViewModel.swift
//  Employee App
//
//  Created by Joy Prasanna on 04/06/26.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class LoginViewModel: ObservableObject {

    @Published var email = ""
    @Published var password = ""
    @Published var rememberMe = true

    @Published var emailError = ""
    @Published var passwordError = ""
    @Published var navigateToHome = false

    private let userSession = UserSession.shared

    var isFormValid: Bool {
        !email.isEmpty &&
        !password.isEmpty &&
        emailError.isEmpty &&
        passwordError.isEmpty
    }

    func validateEmail() {
        emailError = ValidationHelper.validateEmail(email)
    }

    func validatePassword() {
        passwordError = ValidationHelper.validatePassword(password)
    }

    func loadSavedCredentials() {

        if let current = userSession.currentUser {

            email = current.email

            if let savedPassword =
                CredentialsStore.readPassword(for: current.email) {

                password = savedPassword
            }

        } else if let firstUser =
                    SwiftDataStore.shared.allUsers().first {

            email = firstUser.email

            if let savedPassword =
                CredentialsStore.readPassword(for: firstUser.email) {

                password = savedPassword
            }
        }
    }

    func login() {

        guard isFormValid else { return }

        let result = AuthService.shared.login(
            email: email,
            password: password,
            rememberMe: rememberMe
        )

        switch result {

        case .success(let info):

            let role: UserRole =
                info.roleRaw == "manager"
                ? .manager
                : .employee

            let user = User(
                fullName: info.fullName,
                email: info.email,
                role: role,
                signupDate: info.signupDate
            )

            userSession.saveUser(user)

            navigateToHome = true

        case .failure:

            passwordError = "Invalid email or password"
        }
    }
}
