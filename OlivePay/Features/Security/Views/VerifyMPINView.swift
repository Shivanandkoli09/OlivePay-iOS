//
//  VerifyMPINView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 28/05/26.
//

import SwiftUI

struct VerifyMPINView: View {
    
    @StateObject private var viewModel = MPINViewModel()
    
    @ObservedObject private var sessionManager = SessionManager.shared
    
    
    var body: some View {
        
        NavigationStack {
            
            VStack(spacing: 32) {
                
                Spacer()
                
                
                Image(systemName: "lock.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.olivePrimary)
                
                
                VStack(spacing: 12) {
                    
                    Text("Enter MPIN")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Securely access OlivePay")
                        .foregroundColor(.gray)
                }
                
                
                MPINDotsView(
                    pinCount: viewModel.pin.count
                )
                
                
                SecureField(
                    "Enter MPIN",
                    text: $viewModel.pin
                )
                .keyboardType(.numberPad)
                .padding()
                .background(Color.white)
                .cornerRadius(16)
                .padding(.horizontal)
                
                
                if !viewModel.errorMessage.isEmpty {
                    
                    Text(viewModel.errorMessage)
                        .foregroundColor(.red)
                }
                
                
                // MARK: - Verify Button
                
                PrimaryButton(title: "Verify MPIN") {
                    
                    viewModel.verifyPIN()
                    
                    if viewModel.isPinVerified {
                        sessionManager.completeMPINVerification()
                    }
                }
                .padding(.horizontal)
                
                
                // MARK: - Face ID Button
                
                Button {
                    
                    authenticateWithBiometrics()
                    
                } label: {
                    
                    HStack {
                        
                        Image(systemName: "faceid")
                        
                        Text("Login with Face ID")
                    }
                    .foregroundColor(.olivePrimary)
                }
                
                
                Spacer()
                
            }
            .background(Color.oliveBackground)
            .ignoresSafeArea()
        }
    }
    
    
    // MARK: - Biometrics
    
    private func authenticateWithBiometrics() {
        
        BiometricManager.shared.authenticateUser { success, error in
            
            if success {
                sessionManager.completeMPINVerification()
            }
        }
    }
}

#Preview {
    VerifyMPINView()
}
