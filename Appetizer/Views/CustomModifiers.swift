//
//  CustomModifiers.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 24/11/2024.
//

import SwiftUI

struct StandardButtonStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .buttonStyle(.bordered)
            .tint(.brandPrimary)
            .controlSize(.large)
    }
}

extension View {
    func standardButtonStyle() -> some View {
        modifier(StandardButtonStyle())
    }
}
