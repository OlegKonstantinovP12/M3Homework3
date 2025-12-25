//
//  RecommendationButtonIcon.swift
//  M3Homework3
//
//  Created by Oleg Konstantinov on 25.12.2025.
//

import SwiftUI

struct RecommendationButtonIcon: View {
    var image: Image
    var text: String
    var body: some View {
        HStack(spacing: 0) {
            image
                .resizable()
                .scaledToFit()
                .frame(width: 17, height: 17)
                .foregroundStyle(.white)
            ContentTextView(text: text, size: 12)
        }
            
    }
}

#Preview {
    RecommendationButtonIcon(image: Image(.stopwatch), text: "20 min")
}
