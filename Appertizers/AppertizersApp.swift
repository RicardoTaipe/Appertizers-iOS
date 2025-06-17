//
//  AppertizersApp.swift
//  Appertizers
//
//  Created by Ricardo David Taipe Hidalgo on 31/5/25.
//

import SwiftUI

@main
struct AppertizersApp: App {
    var order = Order()
    
    var body: some Scene {
        WindowGroup {
            AppetizerTabView().environmentObject (order)
        }
    }
}
