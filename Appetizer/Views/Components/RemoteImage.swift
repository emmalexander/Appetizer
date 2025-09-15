//
//  RemoteImage.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 09/11/2024.
//

import SwiftUI

final class ImageLoader: ObservableObject {
    @Published var image: Image?
    
    func loadImage(from url: String) {
        NetworkManager.shared.downloadImage(from: url) { uiImage in
            guard let uiImage else { return }
            DispatchQueue.main.async {
                self.image = Image(uiImage: uiImage)
            }
        }
    }
}

struct RemoteImage: View {
    var image: Image?
    
    var body: some View {
        image?.resizable() ?? Image("food-placeholder").resizable()
    }
}

struct AppetizerRemoteImage: View {
    
    @StateObject var imageLoader = ImageLoader()
    let urlString: String
    
    var body: some View {
        RemoteImage(image: imageLoader.image)
            .onAppear { imageLoader.loadImage(from: urlString) }
    }
}
