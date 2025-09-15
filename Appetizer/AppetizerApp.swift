//
//  AppetizerApp.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 22/10/2024.
//

import SwiftUI

@main
struct AppetizerApp: App {
    var order = Order()
    
    var body: some Scene {
        WindowGroup {
            AppetizerTabView().environmentObject(order)
        }
    }
}
