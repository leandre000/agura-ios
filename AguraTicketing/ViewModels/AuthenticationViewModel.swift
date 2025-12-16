//
//  AuthenticationViewModel.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation
import Combine
import SwiftUI

class AuthenticationViewModel: ObservableObject {
    @Published var isAuthenticated = false
    @Published var currentUser: User?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let authService = AuthService.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        checkAuthenticationStatus()
        setupNotifications()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    private func setupNotifications() {
        NotificationCenter.default.addObserver(
            forName: .userLoggedOut,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.isAuthenticated = false
            self?.currentUser = nil
        }
    }
    
    func checkAuthenticationStatus() {
        isAuthenticated = authService.isAuthenticated()
        currentUser = authService.getCurrentUser()
    }
    
    func login(email: String?, phone: String?, password: String) {
        isLoading = true
        errorMessage = nil
        
        authService.login(email: email, phone: phone, password: password)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.errorDescription
                    }
                },
                receiveValue: { [weak self] response in
                    self?.isAuthenticated = true
                    self?.currentUser = response.user
                    NotificationCenter.default.post(name: .userLoggedIn, object: nil)
                }
            )
            .store(in: &cancellables)
    }
    
    func register(email: String?, phone: String?, password: String, firstName: String, lastName: String) {
        isLoading = true
        errorMessage = nil
        
        let request = RegisterRequest(
            email: email,
            phone: phone,
            password: password,
            firstName: firstName,
            lastName: lastName
        )
        
        authService.register(request)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.errorDescription
                    }
                },
                receiveValue: { [weak self] response in
                    self?.isAuthenticated = true
                    self?.currentUser = response.user
                    NotificationCenter.default.post(name: .userLoggedIn, object: nil)
                }
            )
            .store(in: &cancellables)
    }
    
    func logout() {
        authService.logout()
        isAuthenticated = false
        currentUser = nil
        NotificationCenter.default.post(name: .userLoggedOut, object: nil)
    }
}

