//
//  QuickActionsView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct QuickActionsView: View {
    
    let actions: [QuickAction] = [
        
        QuickAction(title: "Transfer", icon: "arrow.left.arrow.right"),
        QuickAction(title: "UPI", icon: "qrcode"),
        QuickAction(title: "Bills", icon: "doc.text"),
        QuickAction(title: "Recharge", icon: "iphone")
    ]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        
        LazyVGrid(columns: columns, spacing: 20) {
            
            ForEach(actions) { action in
                
                VStack(spacing: 12) {
                    
                    ZStack {
                        
                        Circle()
                            .fill(Color.olivePrimary.opacity(0.1))
                            .frame(width: 64, height: 64)
                        
                        Image(systemName: action.icon)
                            .font(.title2)
                            .foregroundColor(.olivePrimary)
                    }
                    
                    Text(action.title)
                        .font(.subheadline)
                        .fontWeight(.medium)
                }
            }
        }
    }
}

#Preview {
    
    QuickActionsView()
        .padding()
}
