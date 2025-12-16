//
//  AuthenticationViewModel.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  ViewModel for managing authentication state and user session
//

import Foundation
import Combine
import SwiftUI

/// ViewModel for authentication flow following MVVM pattern
class AuthenticationViewModel: BaseViewModel {
    @Published var isAuthenticated = false
    @Published var currentUser: User?
    
    private let authService = AuthService.shared
    private var notificationObserver: NSObjectProtocol?
    
    init() {
        super.init()
        checkAuthenticationStatus()
        setupNotifications()
    }
    
    deinit {
        if let observer = notificationObserver {
            NotificationCenter.default.removeObserver(observer)
        }
    }
    
    /// Sets up notification observers for auth state changes
    private func setupNotifications() {
        notificationObserver = NotificationCenter.default.addObserver(
            forName: .userLoggedOut,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.handleLogout()
        }
    }
    
    /// Checks if user is currently authenticated
    func checkAuthenticationStatus() {
        isAuthenticated = authService.isAuthenticated()
        currentUser = authService.getCurrentUser()
    }
    
    /// Authenticates user with email/phone and password
    /// - Parameters:
    ///   - email: User email (optional if using phone)
    ///   - phone: User phone (optional if using email)
    ///   - password: User password
    func login(email: String?, phone: String?, password: String) {
        authService.login(email: email, phone: phone, password: password)
            .subscribe(
                viewModel: self,
                onSuccess: { [weak self] response in
                    self?.handleAuthSuccess(response)
                },
                cancellables: &cancellables
            )
    }
    
    /// Registers a new user account
    /// - Parameters:
    ///   - email: User email (optional if using phone)
    ///   - phone: User phone (optional if using email)
    ///   - password: User password
    ///   - firstName: User first name
    ///   - lastName: User last name
    func register(email: String?, phone: String?, password: String, firstName: String, lastName: String) {
        let request = RegisterRequest(
            email: email,
            phone: phone,
            password: password,
            firstName: firstName,
            lastName: lastName
        )
        
        authService.register(request)
            .subscribe(
                viewModel: self,
                onSuccess: { [weak self] response in
                    self?.handleAuthSuccess(response)
                },
                cancellables: &cancellables
            )
    }
    
    /// Logs out the current user and clears all session data
    func logout() {
        authService.logout()
        handleLogout()
    }
    
    // MARK: - Private Helpers
    
    /// Handles successful authentication
    private func handleAuthSuccess(_ response: AuthResponse) {
        isAuthenticated = true
        currentUser = response.user
        NotificationCenter.default.post(name: .userLoggedIn, object: nil)
    }
    
    /// Handles logout state changes
    private func handleLogout() {
        isAuthenticated = false
        currentUser = nil
    }
}

