//
//  CustomModifiers.swift
//  Appertizers
//
//  Created by Ricardo David Taipe Hidalgo on 16/6/25.
//

import SwiftUI

struct StandardButtonStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .buttonStyle(.bordered)
            .tint(.brandPrimary)
            .controlSize(.large)
    }
}
