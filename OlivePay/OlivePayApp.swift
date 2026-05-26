//
//  OlivePayApp.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI
import CoreData

@main
struct OlivePayApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
