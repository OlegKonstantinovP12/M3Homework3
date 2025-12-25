//
//  RecommendationView.swift
//  M3Homework3
//
//  Created by Oleg Konstantinov on 25.12.2025.
//

import SwiftUI

struct RecommendationView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 23) {
            VStack(spacing: 15) {
                ContentTextView(text: "Daily Challange", typeFont: .medium, size: 32)
                
                ContentTextView(text: "Don't let today's challenge slip away!")
            }
            .frame(width: 158)
            
            HStack {
                VStack(alignment: .leading, spacing: 7) {
                    ContentTextView(text: "Take the Challanges",typeFont: .medium, size: 13)
                    HStack(spacing: 10) {
                        RecommendationButtonIcon(image: Image(.stopwatch), text: "20 min")
                        RecommendationButtonIcon(image: Image(.points), text: "100 points")
                    }
                }
                Spacer()
                Button {
                    
                } label: {
                    Image(systemName: "play.circle.fill")
                        .resizable()
                        .frame(width: 37, height: 37)
                        .foregroundStyle(.white)
                }

            }
            .padding(.horizontal, 16)
            .padding(.vertical, 13)
            .background(Color(red: 1, green: 1, blue: 1, opacity: 0.2))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
        }
        .padding(.horizontal, 25)
        .padding(.bottom, 24)
        .padding(.top, 34)
        .background(.bustyBlue)
        .clipShape(RoundedRectangle(cornerRadius: 32))
    }
    
}

#Preview {
    RecommendationView()
}
