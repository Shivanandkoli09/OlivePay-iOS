//
//  MainTabView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct MainTabView: View {
    
    var body: some View {
        
        TabView {
            
            DashboardView()
                .tabItem {
                    
                    Image(systemName: "house.fill")
                    Text("Home")
                }
            
            
            Text("Payments")
                .tabItem {
                    
                    Image(systemName: "arrow.left.arrow.right")
                    Text("Payments")
                }
            
            
            Text("Cards")
                .tabItem {
                    
                    Image(systemName: "creditcard.fill")
                    Text("Cards")
                }
            
            
            ProfileView()
                .tabItem {
                    
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
        }
        .tint(.olivePrimary)
    }
}

#Preview {
    MainTabView()
}
