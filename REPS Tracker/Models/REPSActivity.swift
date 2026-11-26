//
//  REPSActivity.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//

import Foundation
import SwiftData
import CoreLocation

@Model
final class REPSActivity {
    var startTime: Date
    var endTime: Date?
    var activityDescription: String
    var category: REPSCategoryTag?
    //@Relationship(inverse: \REPSProperty.activities)
    var property: REPSProperty?
    var notes: String?

    // Location Info
    var startLocationName: String?
    var endLocationName: String?
    var startLatitude: Double?
    var startLongitude: Double?
    var endLatitude: Double?
    var endLongitude: Double?

    // Voice transcription
    var voiceInput: String?

    // Export status
    var isExported: Bool

    var durationMinutes: Int? {
        guard let endTime else { return nil }
        return Int(endTime.timeIntervalSince(startTime) / 60)
    }

    init(
        startTime: Date = .now,
        activityDescription: String,
        category: REPSCategoryTag?,
        property: REPSProperty? = nil,
        notes: String? = nil,
        isExported: Bool = false
    ) {
        self.startTime = startTime
        self.activityDescription = activityDescription
        self.category = category
        self.property = property
        self.notes = notes
        self.isExported = isExported
    }
}
