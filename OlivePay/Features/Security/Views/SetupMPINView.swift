//
//  SetupMPINView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 28/05/26.
//

import SwiftUI

struct SetupMPINView: View {
    
    @StateObject private var viewModel = MPINViewModel()
    
    @ObservedObject private var sessionManager = SessionManager.shared
    
    
    var body: some View {
        
        VStack(spacing: 32) {
            
            Spacer()
            
            
            Image(systemName: "lock.shield.fill")
                .font(.system(size: 80))
                .foregroundColor(.olivePrimary)
            
            
            VStack(spacing: 12) {
                
                Text("Setup MPIN")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Create a secure 4-digit MPIN")
                    .foregroundColor(.gray)
            }
            
            
            MPINDotsView(
                pinCount: viewModel.pin.count
            )
            
            
            SecureField(
                "Enter 4-digit MPIN",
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
            
            
            PrimaryButton(title: "Save MPIN") {
                
                viewModel.setupPIN()
                
                if viewModel.isPinVerified {
                    sessionManager.completeMPINVerification()
                }
            }
            .padding(.horizontal)
            
            
            Spacer()
        }
        .background(Color.oliveBackground)
        .ignoresSafeArea()
    }
}

#Preview {
    SetupMPINView()
}
