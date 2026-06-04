//
//  WelcomePage.swift
//  Employee App
//
//  Created by Joy Prasanna on 02/06/26.
//

import SwiftUI

struct WelcomePage: View {
    var body: some View {
        NavigationStack {
            ZStack {
                // Gradient Background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 0.44, green: 0.15, blue: 0.63), // deep purple
                        Color(red: 0.70, green: 0.30, blue: 0.90) 
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 40) {
                    Spacer()
                    
                    // Title
                    VStack(spacing: 12) {
                        Text("INFYME")
                            .font(.system(size: 48, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Text("Employee Management System")
                            .font(.headline)
                            .foregroundColor(.white.opacity(0.8))
                    }
                    
                    // Subtitle
                    VStack(spacing: 16) {
                        Text("Manage Your Career Effortlessly")
                            .font(.system(size: 28, weight: .semibold))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                        
                        Text("Track leaves, work requests, and resolve tickets in one unified platform")
                            .font(.callout)
                            .foregroundColor(.white.opacity(0.8))
                            .multilineTextAlignment(.center)
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer()
                    
                    // Get Started Button - Navigate to LoginView
                    NavigationLink(destination: LoginView()) {
                        HStack(spacing: 10) {
                            Text("Get Started")
                                .font(.system(.headline, design: .rounded))
                                .fontWeight(.semibold)
                            
                            Image(systemName: "arrow.right")
                                .font(.system(.body, design: .rounded))
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.white,
                                    Color.white.opacity(0.95)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .foregroundColor(Color(red: 0.08, green: 0.24, blue: 0.42))
                        .cornerRadius(14)
                        .shadow(color: Color.black.opacity(0.25), radius: 12, x: 0, y: 8)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
                }
            }
        }
    }
}

#Preview {
    WelcomePage()
}

