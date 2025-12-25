//
//  PopularButtonIcon.swift
//  M3Homework3
//
//  Created by Oleg Konstantinov on 25.12.2025.
//

import SwiftUI

struct PopularButtonIcon: View {
    var text: String
    var image: Image
    var body: some View {
        HStack(spacing: 3) {
            ContentTextView(text: text, size: 12)
            image
                .resizable()
                .scaledToFit()
                .frame(width: 13, height: 13)
                .foregroundStyle(.white)
            
        }
    }
}

#Preview {
    PopularButtonIcon(text: "30 min", image: Image(.stopwatch))
}
