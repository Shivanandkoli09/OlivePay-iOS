//
//  LoginViewModel.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import Foundation
import Combine

@MainActor
final class LoginViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var mobileNumber: String = ""
    @Published var password: String = ""
    
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""
    
    
    // MARK: - Properties
    
    private let authService = AuthService()
    private let sessionManager = SessionManager.shared
    
    
    // MARK: - Login
    
    func login() {
        
        guard validateFields() else {
            return
        }
        
        isLoading = true
        errorMessage = ""
        
        let request = LoginRequest(
            mobileNumber: mobileNumber,
            password: password
        )
        
        authService.login(request: request) { [weak self] result in
            
            guard let self else { return }
            
            self.isLoading = false
            
            switch result {
                
            case .success:
                
                self.sessionManager.saveLoginSession(
                    token: UUID().uuidString
                )
                
            case .failure(let error):
                
                self.errorMessage = error.localizedDescription
            }
        }
    }
    
    
    // MARK: - Validation
    
    private func validateFields() -> Bool {
        
        if mobileNumber.isEmpty {
            errorMessage = "Please enter mobile number"
            return false
        }
        
        if password.isEmpty {
            errorMessage = "Please enter password"
            return false
        }
        
        if mobileNumber.count != 10 {
            errorMessage = "Mobile number must be 10 digits"
            return false
        }
        
        return true
    }
}
