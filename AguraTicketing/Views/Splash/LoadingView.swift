//
//  LoadingView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  Loading screen with progress indicator
//

import SwiftUI

struct LoadingView: View {
    @Binding var progress: Double
    @State private var logoScale: CGFloat = 1.0
    @State private var logoOpacity: Double = 1.0
    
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
            
            VStack(spacing: Theme.Spacing.xl) {
                Spacer()
                
                // Agura Logo with subtle "y" shape overlay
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
                
                Spacer()
                
                // Progress Indicator
                VStack(spacing: Theme.Spacing.sm) {
                    // Progress dot
                    Circle()
                        .fill(Color.white)
                        .frame(width: 8, height: 8)
                        .opacity(0.9)
                    
                    // Progress percentage
                    Text("\(Int(progress * 100))%")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundColor(.white)
                }
                .padding(.bottom, Theme.Spacing.xxl)
            }
        }
    }
}

