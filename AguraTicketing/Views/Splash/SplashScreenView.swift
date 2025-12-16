//
//  SplashScreenView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  Splash screen with brand gradient and logo
//

import SwiftUI

struct SplashScreenView: View {
    @State private var logoScale: CGFloat = 0.8
    @State private var logoOpacity: Double = 0.0
    
    var body: some View {
        ZStack {
            // Gradient Background (Dark Magenta to Bright Fuchsia)
            Theme.splashGradient
                .ignoresSafeArea()
            
            // Dark circular shadow for depth
            Circle()
                .fill(Color.black.opacity(0.3))
                .frame(width: 300, height: 300)
                .blur(radius: 100)
                .offset(y: 50)
            
            // Agura Logo with subtle "y" shape overlay
            VStack(spacing: 0) {
                ZStack {
                    Text("agura")
                        .font(.system(size: 64, weight: .light, design: .rounded))
                        .foregroundColor(.white)
                        .scaleEffect(logoScale)
                        .opacity(logoOpacity)
                    
                    // Subtle "y" shape overlay (light pink)
                    Text("y")
                        .font(.system(size: 64, weight: .light, design: .rounded))
                        .foregroundColor(Color(red: 1.0, green: 0.7, blue: 0.9).opacity(0.6))
                        .offset(x: -15, y: 5)
                        .scaleEffect(logoScale)
                        .opacity(logoOpacity * 0.6)
                }
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8)) {
                logoScale = 1.0
                logoOpacity = 1.0
            }
        }
    }
}

