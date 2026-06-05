//
//  LoginView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct LoginView: View {
    
    // MARK: - Properties
    
    @StateObject private var viewModel = LoginViewModel()
    
    
    // MARK: - Body
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                Color.oliveBackground
                    .ignoresSafeArea()
                
                ScrollView {
                    
                    VStack(spacing: 24) {
                        
                        Spacer()
                            .frame(height: 60)
                        
                        
                        // MARK: - Logo
                        
                        Image(systemName: "building.columns.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 70, height: 70)
                            .foregroundColor(.olivePrimary)
                        
                        
                        // MARK: - Title
                        
                        VStack(spacing: 8) {
                            
                            Text("Welcome Back")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                            
                            Text("Login to continue banking")
                                .foregroundColor(.gray)
                        }
                        
                        
                        // MARK: - Form
                        
                        VStack(spacing: 20) {
                            
                            CustomTextField(
                                title: "Mobile Number",
                                text: $viewModel.mobileNumber
                            )
                            
                            CustomSecureField(
                                title: "Password",
                                text: $viewModel.password
                            )
                        }
                        
                        
                        // MARK: - Error Message
                        
                        if !viewModel.errorMessage.isEmpty {
                            
                            Text(viewModel.errorMessage)
                                .foregroundColor(.red)
                                .font(.subheadline)
                        }
                        
                        
                        // MARK: - Login Button
                        
                        if viewModel.isLoading {
                            
                            LoadingView()
                            
                        } else {
                            
                            PrimaryButton(title: "Login") {
                                viewModel.login()
                            }
                        }
                        
                        
                        Spacer()
                    }
                    .padding()
                }
            }
        }
    }
}

#Preview {
    LoginView()
}
