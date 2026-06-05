//
//  DashboardViewModel.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import Foundation
import Combine

@MainActor
final class DashboardViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var accountHolderName: String = "Shivanand Koli"
    
    @Published var accountBalance: Double = 125450.75
    
    @Published var transactions: [Transaction] = [
        
        Transaction(
            title: "Amazon Pay",
            amount: 2499,
            date: "Today",
            isDebit: true
        ),
        
        Transaction(
            title: "Salary Credit",
            amount: 85000,
            date: "Yesterday",
            isDebit: false
        ),
        
        Transaction(
            title: "Swiggy",
            amount: 540,
            date: "Yesterday",
            isDebit: true
        ),
        
        Transaction(
            title: "Netflix",
            amount: 799,
            date: "24 May",
            isDebit: true
        )
    ]
}
