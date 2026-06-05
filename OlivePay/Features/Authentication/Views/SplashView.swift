//
//  SplashView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct SplashView: View {
    
    var body: some View {
        
        ZStack {
            
            Color.olivePrimary
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                Image(systemName: "building.columns.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.white)
                
                Text("OlivePay")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)
                
                Text("Secure Banking")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.8))
            }
        }
    }
}

#Preview {
    SplashView()
}
