//
//  Employee_AppApp.swift
//  Employee App
//
//  Created by Joy Prasanna on 02/06/26.
//

import SwiftUI

@main
struct Employee_AppApp: App {
    @State private var showSplash = true
    
    var body: some Scene {
        WindowGroup {
            if showSplash {
                SplashScreenView {
                    showSplash = false
                }
            } else {
                WelcomePage()
            }
        }
    }
}
