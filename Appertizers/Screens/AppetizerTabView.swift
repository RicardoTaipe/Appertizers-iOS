//
//  ContentView.swift
//  Appertizers
//
//  Created by Ricardo David Taipe Hidalgo on 31/5/25.
//

import SwiftUI

struct AppetizerTabView: View {
    @EnvironmentObject var order: Order
    var body: some View {
        TabView {
            AppetizerListView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }
            AccountView()
                .tabItem {
                    Label("Account", systemImage: "person")
                }
            OrderView()
                .tabItem {
                    Label("Order", systemImage: "bag")
                }
                .badge(order.items.count )
        }
    }
}

#Preview {
    AppetizerTabView()
}
