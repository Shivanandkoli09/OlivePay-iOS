//
//  OlivePayApp.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

//import SwiftUI
//import CoreData
//
//@main
//struct OlivePayApp: App {
//    let persistenceController = PersistenceController.shared
//
//    var body: some Scene {
//        WindowGroup {
//            ContentView()
//                .environment(\.managedObjectContext, persistenceController.container.viewContext)
//        }
//    }
//}



import SwiftUI

@main
struct OlivePayApp: App {
    
    @StateObject private var sessionManager = SessionManager.shared
    
    var body: some Scene {
        
        WindowGroup {
            
            Group {
                
                // MARK: - Not Logged In
                
                if !sessionManager.isAuthenticated {
                    
                    LoginView()
                    
                    
                // MARK: - MPIN Not Verified
                    
                } else if !sessionManager.isMPINVerified {
                    
                    if MPINManager.shared.isMPINSet() {
                        
                        VerifyMPINView()
                        
                    } else {
                        
                        SetupMPINView()
                    }
                    
                    
                // MARK: - Fully Authenticated
                    
                } else {
                    
                    MainTabView()
                }
            }
        }
    }
}
