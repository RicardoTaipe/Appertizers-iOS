//
//  OrderView.swift
//  Appertizers
//
//  Created by Ricardo David Taipe Hidalgo on 31/5/25.
//

import SwiftUI

struct OrderView: View {
    @State private var orderItems: [Appetizer] = MockData.orderItems
    
    var body: some View {
        NavigationView {
            VStack {
                List {
                    ForEach(orderItems) { appetizer in
                        AppetizerListCell(appetizer: appetizer)
                    }.onDelete(perform: deleteItems)
                }.listStyle(PlainListStyle() )
                Button {
                    
                } label: {
                    APButton(title: "$99.99 - Place Order")
                }.padding(.bottom, 25)
            }
            .navigationTitle("🧾 Order")
        }
    }
    
    func deleteItems(at offsets: IndexSet){
        orderItems.remove(atOffsets: offsets )
    }
}

#Preview {
    OrderView()
}
