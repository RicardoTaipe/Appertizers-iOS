//
//  OrderView.swift
//  Appertizers
//
//  Created by Ricardo David Taipe Hidalgo on 31/5/25.
//

import SwiftUI

struct OrderView: View {
    @EnvironmentObject var order: Order

    var body: some View {
        NavigationView {
            ZStack {
                VStack {
                    List {
                        ForEach(order.items) { appetizer in
                            AppetizerListCell(appetizer: appetizer)
                        }.onDelete(perform: order.deleteItems)
                    }.listStyle(PlainListStyle())
                    Button {

                    } label: {
                        APButton(
                            title:
                                "$\(order.totalPrice, specifier: "%.2f") - Place Order"
                        )
                    }.padding(.bottom, 25)
                }
                if order.items.isEmpty {
                    EmptyState(
                        imageName: "empty-order",
                        message:
                            "You have no items in your  order.\nPlease add some!"
                    )
                }
            }.navigationTitle("🧾 Order")
        }
    }
}

#Preview {
    OrderView()
}
