//
//  AppetizerListView.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 22/10/2024.
//

import SwiftUI

struct AppetizerListView: View {
    /// If you are passing the viewModel to another view you use @ObservedObject
    @StateObject var viewModel = AppetizerViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                List(viewModel.appetizers) { appetizer in
                    AppetizerListCellView(appetizer: appetizer)
                        //.listRowSeparator(.hidden)
                        // .listRowSeparatorTint(.brandPrimary)
                        .onTapGesture {
                            viewModel.isShowingDetail = true
                            viewModel.appetizer = appetizer
                        }
                }
                .listStyle(.plain)
                .navigationTitle("🍎 Appetizers")
                .blur(radius: viewModel.isShowingDetail ? 20 : 0)
                .disabled(viewModel.isShowingDetail)
                
                if viewModel.isShowingDetail {
                    AppetizerDetailsDialog(appetizer: viewModel.appetizer!, isShowingDetail: $viewModel.isShowingDetail)
                }
                
                if viewModel.isLoading && viewModel.appetizers.isEmpty {
                    //ProgressView()
                    LoadingView()
                }
            }
            
        }
        .task {
            viewModel.getAppetizers()
        }
        .alert(item: $viewModel.alertItem) { alertItem in
            Alert(title: alertItem.title,
                  message: alertItem.message,
                  dismissButton: alertItem.dismissButton)
        }
    }
}

#Preview {
    AppetizerListView()
}
