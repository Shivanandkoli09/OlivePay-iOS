//
//      CustomTextField.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct CustomTextField: View {
    
    let title: String
    @Binding var text: String
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 8) {
            
            Text(title)
                .font(.subheadline)
                .foregroundColor(.oliveTextSecondary)
            
            TextField("Enter \(title)", text: $text)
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
    
    CustomTextField(
        title: "Mobile Number",
        text: .constant("")
    )
    .padding()
}
