//
//      CustomSecureField.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//


import SwiftUI

struct CustomSecureField: View {
    
    let title: String
    @Binding var text: String
    
    @State private var isSecure: Bool = true
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 8) {
            
            Text(title)
                .font(.subheadline)
                .foregroundColor(.oliveTextSecondary)
            
            HStack {
                
                Group {
                    if isSecure {
                        
                        SecureField("Enter \(title)", text: $text)
                        
                    } else {
                        
                        TextField("Enter \(title)", text: $text)
                    }
                }
                
                Button {
                    isSecure.toggle()
                } label: {
                    
                    Image(systemName: isSecure ? "eye.slash" : "eye")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .frame(height: 56)
            .background(Color.white)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
            )
        }
    }
}

#Preview {
    
    CustomSecureField(
        title: "Password",
        text: .constant("")
    )
    .padding()
}
