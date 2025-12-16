//
//  AuthenticationView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

struct AuthenticationView: View {
    var initialMode: Bool = true // true = login, false = signup
    @State private var isLoginMode: Bool
    @State private var email = ""
    @State private var phone = ""
    @State private var password = ""
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var useEmail = true
    
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    
    init(initialMode: Bool = true) {
        self.initialMode = initialMode
        _isLoginMode = State(initialValue: initialMode)
    }
    
    var body: some View {
        ZStack {
            // Background Gradient
            Theme.primaryGradient
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: Theme.Spacing.xl) {
                    // Logo/Header
                    VStack(spacing: Theme.Spacing.md) {
                        ZStack {
                            Circle()
                                .fill(Color.white.opacity(0.2))
                                .frame(width: 120, height: 120)
                            
                            Image(systemName: "ticket.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.white)
                        }
                        .padding(.top, Theme.Spacing.xxl)
                        
                        Text("AGURA")
                            .font(Theme.Typography.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("Ticketing")
                            .font(Theme.Typography.title2)
                            .foregroundColor(.white.opacity(0.9))
                        
                        Text(isLoginMode ? "Welcome back!" : "Create your account")
                            .font(Theme.Typography.subheadline)
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.top, Theme.Spacing.xs)
                    }
                    
                    // Form Card
                    VStack(spacing: Theme.Spacing.lg) {
                        // Toggle between Login/Register
                        HStack(spacing: 0) {
                            Button(action: { withAnimation { isLoginMode = true } }) {
                                Text("Login")
                                    .font(Theme.Typography.headline)
                                    .foregroundColor(isLoginMode ? .white : Theme.textSecondary)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 50)
                                    .background(isLoginMode ? Theme.primaryColor : Color.clear)
                            }
                            
                            Button(action: { withAnimation { isLoginMode = false } }) {
                                Text("Register")
                                    .font(Theme.Typography.headline)
                                    .foregroundColor(!isLoginMode ? .white : Theme.textSecondary)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 50)
                                    .background(!isLoginMode ? Theme.primaryColor : Color.clear)
                            }
                        }
                        .background(Theme.secondaryBackground)
                        .cornerRadius(Theme.CornerRadius.medium)
                        
                        // Form Fields
                        VStack(spacing: Theme.Spacing.md) {
                            if !isLoginMode {
                                CustomTextField(
                                    placeholder: "First Name",
                                    text: $firstName,
                                    icon: "person.fill"
                                )
                                
                                CustomTextField(
                                    placeholder: "Last Name",
                                    text: $lastName,
                                    icon: "person.fill"
                                )
                            }
                            
                            // Email/Phone toggle
                            HStack(spacing: Theme.Spacing.sm) {
                                Button(action: { withAnimation { useEmail = true } }) {
                                    Text("Email")
                                        .font(Theme.Typography.subheadline)
                                        .foregroundColor(useEmail ? .white : Theme.textSecondary)
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 40)
                                        .background(useEmail ? Theme.primaryColor : Theme.secondaryBackground)
                                        .cornerRadius(Theme.CornerRadius.small)
                                }
                                
                                Button(action: { withAnimation { useEmail = false } }) {
                                    Text("Phone")
                                        .font(Theme.Typography.subheadline)
                                        .foregroundColor(!useEmail ? .white : Theme.textSecondary)
                                        .frame(maxWidth: .infinity)
                                        .frame(height: 40)
                                        .background(!useEmail ? Theme.primaryColor : Theme.secondaryBackground)
                                        .cornerRadius(Theme.CornerRadius.small)
                                }
                            }
                            
                            if useEmail {
                                CustomTextField(
                                    placeholder: "Email",
                                    text: $email,
                                    icon: "envelope.fill",
                                    keyboardType: .emailAddress
                                )
                            } else {
                                CustomTextField(
                                    placeholder: "Phone",
                                    text: $phone,
                                    icon: "phone.fill",
                                    keyboardType: .phonePad
                                )
                            }
                            
                            CustomSecureField(
                                placeholder: "Password",
                                text: $password,
                                icon: "lock.fill"
                            )
                        }
                    }
                    .padding(Theme.Spacing.lg)
                    .background(Theme.cardBackground)
                    .cornerRadius(Theme.CornerRadius.xlarge)
                    .shadow(color: Theme.cardShadow, radius: 20, x: 0, y: 10)
                    .padding(.horizontal, Theme.Spacing.md)
                    
                    // Error message
                    if let errorMessage = authViewModel.errorMessage {
                        HStack(spacing: Theme.Spacing.sm) {
                            Image(systemName: "exclamationmark.circle.fill")
                                .font(.system(size: 18))
                            Text(errorMessage)
                                .font(Theme.Typography.subheadline)
                        }
                        .foregroundColor(Theme.errorColor)
                        .padding(Theme.Spacing.md)
                        .frame(maxWidth: .infinity)
                        .background(Theme.errorColor.opacity(0.1))
                        .cornerRadius(Theme.CornerRadius.medium)
                        .padding(.horizontal, Theme.Spacing.md)
                        .transition(.move(edge: .top).combined(with: .opacity))
                    }
                    
                    // Submit button
                    PrimaryButton(
                        title: isLoginMode ? "Login" : "Create Account",
                        action: handleSubmit,
                        isLoading: authViewModel.isLoading,
                        isDisabled: !isFormValid || authViewModel.isLoading
                    )
                    .padding(.horizontal, Theme.Spacing.md)
                    .animation(.easeInOut, value: isFormValid)
                    
                    // Divider
                    HStack {
                        Rectangle()
                            .fill(Color.white.opacity(0.3))
                            .frame(height: 1)
                        Text("OR")
                            .font(Theme.Typography.caption)
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.horizontal, Theme.Spacing.sm)
                        Rectangle()
                            .fill(Color.white.opacity(0.3))
                            .frame(height: 1)
                    }
                    .padding(.horizontal, Theme.Spacing.md)
                    
                    // Google OAuth button
                    SecondaryButton(title: "Continue with Google") {
                        handleGoogleAuth()
                    }
                    .padding(.horizontal, Theme.Spacing.md)
                    .padding(.bottom, Theme.Spacing.xl)
                }
            }
        }
        .navigationBarHidden(true)
    }
    
    private var isFormValid: Bool {
        if isLoginMode {
            return !password.isEmpty && (useEmail ? email.isValidEmail() : phone.isValidPhone())
        } else {
            return !firstName.isEmpty && !lastName.isEmpty && !password.isEmpty &&
                   (useEmail ? email.isValidEmail() : phone.isValidPhone())
        }
    }
    
    private func handleSubmit() {
        hideKeyboard()
        
        if isLoginMode {
            authViewModel.login(
                email: useEmail ? email : nil,
                phone: useEmail ? nil : phone,
                password: password
            )
        } else {
            authViewModel.register(
                email: useEmail ? email : nil,
                phone: useEmail ? nil : phone,
                password: password,
                firstName: firstName,
                lastName: lastName
            )
        }
    }
    
    private func handleGoogleAuth() {
        // TODO: Implement Google OAuth
        print("Google OAuth not yet implemented")
    }
}

