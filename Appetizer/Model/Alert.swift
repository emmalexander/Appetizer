//
//  Alert.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 04/11/2024.
//

import SwiftUI

struct AlertItem: Identifiable{
    let id: UUID = UUID()
    let title: Text
    let message: Text
    let dismissButton: Alert.Button
}

struct AlertContext {
    //MARK: - Network Alerts
    static let invalidData: AlertItem = AlertItem(title: Text("Server Error"),
                                                         message: Text("The data received from the server is invalid. Please contact suport."),
                                                         dismissButton: .default(Text("OK")))
    
    static let invalidResponse: AlertItem = AlertItem(title: Text("Server Error"),
                                                         message: Text("Invalid response from the server. Please try again later or contact suport."),
                                                         dismissButton: .default(Text("OK")))
    
    static let invalidURL: AlertItem = AlertItem(title: Text("Server Error"),
                                                         message: Text("There was an issue connecting to the server. If this problem persists, please contact suport."),
                                                         dismissButton: .default(Text("OK")))
    
    static let unableToCompleteRequest: AlertItem = AlertItem(title: Text("Server Error"),
                                                         message: Text("Unable to complete the request at this time. Please check your internet connection."),
                                                         dismissButton: .default(Text("OK")))
    
    static let genericError: AlertItem = AlertItem(title: Text("Server Error"),
                                                         message: Text("Something went wrong. Please try again later or contact suport."),
                                                         dismissButton: .default(Text("OK")))
    
    //MARK: - Account  Alerts
    
    static let emptyFirstName: AlertItem = AlertItem(title: Text("Invalid Field"),
                                                         message: Text("First Name cannot be empty."),
                                                         dismissButton: .default(Text("OK")))
    
    static let emptyLastName: AlertItem = AlertItem(title: Text("Invalid Field"),
                                                         message: Text("Last Name cannot be empty."),
                                                         dismissButton: .default(Text("OK")))
    
    static let emptyEmail: AlertItem = AlertItem(title: Text("Invalid Field"),
                                                         message: Text("Email cannot be empty."),
                                                         dismissButton: .default(Text("OK")))
    
    static let invalidEmail: AlertItem = AlertItem(title: Text("Invalid Field"),
                                                         message: Text("You entered an invalid email address."),
                                                         dismissButton: .default(Text("OK")))
    
    static let userSaveSuccess: AlertItem = AlertItem(title: Text("Profile Updated"),
                                                         message: Text("Your user data has been updated successfully."),
                                                         dismissButton: .default(Text("OK")))
    
    static let userSaveError: AlertItem = AlertItem(title: Text("Profile Update Error"),
                                                         message: Text("An error occurred while updating your user data. Please try again later."),
                                                         dismissButton: .default(Text("OK")))
}
