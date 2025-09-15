//
//  AsyncImage.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 13/11/2024.
//
import SwiftUI

struct AsyncImage<Placeholder: View>: View {
    @StateObject private var loader: ImageLoaderNew
    
    private let placeholder: Placeholder
    private let image: (UIImage) -> Image
    
    init(  url: URL,
           @ViewBuilder placeholder: () -> Placeholder,
           @ViewBuilder image: @escaping (UIImage) -> Image = Image.init(uiImage:)
    ) {
        self.placeholder = placeholder()
        self.image = image
        _loader = StateObject(wrappedValue: ImageLoaderNew(url: url, cache: Environment(\.imageCache).wrappedValue))
    }
    
    var body: some View {
        content
            .onAppear(perform: loader.load)
    }
    
    private var content: some View {
        Group {
            if loader.image != nil {
                image(loader.image!)
            } else {
                placeholder
            }
        }
    }
}
