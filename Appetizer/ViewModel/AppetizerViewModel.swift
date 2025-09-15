//
//  AppetizerViewModel.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 29/10/2024.
//

import Foundation

@MainActor
class AppetizerViewModel: ObservableObject{
    @Published var appetizers: [Appetizer] = []
    @Published var alertItem: AlertItem?
    @Published var isLoading = false
    @Published var isShowingDetail: Bool = false
    @Published var appetizer: Appetizer?

    
    
//    func getAppetizers() {
//        isLoading = true
//        NetworkManager.shared.getAppetizers(completion: { result in
//            DispatchQueue.main.async {
//                self.isLoading = false
//                switch result {
//                case .success(let appetizers):
//                    self.appetizers = appetizers
//                case .failure(let error):
//                    switch error {
//                    case .invalidData:
//                        self.alertItem = AlertContext.invalidData
//                    case .invalidURL:
//                        self.alertItem = AlertContext.invalidURL
//                    case .invalidResponse:
//                        self.alertItem = AlertContext.invalidResponse
//                    case .unableToCompleteRequest:
//                        self.alertItem = AlertContext.unableToCompleteRequest
//                    }
//                    //alertItem = AlertCo
//                    //print("Error fetching appetizers: \(error.localizedDescription)")
//                }
//            }
//        })
//    }
  
    func getAppetizers() {
        isLoading = true
        Task{
            do {
                appetizers = try await NetworkManager.shared.getAppetizers()
                isLoading = false
            } catch {
                isLoading = false
                if let apError = error as? APError {
                    switch apError {
                    case .invalidData:
                        alertItem = AlertContext.invalidData
                    case .invalidURL:
                        alertItem = AlertContext.invalidURL
                    case .invalidResponse:
                        alertItem = AlertContext.invalidResponse
                    case .unableToCompleteRequest:
                        alertItem = AlertContext.unableToCompleteRequest
                    }
                } else {
                    alertItem = AlertContext.genericError
                }
            }
        }
    }
    
}
