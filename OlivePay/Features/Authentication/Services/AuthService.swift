//
//  AuthService.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import Foundation

final class AuthService {
    
    func login(
        request: LoginRequest,
        completion: @escaping (Result<Bool, Error>) -> Void
    ) {
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            
            if request.mobileNumber == "9876543230"
                && request.password == "password123" {
                
                completion(.success(true))
                
            } else {
                
                completion(.failure(AuthError.invalidCredentials))
            }
        }
    }
}

enum AuthError: LocalizedError {
    
    case invalidCredentials
    
    var errorDescription: String? {
        
        switch self {
        case .invalidCredentials:
            return "Invalid mobile number or password"
        }
    }
}
