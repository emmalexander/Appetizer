//
//  AccountView.swift
//  Appetizer
//
//  Created by Ohiocheoya Emmanuel on 22/10/2024.
//

import SwiftUI

struct AccountView: View {
    @StateObject private var accountVM = AccountViewModel()
    @FocusState private var focus: FormTextField?
    
    enum FormTextField {
        case firstName, lastName, email
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section("Personal Info") {
                    TextField("First Name", text: $accountVM.user.firstName)
                        .focused($focus, equals: .firstName)
                        .onSubmit { focus = .lastName }
                        .submitLabel(.next)
                    
                    TextField("Last Name", text: $accountVM.user.lastName)
                        .focused($focus, equals: .lastName)
                        .onSubmit { focus = .email }
                        .submitLabel(.next)
                    
                    TextField("Email", text: $accountVM.user.email)
                        .focused($focus, equals: .email)
                        .onSubmit { focus = nil }
                        .submitLabel(.continue)
                        .keyboardType(.emailAddress)
                        .disableAutocorrection(true)
                        .autocapitalization(.none)

                    DatePicker("Birthday",
                               selection: $accountVM.user.birthday,
                               in: Date().oneHundredTenYearsAgo ... Date().eighteenYearsAgo,
                               displayedComponents: .date)

                    Button {
                        accountVM.saveChanges()
                    } label: {
                        Text("Save changes")
                            .foregroundColor(.brandPrimary)
                    }
                }
                
                Section("Requests") {
                    Toggle("Extra Napkins", isOn: $accountVM.user.extraNapkins)
                    Toggle("Frequent Refills", isOn: $accountVM.user.frequentRefills)
                }
                .toggleStyle(SwitchToggleStyle(tint: .brandPrimary))
            }
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Button("Dismiss"){ focus = nil }
                }
            }
            .navigationTitle("🙂 Account")
            
            
        }
        .onAppear {
            accountVM.retrieveData()
        }
        .alert(item: $accountVM.alertItem) { alertItem in
            Alert(title: alertItem.title,
                  message: alertItem.message,
                  dismissButton: alertItem.dismissButton)
        }
    }
}

#Preview {
    AccountView()
}
