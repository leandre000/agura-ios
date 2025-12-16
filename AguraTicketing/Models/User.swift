//
//  User.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation

struct User: Codable, Identifiable {
    let id: String
    let email: String?
    let phone: String?
    let firstName: String?
    let lastName: String?
    let profileImage: String?
    let isEmailVerified: Bool
    let isPhoneVerified: Bool
    let createdAt: String
    
    var fullName: String {
        let first = firstName ?? ""
        let last = lastName ?? ""
        return "\(first) \(last)".trimmingCharacters(in: .whitespaces)
    }
    
    enum CodingKeys: String, CodingKey {
        case id
        case email
        case phone
        case firstName = "first_name"
        case lastName = "last_name"
        case profileImage = "profile_image"
        case isEmailVerified = "is_email_verified"
        case isPhoneVerified = "is_phone_verified"
        case createdAt = "created_at"
    }
}

struct AuthResponse: Codable {
    let user: User
    let accessToken: String
    let refreshToken: String?
    
    enum CodingKeys: String, CodingKey {
        case user
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
    }
}

struct LoginRequest: Codable {
    let email: String?
    let phone: String?
    let password: String
    
    init(email: String? = nil, phone: String? = nil, password: String) {
        self.email = email
        self.phone = phone
        self.password = password
    }
}

struct RegisterRequest: Codable {
    let email: String?
    let phone: String?
    let password: String
    let firstName: String
    let lastName: String
    
    enum CodingKeys: String, CodingKey {
        case email
        case phone
        case password
        case firstName = "first_name"
        case lastName = "last_name"
    }
}

struct PhoneVerificationRequest: Codable {
    let phone: String
    let code: String
}

