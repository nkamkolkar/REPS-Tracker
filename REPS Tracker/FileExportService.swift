//
//  FileExportService.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//


import Foundation
import SwiftData

class FileExportService {
    static func exportToCSV(activities: [REPSActivity]) throws {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"

        var csv = "Start Time,End Time,Duration (min),Description,Category,Start Location,End Location,Notes\n"

        for activity in activities {
            let start = formatter.string(from: activity.startTime)
            let end = activity.endTime.map { formatter.string(from: $0) } ?? ""
            let duration = activity.durationMinutes.map { "\($0)" } ?? ""
            let desc = activity.activityDescription.replacingOccurrences(of: ",", with: " ")
            let cat = activity.category?.name
            let sLoc = activity.startLocationName ?? ""
            let eLoc = activity.endLocationName ?? ""
            let notes = activity.notes?.replacingOccurrences(of: ",", with: " ") ?? ""

            csv += "\(start),\(end),\(duration),\(desc),\(cat),\(sLoc),\(eLoc),\(notes)\n"
        }

        let data = csv.data(using: .utf8)!
        let fileName = "REPS_\(Date.now.ISO8601Format().prefix(10)).csv"

        let directory = FileManager.default.url(forUbiquityContainerIdentifier: nil)?
            .appendingPathComponent("Documents/REPS Tracker/Exports", isDirectory: true)

        try FileManager.default.createDirectory(at: directory!, withIntermediateDirectories: true)
        let fileURL = directory!.appendingPathComponent(fileName)

        try data.write(to: fileURL)
        print("Exported to:", fileURL)
    }
}
