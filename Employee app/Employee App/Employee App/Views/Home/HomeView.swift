//
//  HomeView.swift
//  Employee App
//
//  Created by Joy Prasanna on 02/06/26.
//

import SwiftUI

struct HomeView: View {

    @StateObject private var viewModel = HomeViewModel()

    var body: some View {

        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.white,
                    Color(red: 0.50, green: 0.0, blue: 0.50)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {

                    if viewModel.isManager {
                        ManagerHomeView()
                            .padding(.vertical, 40)
                    } else {
                        EmployeeHomeView()
                            .padding(.vertical, 40)
                    }

                    Spacer(minLength: 10)
                }
            }
        }
    }
}

// MARK: - Placeholder Destination Views

#Preview("Home – Employee") {
    let session = UserSession.shared
    session.currentUser = User(
        fullName: "Preview Employee",
        email: "employee@example.com",
        role: .employee,
        signupDate: Date()
    )
    return MainTabView()
}

#Preview("Home – Manager") {
    let session = UserSession.shared
    session.currentUser = User(
        fullName: "Preview Manager",
        email: "manager@example.com",
        role: .manager,
        signupDate: Date()
    )
    return MainTabView()
}
