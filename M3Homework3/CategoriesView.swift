//
//  CategoriesView.swift
//  M3Homework3
//
//  Created by Oleg Konstantinov on 25.12.2025.
//

import SwiftUI

struct CategoriesView: View {
    var image: Image
    var text: String
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 46, height: 46)
            }
            
            .frame(width: 87, height: 84)
            .background(.selago)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            ContentTextView(text: text, color: .sensationalBlack)
        }

    }
}

#Preview {
    CategoriesView(image: Image(.balance), text: "Cardio")
}
