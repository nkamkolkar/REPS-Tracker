//
//  REPSCategoryTag.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/6/25.
//


import Foundation
import SwiftData

@Model
final class REPSCategoryTag: Identifiable {
    @Attribute(.unique) var id: UUID
    var name: String
    var iconName: String

    init(name: String, iconName: String = "tag") {
        self.id = UUID()
        self.name = name
        self.iconName = iconName
    }
}
