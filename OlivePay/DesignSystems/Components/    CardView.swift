//
//      CardView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct CardView<Content: View>: View {
    
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        
        VStack {
            content
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .shadow(
            color: .black.opacity(0.05),
            radius: 10,
            x: 0,
            y: 4
        )
    }
}

#Preview {
    
    CardView {
        
        VStack(alignment: .leading) {
            
            Text("Account Balance")
                .font(.headline)
            
            Text("₹ 25,000")
                .font(.largeTitle)
                .fontWeight(.bold)
        }
    }
    .padding()
}
