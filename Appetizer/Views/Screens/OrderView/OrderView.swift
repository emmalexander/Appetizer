//
//  OrderView.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 22/10/2024.
//

import SwiftUI

struct OrderView: View {
    @EnvironmentObject var order: Order
    private var viewModel = AppetizerViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                VStack {
                    List {
                        ForEach(order.items) { appetizer in
                            AppetizerListCellView(appetizer: appetizer)
                                .onTapGesture {
                                    viewModel.isShowingDetail = true
                                    viewModel.appetizer = appetizer
                                }
                        }
                        .onDelete(perform: order.deleteItem)
                    }
                    
                    Button{
                        
                    } label: {
//                        APButton(title: "$\(order.totalPrice, specifier: "%.2f") - Place Order")
                        Text("$\(order.totalPrice, specifier: "%.2f") - Place Order")
                    }
                    .modifier(StandardButtonStyle())
                    .padding(.bottom, 25)
                    
                }
                .listStyle(.plain)
                
                if order.items.isEmpty {
                    EmptyState(imageName: "empty-order", message: "You don't have any order. Please add some appetizers to your cart.")
                }
                
            }
            .navigationTitle("🧾 Orders")
        }
    }
}

#Preview {
    OrderView()
}
