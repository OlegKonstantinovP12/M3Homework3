//
//  ContentTextView.swift
//  M3Homework3
//
//  Created by Oleg Konstantinov on 25.12.2025.
//

import SwiftUI

struct ContentTextView: View {
    var text: String
    var typeFont: DMSans = .regular
    var size: CGFloat = 16
    var color: Color = .white
    var body: some View {
        Text(text)
            .dmSans(typeFont, size)
            .foregroundStyle(color)
    }
}

#Preview {
    ContentTextView(text: "Hello")
}
