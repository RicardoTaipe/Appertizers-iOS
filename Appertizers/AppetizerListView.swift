//
//  AppetizerListView.swift
//  Appertizers
//
//  Created by Ricardo David Taipe Hidalgo on 31/5/25.
//

import SwiftUI

struct AppetizerListView: View {
    var body: some View {
        NavigationView {
            List(MockData.appetizers) { appetizer in
                AppetizerListCell(appetizer: appetizer)
            }.navigationTitle("🍟 Appetizers")
        }
    }
}

#Preview {
    AppetizerListView()
}
