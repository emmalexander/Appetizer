//
//  ContentView.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 22/10/2024.
//

import SwiftUI

struct AppetizerTabView: View {
    
    @EnvironmentObject var order: Order
    
    var body: some View {
        TabView {
            AppetizerListView()
                .tabItem {
//                    Image(systemName: "house")
//                        .environment(\.symbolVariants, .none)
                    
                    Label("Home", systemImage: "house")
                }
            
            AccountView()
                .tabItem {
//                    Image(systemName: "person")
//                        .environment(\.symbolVariants, .none)
                    
                    Label("Account", systemImage: "person")
                }
            
            OrderView()
                .tabItem {
//                    Image(systemName: "bag")
//                        .environment(\.symbolVariants, .none)
                    
                    Label("Order", systemImage: "bag")
                }
                .badge(order.items.count)
        }
    }
}

#Preview {
    AppetizerTabView()
}
