//
//  Transaction.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import Foundation

struct Transaction: Identifiable {
    
    let id = UUID()
    
    let title: String
    let amount: Double
    let date: String
    let isDebit: Bool
}
