//
//      PrimaryButton.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct PrimaryButton: View {
    
    let title: String
    let action: () -> Void
    
    var body: some View {
        
        Button(action: action) {
            
            Text(title)
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(Color.olivePrimary)
                .cornerRadius(16)
        }
    }
}

#Preview {
    
    PrimaryButton(title: "Login") {
        print("Tapped")
    }
    .padding()
}
