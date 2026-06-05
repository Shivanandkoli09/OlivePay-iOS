//
//  BalanceCardView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct BalanceCardView: View {
    
    let accountHolderName: String
    let balance: Double
    
    var body: some View {
        
        ZStack {
            
            LinearGradient(
                colors: [
                    Color.olivePrimary,
                    Color.oliveSecondary
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
            VStack(alignment: .leading, spacing: 20) {
                
                HStack {
                    
                    VStack(alignment: .leading, spacing: 8) {
                        
                        Text("Available Balance")
                            .foregroundColor(.white.opacity(0.8))
                        
                        Text("₹ \(balance, specifier: "%.2f")")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "creditcard.fill")
                        .font(.largeTitle)
                        .foregroundColor(.white.opacity(0.8))
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    
                    Text(accountHolderName)
                        .foregroundColor(.white)
                        .fontWeight(.semibold)
                    
                    Text("OlivePay Premium Account")
                        .foregroundColor(.white.opacity(0.7))
                        .font(.caption)
                }
            }
            .padding()
        }
        .frame(height: 220)
        .cornerRadius(28)
    }
}

#Preview {
    
    BalanceCardView(
        accountHolderName: "Shivanand Koli",
        balance: 125450
    )
    .padding()
}
