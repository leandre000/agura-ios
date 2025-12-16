//
//  OnboardingView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  Welcome/Onboarding screen with event images and call-to-action
//

import SwiftUI

struct OnboardingView: View {
    @State private var currentPage = 0
    @Binding var showLogin: Bool
    @Binding var showSignUp: Bool
    
    // Sample event images - in production, these would come from your events
    private let eventImages = [
        "https://images.unsplash.com/photo-1470229722913-7c0e2dbbafd3?w=800",
        "https://images.unsplash.com/photo-1501281668745-f7f57bb0e4b0?w=800",
        "https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=800"
    ]
    
    var body: some View {
        ZStack {
            // Black background
            Color.black
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                Spacer()
                
                // Event Images Carousel (Overlapping Cards)
                ZStack {
                    ForEach(0..<eventImages.count, id: \.self) { index in
                        AsyncImage(url: URL(string: eventImages[index])) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        } placeholder: {
                            // Placeholder gradient matching event theme
                            LinearGradient(
                                colors: [
                                    Color(red: 0.3, green: 0.0, blue: 0.5),
                                    Color(red: 0.6, green: 0.0, blue: 0.4),
                                    Color(red: 0.98, green: 0.18, blue: 0.58)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        }
                        .frame(width: UIScreen.main.bounds.width * 0.85, height: 300)
                        .clipShape(RoundedRectangle(cornerRadius: Theme.CornerRadius.large))
                        .shadow(color: Color.black.opacity(0.3), radius: 20, x: 0, y: 10)
                        .offset(
                            x: CGFloat(index - currentPage) * (UIScreen.main.bounds.width * 0.75),
                            y: index == currentPage ? 0 : 20
                        )
                        .opacity(index == currentPage ? 1.0 : 0.7)
                        .scaleEffect(index == currentPage ? 1.0 : 0.85)
                        .zIndex(Double(eventImages.count - abs(index - currentPage)))
                    }
                }
                .frame(height: 320)
                .gesture(
                    DragGesture()
                        .onEnded { value in
                            if value.translation.width > 50 && currentPage > 0 {
                                withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                                    currentPage -= 1
                                }
                            } else if value.translation.width < -50 && currentPage < eventImages.count - 1 {
                                withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                                    currentPage += 1
                                }
                            }
                        }
                )
                
                // Page Indicators
                HStack(spacing: Theme.Spacing.sm) {
                    ForEach(0..<eventImages.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentPage ? Color.white : Color.white.opacity(0.3))
                            .frame(width: index == currentPage ? 8 : 6, height: index == currentPage ? 8 : 6)
                    }
                }
                .padding(.top, Theme.Spacing.lg)
                
                // Heading
                VStack(spacing: Theme.Spacing.xs) {
                    Text("Enjoy Endless Events")
                        .font(Theme.Typography.largeTitle)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    HStack(spacing: 0) {
                        Text("Experiences with ")
                            .font(Theme.Typography.largeTitle)
                            .foregroundColor(.white)
                        
                        Text("Agura")
                            .font(Theme.Typography.largeTitle)
                            .foregroundColor(Theme.primaryColor)
                            .overlay(
                                Rectangle()
                                    .fill(Theme.primaryColor)
                                    .frame(height: 2)
                                    .offset(y: 8)
                            )
                    }
                }
                .padding(.top, Theme.Spacing.xl)
                .padding(.horizontal, Theme.Spacing.lg)
                
                // Subtext
                Text("Agura Ticketing platform is here for your events grab your tickets have fun in one platform")
                    .font(Theme.Typography.subheadline)
                    .foregroundColor(Color.white.opacity(0.7))
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, Theme.Spacing.xl)
                    .padding(.top, Theme.Spacing.md)
                
                Spacer()
                
                // Action Buttons
                HStack(spacing: Theme.Spacing.md) {
                    // Login Button (Pink background)
                    Button(action: {
                        withAnimation {
                            UserDefaults.standard.set(true, forKey: "hasSeenOnboarding")
                            showLogin = true
                        }
                    }) {
                        Text("Login")
                            .font(Theme.Typography.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(Theme.primaryColor)
                            .cornerRadius(Theme.CornerRadius.medium)
                    }
                    
                    // Sign Up Button (White with border)
                    Button(action: {
                        withAnimation {
                            UserDefaults.standard.set(true, forKey: "hasSeenOnboarding")
                            showSignUp = true
                        }
                    }) {
                        Text("Sign Up")
                            .font(Theme.Typography.headline)
                            .foregroundColor(Theme.textPrimary)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(Color.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: Theme.CornerRadius.medium)
                                    .stroke(Theme.textPrimary.opacity(0.3), lineWidth: 1)
                            )
                            .cornerRadius(Theme.CornerRadius.medium)
                    }
                }
                .padding(.horizontal, Theme.Spacing.lg)
                .padding(.bottom, Theme.Spacing.xl)
            }
        }
    }
}

