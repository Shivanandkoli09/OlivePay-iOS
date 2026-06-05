//
//      LoadingView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct LoadingView: View {
    
    var body: some View {
        
        VStack(spacing: 16) {
            
            ProgressView()
                .scaleEffect(1.3)
            
            Text("Loading...")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .padding()
    }
}

#Preview {
    LoadingView()
}
