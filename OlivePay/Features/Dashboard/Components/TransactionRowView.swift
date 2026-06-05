//
//  TransactionRowView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct TransactionRowView: View {
    
    let transaction: Transaction
    
    var body: some View {
        
        HStack(spacing: 16) {
            
            ZStack {
                
                Circle()
                    .fill(
                        transaction.isDebit
                        ? Color.red.opacity(0.1)
                        : Color.green.opacity(0.1)
                    )
                    .frame(width: 52, height: 52)
                
                Image(systemName:
                        transaction.isDebit
                      ? "arrow.up"
                      : "arrow.down"
                )
                .foregroundColor(
                    transaction.isDebit
                    ? .red
                    : .green
                )
            }
            
            VStack(alignment: .leading, spacing: 4) {
                
                Text(transaction.title)
                    .fontWeight(.semibold)
                
                Text(transaction.date)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Text(
                "\(transaction.isDebit ? "-" : "+") ₹\(transaction.amount, specifier: "%.2f")"
            )
            .fontWeight(.bold)
            .foregroundColor(
                transaction.isDebit
                ? .red
                : .green
            )
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    
    TransactionRowView(
        transaction: Transaction(
            title: "Amazon",
            amount: 2500,
            date: "Today",
            isDebit: true
        )
    )
    .padding()
}
