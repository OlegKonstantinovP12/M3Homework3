//
//  PopularView.swift
//  M3Homework3
//
//  Created by Oleg Konstantinov on 25.12.2025.
//

import SwiftUI

struct PopularView: View {
    var title: String
    var image: Image
    var day: String
    var time: String
    var body: some View {
        ZStack(alignment: .bottom) {
            image
                .resizable()
                .scaledToFill()
                
            Rectangle()
                .foregroundStyle(LinearGradient(colors: [.black.opacity(0.0), .black.opacity(0.5)], startPoint: UnitPoint(x: 0.1, y: 0.5), endPoint: .trailing))
                .frame(maxWidth: .infinity)
            
                VStack(alignment: .trailing) {
                    VStack(alignment: .trailing, spacing: 5) {
                        ContentTextView(text: title, typeFont: .medium, size: 24)
                        
                            .multilineTextAlignment(.trailing)
                            .frame(width: 101)
                        
                        
                        VStack(alignment: .trailing, spacing: 3) {
                            PopularButtonIcon(text: day, image: Image(.calendar))
                            PopularButtonIcon(text: time, image: Image(.stopwatch))
                        }
                    }
                    
                    
                    Spacer()
                    
                    Button {
                        
                    } label: {
                        HStack(spacing: 3) {
                            Image(systemName: "play.circle.fill")
                                .resizable()
                                .frame(width: 24, height: 24)
                                .foregroundStyle(.white)
                            ContentTextView(text: "Start Now", size: 14)
                                .lineLimit(1)
                        }
                        .padding(.horizontal, 23)
                        .padding(.vertical, 8)
                        .background(Color(red: 1, green: 1, blue: 1, opacity: 0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                    }
                }
                .padding(EdgeInsets(top: 34, leading: 12, bottom: 12, trailing: 12))
        }
        .frame(width: 162, height: 232)
        .clipShape(RoundedRectangle(cornerRadius: 21))
    }
}
        
#Preview {
    PopularView(title: "Healing Yoga Session", image: Image(.bodyBuilder), day: "1 day", time: "30 min" )
}
