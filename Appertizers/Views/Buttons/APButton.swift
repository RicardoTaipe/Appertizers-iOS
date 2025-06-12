//
//  APButton.swift
//  Appertizers
//
//  Created by Ricardo David Taipe Hidalgo on 11/6/25.
//

import SwiftUI

struct APButton : View {
    let title: LocalizedStringKey
     
    var body: some View {
        Text(title)
            .font(.title3)
            .fontWeight(.semibold)
            .frame(width: 260, height: 50)
            .foregroundStyle(.white)
            .background(Color.brandPrimary)
            .cornerRadius(10)
    }
}

#Preview {
    APButton(title: "Test title")
}
