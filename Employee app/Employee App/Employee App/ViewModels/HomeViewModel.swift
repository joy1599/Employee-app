//
//  HomeViewModel.swift
//  Employee App
//
//  Created by Joy Prasanna on 04/06/26.
//

import Foundation
import SwiftUI
import Combine

final class HomeViewModel: ObservableObject {

    @Published var currentUser: User?

    private let userSession = UserSession.shared

    init() {
        currentUser = userSession.currentUser
    }

    var isManager: Bool {
        currentUser?.role == .manager
    }

    var welcomeName: String {
        currentUser?.fullName ?? "User"
    }
}
