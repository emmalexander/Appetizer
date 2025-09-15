//
//  Untitled.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 07/11/2024.
//

import SwiftUI

struct ActivityIndicator: UIViewRepresentable {
    func makeUIView(context: Context) -> UIActivityIndicatorView {
        let activityIndicatorView = UIActivityIndicatorView(style: .large)
        activityIndicatorView.color = UIColor.brandPrimary
        activityIndicatorView.startAnimating()
        return activityIndicatorView
    }
    
    func updateUIView(_ uiView: UIActivityIndicatorView, context: Context) {
       
    }
}

struct LoadingView: View {
    var body: some View {
//        ActivityIndicator()
        ProgressView("Loading...")
            .progressViewStyle(CircularProgressViewStyle(tint: .brandPrimary))
            .scaleEffect(1.3)
            
    }
}
