//
//  HeaderView.swift
//  M3Homework3
//
//  Created by Oleg Konstantinov on 23.12.2025.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 0) {
                ContentTextView(text: "Welcome Back👋🏻", color: .seaGray)
                ContentTextView(text: "Willy Draw", typeFont: .medium, size: 28, color: .black)
            }
            Spacer()
            Button {
                
            } label: {
                Image(.bell)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                    .foregroundStyle(.white)
                    .padding(12)
                    .background(.black)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }

        }
    }
}

#Preview {
    HeaderView()
}
