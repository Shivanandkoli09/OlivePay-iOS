//
//  MPINViewModel.swift
//  OlivePay
//
//  Created by Shivanand Koli on 28/05/26.
//

import Foundation
import Combine

@MainActor
final class MPINViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var pin: String = ""
    
    @Published var errorMessage: String = ""
    
    @Published var isPinVerified: Bool = false
    
    
    // MARK: - Verify PIN
    
    func verifyPIN() {
        
        guard pin.count == 4 else {
            errorMessage = "Enter 4-digit MPIN"
            return
        }
        
        if MPINManager.shared.validateMPIN(pin) {
            
            errorMessage = ""
            isPinVerified = true
            
        } else {
            
            errorMessage = "Invalid MPIN"
        }
    }
    
    
    // MARK: - Save PIN
    
    func setupPIN() {
        
        guard pin.count == 4 else {
            errorMessage = "MPIN must be 4 digits"
            return
        }
        
        MPINManager.shared.saveMPIN(pin)
        
        isPinVerified = true
    }
}
