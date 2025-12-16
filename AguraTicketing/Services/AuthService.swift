//
//  AuthService.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation
import Combine

class AuthService {
    static let shared = AuthService()
    private let apiService = APIService.shared
    private let keychainService = KeychainService.shared
    
    private init() {}
    
    func login(email: String?, phone: String?, password: String) -> AnyPublisher<AuthResponse, APIError> {
        let request = LoginRequest(email: email, phone: phone, password: password)
        return apiService.request(endpoint: .login, method: .post, body: request)
            .handleEvents(receiveOutput: { [weak self] response in
                self?.keychainService.saveAccessToken(response.accessToken)
                if let refreshToken = response.refreshToken {
                    self?.keychainService.saveRefreshToken(refreshToken)
                }
                self?.keychainService.saveUser(response.user)
            })
            .eraseToAnyPublisher()
    }
    
    func register(_ request: RegisterRequest) -> AnyPublisher<AuthResponse, APIError> {
        return apiService.request(endpoint: .register, method: .post, body: request)
            .handleEvents(receiveOutput: { [weak self] response in
                self?.keychainService.saveAccessToken(response.accessToken)
                if let refreshToken = response.refreshToken {
                    self?.keychainService.saveRefreshToken(refreshToken)
                }
                self?.keychainService.saveUser(response.user)
            })
            .eraseToAnyPublisher()
    }
    
    func verifyPhone(phone: String, code: String) -> AnyPublisher<AuthResponse, APIError> {
        let request = PhoneVerificationRequest(phone: phone, code: code)
        return apiService.request(endpoint: .phoneVerify, method: .post, body: request)
            .handleEvents(receiveOutput: { [weak self] response in
                self?.keychainService.saveAccessToken(response.accessToken)
                if let refreshToken = response.refreshToken {
                    self?.keychainService.saveRefreshToken(refreshToken)
                }
                self?.keychainService.saveUser(response.user)
            })
            .eraseToAnyPublisher()
    }
    
    func logout() {
        // Optionally call logout endpoint before clearing
        // For now, we just clear local storage
        keychainService.clearAll()
    }
    
    func refreshToken() -> AnyPublisher<AuthResponse, APIError>? {
        guard let refreshToken = keychainService.getRefreshToken() else {
            return nil
        }
        
        struct RefreshRequest: Codable {
            let refreshToken: String
        }
        
        let request = RefreshRequest(refreshToken: refreshToken)
        return apiService.request(endpoint: .refreshToken, method: .post, body: request)
            .handleEvents(receiveOutput: { [weak self] response in
                self?.keychainService.saveAccessToken(response.accessToken)
                if let newRefreshToken = response.refreshToken {
                    self?.keychainService.saveRefreshToken(newRefreshToken)
                }
                self?.keychainService.saveUser(response.user)
            })
            .eraseToAnyPublisher()
    }
    
    func isAuthenticated() -> Bool {
        return keychainService.getAccessToken() != nil
    }
    
    func getCurrentUser() -> User? {
        return keychainService.getUser()
    }
}

