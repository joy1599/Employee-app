//
//  SplashScreenView.swift
//  Employee App
//
//  Created by Joy Prasanna on 02/06/26.
//

import SwiftUI

struct SplashScreenView: View {
    @State private var isAnimating = false
    @State private var showSplash = true
    var onComplete: () -> Void
    
    var body: some View {
        ZStack {
            // Gradient Background (purple)
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.44, green: 0.15, blue: 0.63), // deep purple
                    Color(red: 0.70, green: 0.30, blue: 0.90)  // light purple
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Animated App Icon
                VStack(spacing: 16) {
                    Image(systemName: "building.2.fill")
                        .font(.system(size: 80))
                        .foregroundColor(.white)
                        .scaleEffect(isAnimating ? 1.0 : 0.6)
                        .opacity(isAnimating ? 1.0 : 0.5)
                    
                    Text("INFYME")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)
                        .opacity(isAnimating ? 1.0 : 0.3)
                }
                .animation(.easeInOut(duration: 0.8), value: isAnimating)
                
                // Loading Indicator
                VStack(spacing: 12) {
                    HStack(spacing: 6) {
                        ForEach(0..<3, id: \.self) { index in
                            Circle()
                                .fill(Color.white)
                                .frame(width: 8, height: 8)
                                .animation(
                                    Animation.easeInOut(duration: 0.6)
                                        .repeatForever()
                                        .delay(Double(index) * 0.15),
                                    value: isAnimating
                                )
                                .scaleEffect(isAnimating ? 1.0 : 0.3)
                        }
                    }
                    
                    Text("Loading...")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                }
            }
        }
        .onAppear {
            isAnimating = true
            
            // Simulate loading time
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                showSplash = false
                onComplete()
            }
        }
    }
}

#Preview {
    SplashScreenView {
        print("Splash complete")
    }
}
