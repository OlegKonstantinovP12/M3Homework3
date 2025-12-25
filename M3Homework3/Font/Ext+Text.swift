//
//  Ext+Text.swift
//  M3Homework3
//
//  Created by Oleg Konstantinov on 23.12.2025.
//

import SwiftUI

enum DMSans: String {
    case regular = "DMSans-Regular"
    case medium = "DMSans-Medium"
}

extension Text {
    func dmSans(_ font: DMSans, _ size: CGFloat) -> some View {
        self
            .font(.custom(font.rawValue, size: size))
    }
}
