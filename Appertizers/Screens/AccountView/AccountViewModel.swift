//
//  AccountViewModel.swift
//  Appertizers
//
//  Created by Ricardo David Taipe Hidalgo on 15/6/25.
//

import SwiftUI

final class AccountViewModel: ObservableObject {
    @AppStorage("user") private var userData: Data?

    @Published var user = User()
    @Published var alertItem: AlertItem?

    func saveChanges() {
        guard isValidForm else {
            return
        }

        do {
            let data = try JSONEncoder().encode(user)
            userData = data
            alertItem = AlertContext.userSaveSuccess
        } catch {
            alertItem = AlertContext.invalidUserData
        }
    }

    func retrievedUserData() {
        if let userData = userData {
            do {
                user = try JSONDecoder().decode(User.self, from: userData)
            } catch {
                alertItem = AlertContext.invalidUserData
            }
        }
    }

    var isValidForm: Bool {
        guard
            !user.firstName.isEmpty && !user.lastName.isEmpty
                && !user.email.isEmpty
        else {
            alertItem = AlertContext.invalidForm
            return false
        }

        guard user.email.isValidEmail else {
            alertItem = AlertContext.invalidEmail
            return false
        }
        return true
    }
}
