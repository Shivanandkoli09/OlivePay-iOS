//
//  ProfileView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct ProfileView: View {
    
    @ObservedObject private var sessionManager = SessionManager.shared
    
    var body: some View {
        
        NavigationView {
            
            VStack(spacing: 24) {
                
                Spacer()
                
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.olivePrimary)
                
                Text("Shivanand Koli")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("iOS Developer")
                    .foregroundColor(.gray)
                
                
                PrimaryButton(title: "Logout") {
                    sessionManager.logout()
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView()
}
