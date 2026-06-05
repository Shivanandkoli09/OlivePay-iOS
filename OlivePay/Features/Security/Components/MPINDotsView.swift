//
//  MPINDotsView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 28/05/26.
//

import SwiftUI

struct MPINDotsView: View {
    
    let pinCount: Int
    
    var body: some View {
        
        HStack(spacing: 20) {
            
            ForEach(0..<4, id: \.self) { index in
                
                Circle()
                    .fill(
                        index < pinCount
                        ? Color.olivePrimary
                        : Color.gray.opacity(0.3)
                    )
                    .frame(width: 18, height: 18)
            }
        }
    }
}

#Preview {
    
    MPINDotsView(pinCount: 2)
}
