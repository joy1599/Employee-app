import SwiftUI

struct LoginView: View {

    @StateObject private var viewModel = LoginViewModel()

    @State private var isPasswordVisible = false

    var body: some View {

        NavigationStack {

            VStack(spacing: 20) {

                VStack(spacing: 40) {

                    VStack(spacing: 8) {

                        Text("Login")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(
                                Color(
                                    red: 0.44,
                                    green: 0.15,
                                    blue: 0.63
                                )
                            )
                            .frame(
                                maxWidth: .infinity,
                                alignment: .center
                            )
                            .padding(.top, 50)
                    }
                    .padding(.horizontal, 20)

                    VStack(spacing: 20) {

                        // MARK: Email

                        VStack(
                            alignment: .leading,
                            spacing: 8
                        ) {

                            Text("Email Address")
                                .font(
                                    .system(
                                        size: 14,
                                        weight: .semibold
                                    )
                                )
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
                                RoundedRectangle(
                                    cornerRadius: 12
                                )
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

                        VStack(
                            alignment: .leading,
                            spacing: 8
                        ) {

                            Text("Password")
                                .font(
                                    .system(
                                        size: 14,
                                        weight: .semibold
                                    )
                                )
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
                                RoundedRectangle(
                                    cornerRadius: 12
                                )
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

                        Toggle(
                            "Remember me",
                            isOn: $viewModel.rememberMe
                        )
                        .tint(
                            Color(
                                red: 0.44,
                                green: 0.15,
                                blue: 0.63
                            )
                        )
                    }
                    .padding(.horizontal, 20)

                    Spacer()
                }
                .onAppear {
                    viewModel.loadSavedCredentials()
                }

                // MARK: Login Button

                Button {

                    viewModel.login()

                } label: {

                    Text("Login")
                        .font(
                            .system(
                                size: 18,
                                weight: .semibold
                            )
                        )
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(
                            LinearGradient(
                                gradient: Gradient(
                                    colors: viewModel.isFormValid
                                    ? [
                                        Color(
                                            red: 0.44,
                                            green: 0.15,
                                            blue: 0.40
                                        ),
                                        Color(
                                            red: 0.70,
                                            green: 0.20,
                                            blue: 0.70
                                        )
                                    ]
                                    : [
                                        Color(
                                            red: 0.44,
                                            green: 0.15,
                                            blue: 0.40
                                        ).opacity(0.5),
                                        Color(
                                            red: 0.70,
                                            green: 0.20,
                                            blue: 0.70
                                        ).opacity(0.5)
                                    ]
                                ),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .foregroundColor(.white)
                        .cornerRadius(15)
                }
                .disabled(!viewModel.isFormValid)
                .padding(.horizontal, 20)

                NavigationLink(
                    destination: MainTabView(),
                    isActive: $viewModel.navigateToHome
                ) {
                    EmptyView()
                }

                // MARK: Sign Up

                HStack(spacing: 4) {

                    Text("Don't have an account?")
                        .foregroundColor(.black)

                    NavigationLink(
                        destination: SignUpView()
                    ) {

                        Text("Sign Up")
                            .fontWeight(.semibold)
                            .foregroundColor(
                                Color(
                                    red: 0.44,
                                    green: 0.15,
                                    blue: 0.63
                                )
                            )
                    }
                }
                .padding(.bottom, 20)
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    LoginView()
}
