import SwiftUI

struct SignUpView: View {

    @StateObject private var viewModel = SignUpViewModel()

    @State private var isPasswordVisible = false
    @State private var isConfirmPasswordVisible = false

    var body: some View {

        NavigationStack {

            VStack(spacing: 0) {

                NavigationLink(
                    destination: LoginView(),
                    isActive: $viewModel.navigateToLogin
                ) {
                    EmptyView()
                }

                ScrollView {

                    VStack(spacing: 24) {

                        // MARK: Title

                        Text("Create Account")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(
                                Color(
                                    red: 0.44,
                                    green: 0.15,
                                    blue: 0.63
                                )
                            )
                            .padding(.top, 40)

                        VStack(spacing: 16) {

                            // MARK: Full Name

                            VStack(alignment: .leading, spacing: 8) {

                                Text("Full Name")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(
                                        Color(
                                            red: 0.44,
                                            green: 0.15,
                                            blue: 0.63
                                        )
                                    )

                                TextField(
                                    "Enter your full name",
                                    text: $viewModel.fullName
                                )
                                .padding(14)
                                .background(Color.white)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(
                                            viewModel.fullNameError.isEmpty
                                            ? Color(
                                                red: 0.44,
                                                green: 0.15,
                                                blue: 0.63
                                            )
                                            : .red,
                                            lineWidth: 2
                                        )
                                )
                                .onChange(
                                    of: viewModel.fullName
                                ) { _ in
                                    viewModel.validateFullName()
                                }

                                if !viewModel.fullNameError.isEmpty {

                                    Text(viewModel.fullNameError)
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }

                            // MARK: Email

                            VStack(alignment: .leading, spacing: 8) {

                                Text("Email Address")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(
                                        Color(
                                            red: 0.44,
                                            green: 0.15,
                                            blue: 0.63
                                        )
                                    )

                                TextField(
                                    "Enter your email address",
                                    text: $viewModel.email
                                )
                                .padding(14)
                                .background(Color.white)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(
                                            viewModel.emailError.isEmpty
                                            ? Color(
                                                red: 0.44,
                                                green: 0.15,
                                                blue: 0.63
                                            )
                                            : .red,
                                            lineWidth: 2
                                        )
                                )
                                .onChange(
                                    of: viewModel.email
                                ) { _ in
                                    viewModel.validateEmail()
                                }

                                if !viewModel.emailError.isEmpty {

                                    Text(viewModel.emailError)
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }

                            // MARK: Password

                            VStack(alignment: .leading, spacing: 8) {

                                Text("Password")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(
                                        Color(
                                            red: 0.44,
                                            green: 0.15,
                                            blue: 0.63
                                        )
                                    )

                                HStack {

                                    if isPasswordVisible {

                                        TextField(
                                            "Enter Password",
                                            text: $viewModel.password
                                        )

                                    } else {

                                        SecureField(
                                            "Enter Password",
                                            text: $viewModel.password
                                        )
                                    }

                                    Button {
                                        isPasswordVisible.toggle()
                                    } label: {
                                        Image(
                                            systemName:
                                                isPasswordVisible
                                                ? "eye.slash"
                                                : "eye"
                                        )
                                        .foregroundColor(.gray)
                                    }
                                }
                                .padding(14)
                                .background(Color.white)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(
                                            viewModel.passwordError.isEmpty
                                            ? Color(
                                                red: 0.44,
                                                green: 0.15,
                                                blue: 0.63
                                            )
                                            : .red,
                                            lineWidth: 2
                                        )
                                )
                                .onChange(
                                    of: viewModel.password
                                ) { _ in
                                    viewModel.validatePassword()
                                }

                                if !viewModel.passwordError.isEmpty {

                                    Text(viewModel.passwordError)
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }

                            // MARK: Confirm Password

                            VStack(alignment: .leading, spacing: 8) {

                                Text("Confirm Password")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(
                                        Color(
                                            red: 0.44,
                                            green: 0.15,
                                            blue: 0.63
                                        )
                                    )

                                HStack {

                                    if isConfirmPasswordVisible {

                                        TextField(
                                            "Confirm Password",
                                            text: $viewModel.confirmPassword
                                        )

                                    } else {

                                        SecureField(
                                            "Confirm Password",
                                            text: $viewModel.confirmPassword
                                        )
                                    }

                                    Button {
                                        isConfirmPasswordVisible.toggle()
                                    } label: {
                                        Image(
                                            systemName:
                                                isConfirmPasswordVisible
                                                ? "eye.slash"
                                                : "eye"
                                        )
                                        .foregroundColor(.gray)
                                    }
                                }
                                .padding(14)
                                .background(Color.white)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(
                                            viewModel.confirmPasswordError.isEmpty
                                            ? Color(
                                                red: 0.44,
                                                green: 0.15,
                                                blue: 0.63
                                            )
                                            : .red,
                                            lineWidth: 2
                                        )
                                )
                                .onChange(
                                    of: viewModel.confirmPassword
                                ) { _ in
                                    viewModel.validateConfirmPassword()
                                }

                                if !viewModel.confirmPasswordError.isEmpty {

                                    Text(viewModel.confirmPasswordError)
                                        .font(.caption)
                                        .foregroundColor(.red)
                                }
                            }

                            // MARK: Role Selection

                            VStack(alignment: .leading, spacing: 12) {

                                Text("Select Your Role")
                                    .font(.system(size: 14, weight: .semibold))
                                                                            .foregroundColor(Color(red: 0.44, green: 0.15, blue: 0.63))
                                                                        

                                HStack(spacing: 12) {

                                    Button(action: {
                                        viewModel.selectedRole = .employee
                                    }) {
                                        VStack(spacing: 8) {

                                            Image(systemName: "person.fill")
                                                .font(.system(size: 24))

                                            Text("Employee")
                                                .font(.system(size: 14, weight: .semibold))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(16)
                                        .background(
                                            viewModel.selectedRole == .employee
                                            ? Color(red: 0.44, green: 0.15, blue: 0.63)
                                            : Color.white
                                        )
                                        .foregroundColor(
                                            viewModel.selectedRole == .employee
                                            ? .white
                                            : Color(red: 0.44, green: 0.15, blue: 0.63)
                                        )
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(
                                                    Color(red: 0.44, green: 0.15, blue: 0.63),
                                                    lineWidth: 2
                                                )
                                        )
                                        .cornerRadius(12)
                                    }
                                    Button(action: {
                                        viewModel.selectedRole = .manager
                                    }) {
                                        VStack(spacing: 8) {

                                            Image(systemName: "person.badge.key.fill")
                                                .font(.system(size: 24))

                                            Text("Manager")
                                                .font(.system(size: 14, weight: .semibold))
                                        }
                                        .frame(maxWidth: .infinity)
                                        .padding(16)
                                        .background(
                                            viewModel.selectedRole == .manager
                                            ? Color(red: 0.44, green: 0.15, blue: 0.63)
                                            : Color.white
                                        )
                                        .foregroundColor(
                                            viewModel.selectedRole == .manager
                                            ? .white
                                            : Color(red: 0.44, green: 0.15, blue: 0.63)
                                        )
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(
                                                    Color(red: 0.44, green: 0.15, blue: 0.63),
                                                    lineWidth: 2
                                                )
                                        )
                                        .cornerRadius(12)
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                }

                // MARK: Sign Up Button

                Button {

                    viewModel.signUp()

                } label: {

                    Text(
                        viewModel.selectedRole == .employee
                        ? "Sign Up as Employee"
                        : "Sign Up as Manager"
                    )
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        viewModel.isFormValid
                        ? Color.purple
                        : Color.gray.opacity(0.4)
                    )
                    .foregroundColor(.white)
                    .cornerRadius(14)
                }
                .disabled(!viewModel.isFormValid)
                .padding()

                HStack {

                    Text("Already have an account?")

                    NavigationLink(destination: LoginView()) {

                        Text("Sign In")
                            .fontWeight(.semibold)
                            .foregroundColor(.purple)
                    }
                }
                .padding(.bottom, 20)
            }
        }
        .alert(
            "Account created",
            isPresented: $viewModel.showSuccessAlert
        ) {

            Button("OK") {
                viewModel.navigateBackToLogin()
            }

        } message: {

            Text("Your account has been created successfully.")
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    SignUpView()
}
