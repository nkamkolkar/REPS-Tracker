//
//  REPSProperty.swift
//  REPS Tracker
//
//  Created by Assistant on 5/19/26.
//

import Foundation
import SwiftData

@Model
class REPSProperty: Identifiable {
    var name: String

    // Inverse relationship to activities
    @Relationship(inverse: \REPSActivity.property) var activities: [REPSActivity] = []

    init(name: String) {
        self.name = name
    }
}
