//
//  APButton.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 19/11/2024.
//

import SwiftUI

struct APButton: View {
    let title: LocalizedStringKey
    var body: some View {
        Text(title)
            .font(.title3)
            .fontWeight(.semibold)
            .frame(width: 260, height: 50)
            .foregroundColor(.white)
            .background(.brandPrimary)
            .cornerRadius(12)
    }
}

#Preview {
    APButton(title: "Test title")
}
