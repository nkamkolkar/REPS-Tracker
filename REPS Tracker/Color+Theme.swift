//
//  Color+Theme.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/11/25.
//


import SwiftUI

extension Color {
    static let repsPrimary = Color(hex: "#806EC7")
    static let repsSecondary = Color(hex: "#66ADEE")
    static let repsText = Color(hex: "#2F2F2F")
    static let repsAccent = Color(hex: "#A48DFF")
    static let repsCard = Color(.secondarySystemGroupedBackground)

    static let repsBackground = Color("repsBackground") // can customize for light/dark
    static let repsError = Color.red
}


extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let r, g, b: UInt64
        (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: 1
        )
    }
}

