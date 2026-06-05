//
//  MPINManager.swift
//  OlivePay
//
//  Created by Shivanand Koli on 28/05/26.
//

import Foundation

final class MPINManager {
    
    static let shared = MPINManager()
    
    private init() {}
    
    private let mpinKey = "olivepay_mpin"
    
    
    // MARK: - Save MPIN
    
    func saveMPIN(_ pin: String) {
        
        KeychainManager.shared.save(
            value: pin,
            forKey: mpinKey
        )
    }
    
    
    // MARK: - Validate MPIN
    
    func validateMPIN(_ pin: String) -> Bool {
        
        let savedPin = KeychainManager.shared.read(
            forKey: mpinKey
        )
        
        return savedPin == pin
    }
    
    
    // MARK: - Check MPIN Exists
    
    func isMPINSet() -> Bool {
        
        return KeychainManager.shared.read(
            forKey: mpinKey
        ) != nil
    }
    
    
    // MARK: - Remove MPIN
    
    func removeMPIN() {
        
        KeychainManager.shared.delete(
            forKey: mpinKey
        )
    }
}
