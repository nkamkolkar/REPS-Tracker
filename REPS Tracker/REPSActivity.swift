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
class REPSActivity {
    @Attribute(.unique) var id: UUID
    var startTime: Date
    var endTime: Date?
    var activityDescription: String
    var category: REPSCategoryTag?  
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
        id: UUID = UUID(),
        startTime: Date = .now,
        activityDescription: String,
        category: REPSCategoryTag?,
        notes: String? = nil,
        isExported: Bool = false
    ) {
        self.id = id
        self.startTime = startTime
        self.activityDescription = activityDescription
        self.category = category
        self.notes = notes
        self.isExported = isExported
    }
}

