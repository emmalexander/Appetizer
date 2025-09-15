//
//  AccountViewModel.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 19/11/2024.
//

import SwiftUI

class AccountViewModel: ObservableObject {
    
    @AppStorage("user") private var userStorage: Data?
    
    @Published var user = User()
    
    @Published var alertItem: AlertItem?
    
    
    func saveChanges() {
        guard isFormValid else { return }
        
        do {
            let data = try JSONEncoder().encode(user)
            userStorage = data
            alertItem = AlertContext.userSaveSuccess
        } catch {
            alertItem = AlertContext.userSaveError
        }
    }
    
    func retrieveData() {
        guard let userData = userStorage else { return }
        
        do {
            let user = try JSONDecoder().decode(User.self, from: userData)
            self.user = user
        } catch {
            alertItem = AlertContext.invalidData
        }
    }
    
    var isFormValid: Bool {
        guard !user.firstName.isEmpty && !user.lastName.isEmpty && !user.email.isEmpty else {
            if user.firstName.isEmpty {
                self.alertItem = AlertContext.emptyFirstName
            }
            if user.lastName.isEmpty {
                self.alertItem = AlertContext.emptyLastName
            }
            if user.email.isEmpty {
                self.alertItem = AlertContext.emptyEmail
            }
            return false
        }
        
        guard user.email.isValidEmail else {
            self.alertItem = AlertContext.invalidEmail
            return false
        }
                
        return true
    }
}
