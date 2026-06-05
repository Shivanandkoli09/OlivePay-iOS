//
//  SessionManager.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import Foundation
import Combine

@MainActor
final class SessionManager: ObservableObject {
    
    static let shared = SessionManager()
    
    // MARK: - Authentication States
    
    @Published var isAuthenticated: Bool = false
    
    @Published var isMPINVerified: Bool = false
    
    
    // MARK: - Properties
    
    private let tokenKey = "user_auth_token"
    
    
    private init() {
        checkLoginStatus()
    }
    
    
    // MARK: - Save Login Session
    
    func saveLoginSession(token: String) {
        
        KeychainManager.shared.save(
            value: token,
            forKey: tokenKey
        )
        
        isAuthenticated = true
    }
    
    
    // MARK: - Check Session
    
    func checkLoginStatus() {
        
        let token = KeychainManager.shared.read(
            forKey: tokenKey
        )
        
        isAuthenticated = token != nil
    }
    
    
    // MARK: - Verify MPIN
    
    func completeMPINVerification() {
        
        isMPINVerified = true
    }
    
    
    // MARK: - Logout
    
    func logout() {
        
        KeychainManager.shared.delete(
            forKey: tokenKey
        )
        
        MPINManager.shared.removeMPIN()
        
        isAuthenticated = false
        isMPINVerified = false
    }
}
