//
//  DashboardView.swift
//  OlivePay
//
//  Created by Shivanand Koli on 27/05/26.
//

import SwiftUI

struct DashboardView: View {
    
    @StateObject private var viewModel = DashboardViewModel()
    
    var body: some View {
        
        NavigationView {
            
            ScrollView(showsIndicators: false) {
                
                VStack(spacing: 24) {
                    
                    // MARK: - Balance Card
                    
                    BalanceCardView(
                        accountHolderName: viewModel.accountHolderName,
                        balance: viewModel.accountBalance
                    )
                    
                    
                    // MARK: - Quick Actions
                    
                    VStack(alignment: .leading, spacing: 16) {
                        
                        Text("Quick Actions")
                            .font(.title3)
                            .fontWeight(.bold)
                        
                        QuickActionsView()
                    }
                    
                    
                    // MARK: - Transactions
                    
                    VStack(alignment: .leading, spacing: 16) {
                        
                        HStack {
                            
                            Text("Recent Transactions")
                                .font(.title3)
                                .fontWeight(.bold)
                            
                            Spacer()
                            
                            Button("View All") {
                                
                            }
                            .foregroundColor(.olivePrimary)
                        }
                        
                        CardView {
                            
                            VStack(spacing: 0) {
                                
                                ForEach(viewModel.transactions) { transaction in
                                    
                                    TransactionRowView(
                                        transaction: transaction
                                    )
                                    
                                    Divider()
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .background(Color.oliveBackground)
            .navigationTitle("Dashboard")
        }
    }
}

#Preview {
    DashboardView()
}
