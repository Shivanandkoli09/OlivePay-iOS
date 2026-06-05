//
//  BiometricManager.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import Foundation
import LocalAuthentication

final class BiometricManager {
    
    static let shared = BiometricManager()
    
    private init() {}
    
    
    // MARK: - Authentication
    
    func authenticateUser(
        completion: @escaping (Bool, String?) -> Void
    ) {
        
        let context = LAContext()
        var error: NSError?
        
        if context.canEvaluatePolicy(
            .deviceOwnerAuthenticationWithBiometrics,
            error: &error
        ) {
            
            let reason = "Authenticate to access OlivePay"
            
            context.evaluatePolicy(
                .deviceOwnerAuthenticationWithBiometrics,
                localizedReason: reason
            ) { success, authenticationError in
                
                DispatchQueue.main.async {
                    
                    if success {
                        
                        completion(true, nil)
                        
                    } else {
                        
                        completion(
                            false,
                            authenticationError?.localizedDescription
                        )
                    }
                }
            }
            
        } else {
            
            completion(
                false,
                "Biometric authentication unavailable"
            )
        }
    }
}
