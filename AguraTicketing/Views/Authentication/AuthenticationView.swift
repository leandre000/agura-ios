//
//  AuthenticationView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

struct AuthenticationView: View {
    @State private var isLoginMode = true
    @State private var email = ""
    @State private var phone = ""
    @State private var password = ""
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var useEmail = true
    
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Logo/Header
                    VStack(spacing: 8) {
                        Image(systemName: "ticket.fill")
                            .font(.system(size: 60))
                            .foregroundColor(.blue)
                        
                        Text("AGURA Ticketing")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text(isLoginMode ? "Welcome back!" : "Create your account")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 40)
                    
                    // Toggle between Login/Register
                    Picker("Mode", selection: $isLoginMode) {
                        Text("Login").tag(true)
                        Text("Register").tag(false)
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    .padding(.horizontal)
                    
                    // Form
                    VStack(spacing: 16) {
                        if !isLoginMode {
                            // Registration fields
                            TextField("First Name", text: $firstName)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .autocapitalization(.words)
                            
                            TextField("Last Name", text: $lastName)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .autocapitalization(.words)
                        }
                        
                        // Email/Phone toggle
                        Picker("Contact", selection: $useEmail) {
                            Text("Email").tag(true)
                            Text("Phone").tag(false)
                        }
                        .pickerStyle(SegmentedPickerStyle())
                        
                        if useEmail {
                            TextField("Email", text: $email)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                        } else {
                            TextField("Phone", text: $phone)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .keyboardType(.phonePad)
                        }
                        
                        SecureField("Password", text: $password)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    .padding(.horizontal)
                    
                    // Error message
                    if let errorMessage = authViewModel.errorMessage {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                            .padding(.horizontal)
                    }
                    
                    // Submit button
                    Button(action: handleSubmit) {
                        HStack {
                            if authViewModel.isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            }
                            Text(isLoginMode ? "Login" : "Register")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(authViewModel.isLoading ? Color.gray : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .disabled(authViewModel.isLoading || !isFormValid)
                    .padding(.horizontal)
                    
                    // Google OAuth button
                    Button(action: handleGoogleAuth) {
                        HStack {
                            Image(systemName: "globe")
                            Text("Continue with Google")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white)
                        .foregroundColor(.blue)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.blue, lineWidth: 1)
                        )
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                }
            }
            .navigationBarHidden(true)
        }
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

