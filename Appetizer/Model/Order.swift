//
//  Order.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 24/11/2024.
//

import Foundation

final class Order: ObservableObject {
    @Published var items: [Appetizer] = []
        
    func addToOrderList(_ appetizer: Appetizer) {
        items.append(appetizer)
    }
    
    var totalPrice: Double {
        items.reduce(0) { $0 + $1.price }
    }

    func deleteItem(at index: IndexSet) {
        items.remove(atOffsets: index)
    }
}
