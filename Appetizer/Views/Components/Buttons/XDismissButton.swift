//
//  XDismissButton.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 19/11/2024.
//

import SwiftUI

struct XDismissButton: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.white)
                .frame(width: 30, height:  30)
                .opacity(0.6)
            
            Image(systemName: "xmark")
                .imageScale(.small)
                .foregroundColor(.black)
                .frame(width: 44,height: 44)
            
        }
    }
}

#Preview {
    XDismissButton()
}
