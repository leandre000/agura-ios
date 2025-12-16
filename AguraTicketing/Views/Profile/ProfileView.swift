//
//  ProfileView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  View displaying user profile information and settings
//

import SwiftUI

/// View for displaying and managing user profile
/// Shows user information, settings options, and logout functionality
struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: Theme.Spacing.lg) {
                        // User info card
                        if let user = authViewModel.currentUser {
                            CardView {
                                HStack(spacing: Theme.Spacing.md) {
                                    ZStack {
                                        Circle()
                                            .fill(Theme.primaryGradient)
                                            .frame(width: 80, height: 80)
                                        
                                        if let profileImage = user.profileImage, !profileImage.isEmpty {
                                            AsyncImage(url: URL(string: profileImage)) { image in
                                                image
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fill)
                                            } placeholder: {
                                                Image(systemName: "person.fill")
                                                    .foregroundColor(.white)
                                            }
                                            .frame(width: 80, height: 80)
                                            .clipShape(Circle())
                                        } else {
                                            Image(systemName: "person.fill")
                                                .font(.system(size: 40))
                                                .foregroundColor(.white)
                                        }
                                    }
                                    
                                    VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                                        Text(user.fullName.isEmpty ? "User" : user.fullName)
                                            .font(Theme.Typography.title3)
                                            .foregroundColor(Theme.textPrimary)
                                        
                                        if let email = user.email {
                                            Text(email)
                                                .font(Theme.Typography.subheadline)
                                                .foregroundColor(Theme.textSecondary)
                                        } else if let phone = user.phone {
                                            Text(phone)
                                                .font(Theme.Typography.subheadline)
                                                .foregroundColor(Theme.textSecondary)
                                        }
                                    }
                                    
                                    Spacer()
                                }
                            }
                            .padding(.horizontal, Theme.Spacing.md)
                            .padding(.top, Theme.Spacing.md)
                        }
                
                        // Menu items
                        VStack(spacing: Theme.Spacing.sm) {
                            ProfileMenuItem(
                                icon: "person.circle.fill",
                                title: "Edit Profile",
                                color: Theme.primaryColor
                            ) {}
                            
                            ProfileMenuItem(
                                icon: "creditcard.fill",
                                title: "Payment Methods",
                                color: Theme.accentColor
                            ) {}
                            
                            ProfileMenuItem(
                                icon: "bell.fill",
                                title: "Notifications",
                                color: Theme.warningColor
                            ) {}
                            
                            ProfileMenuItem(
                                icon: "gearshape.fill",
                                title: "Settings",
                                color: Theme.textSecondary
                            ) {}
                        }
                        .padding(.horizontal, Theme.Spacing.md)
                        
                        VStack(spacing: Theme.Spacing.sm) {
                            ProfileMenuItem(
                                icon: "questionmark.circle.fill",
                                title: "Help & Support",
                                color: Theme.primaryColor
                            ) {}
                            
                            ProfileMenuItem(
                                icon: "info.circle.fill",
                                title: "About",
                                color: Theme.textSecondary
                            ) {}
                        }
                        .padding(.horizontal, Theme.Spacing.md)
                        
                        // Logout button
                        Button(action: {
                            authViewModel.logout()
                        }) {
                            HStack {
                                Spacer()
                                Text("Logout")
                                    .font(Theme.Typography.headline)
                                    .foregroundColor(Theme.errorColor)
                                Spacer()
                            }
                            .frame(height: 56)
                            .background(Theme.errorColor.opacity(0.1))
                            .cornerRadius(Theme.CornerRadius.medium)
                        }
                        .padding(.horizontal, Theme.Spacing.md)
                        .padding(.bottom, Theme.Spacing.xl)
                    }
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct ProfileMenuItem: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: Theme.Spacing.md) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                    .foregroundColor(color)
                    .frame(width: 40, height: 40)
                    .background(color.opacity(0.1))
                    .clipShape(Circle())
                
                Text(title)
                    .font(Theme.Typography.body)
                    .foregroundColor(Theme.textPrimary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Theme.textTertiary)
            }
            .padding(Theme.Spacing.md)
            .background(Theme.cardBackground)
            .cornerRadius(Theme.CornerRadius.large)
            .shadow(color: Theme.cardShadow, radius: 4, x: 0, y: 2)
        }
    }
}

