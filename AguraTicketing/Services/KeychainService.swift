//
//  KeychainService.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import Foundation
import Security

class KeychainService {
    static let shared = KeychainService()
    
    private let accessTokenKey = "com.agura.accessToken"
    private let refreshTokenKey = "com.agura.refreshToken"
    private let userKey = "com.agura.user"
    
    private init() {}
    
    func saveAccessToken(_ token: String) {
        save(token, forKey: accessTokenKey)
    }
    
    func getAccessToken() -> String? {
        return get(forKey: accessTokenKey)
    }
    
    func saveRefreshToken(_ token: String) {
        save(token, forKey: refreshTokenKey)
    }
    
    func getRefreshToken() -> String? {
        return get(forKey: refreshTokenKey)
    }
    
    func saveUser(_ user: User) {
        if let data = try? JSONEncoder.default.encode(user) {
            save(data: data, forKey: userKey)
        }
    }
    
    func getUser() -> User? {
        guard let data = getData(forKey: userKey),
              let user = try? JSONDecoder.default.decode(User.self, from: data) else {
            return nil
        }
        return user
    }
    
    func clearAll() {
        delete(forKey: accessTokenKey)
        delete(forKey: refreshTokenKey)
        delete(forKey: userKey)
    }
    
    // MARK: - Private Methods
    
    private func save(_ string: String, forKey key: String) {
        guard let data = string.data(using: .utf8) else { return }
        save(data: data, forKey: key)
    }
    
    private func save(data: Data, forKey key: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]
        
        SecItemDelete(query as CFDictionary)
        SecItemAdd(query as CFDictionary, nil)
    }
    
    private func get(forKey key: String) -> String? {
        guard let data = getData(forKey: key),
              let string = String(data: data, encoding: .utf8) else {
            return nil
        }
        return string
    }
    
    private func getData(forKey key: String) -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        
        guard status == errSecSuccess,
              let data = result as? Data else {
            return nil
        }
        
        return data
    }
    
    private func delete(forKey key: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key
        ]
        
        SecItemDelete(query as CFDictionary)
    }
}

