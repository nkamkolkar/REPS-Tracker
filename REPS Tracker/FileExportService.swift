//
//  FileExportService.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//


import Foundation
import SwiftData

class FileExportService {
    private static func csvEscape(_ value: String) -> String {
        // Escape quotes by doubling them and wrap the field in quotes if it contains comma, quote or newline
        var field = value
        if field.contains("\"") {
            field = field.replacingOccurrences(of: "\"", with: "\"\"")
        }
        if field.contains(",") || field.contains("\n") || field.contains("\r") || field.contains("\"") {
            field = "\"" + field + "\""
        }
        return field
    }

    static func exportToCSV(activities: [REPSActivity]) throws -> URL {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"

        var csv = "Start Time,End Time,Duration (min),Description,Category,Start Location,End Location,Notes\n"

        for activity in activities {
            let start = formatter.string(from: activity.startTime)
            let end = activity.endTime.map { formatter.string(from: $0) } ?? ""
            let duration = activity.durationMinutes.map { "\($0)" } ?? ""
            let desc = Self.csvEscape(activity.activityDescription)
            let cat = Self.csvEscape(activity.category?.name ?? "")
            let sLoc = Self.csvEscape(activity.startLocationName ?? "")
            let eLoc = Self.csvEscape(activity.endLocationName ?? "")
            let notes = Self.csvEscape(activity.notes ?? "")

            csv += "\(start),\(end),\(duration),\(desc),\(cat),\(sLoc),\(eLoc),\(notes)\n"
        }

        guard let data = csv.data(using: .utf8) else {
            throw NSError(domain: "FileExportService", code: -2, userInfo: [NSLocalizedDescriptionKey: "Failed to encode CSV data."])
        }

        let fileName = "REPS_\(Date.now.ISO8601Format().prefix(10)).csv"
        let fm = FileManager.default

        // Write to a temporary local file first
        let tempURL = fm.temporaryDirectory.appendingPathComponent(fileName)
        try data.write(to: tempURL, options: .atomic)

        // Attempt iCloud export
        if let containerURL = fm.url(forUbiquityContainerIdentifier: nil) {
            let iCloudDir = containerURL.appendingPathComponent("Documents/REPS Tracker/Exports", isDirectory: true)
            try fm.createDirectory(at: iCloudDir, withIntermediateDirectories: true)

            let iCloudFileURL = iCloudDir.appendingPathComponent(fileName)
            if fm.fileExists(atPath: iCloudFileURL.path) {
                try fm.removeItem(at: iCloudFileURL)
            }
            do {
                try fm.setUbiquitous(true, itemAt: tempURL, destinationURL: iCloudFileURL)
                print("Exported to iCloud:", iCloudFileURL)
                return iCloudFileURL
            } catch {
                // If iCloud move fails, fall through to local fallback
                print("iCloud export failed: \(error.localizedDescription). Falling back to local Documents.")
            }
        }

        // Local Documents fallback
        guard let localDocs = fm.urls(for: .documentDirectory, in: .userDomainMask).first else {
            // Ensure we clean up temp file on failure
            try? fm.removeItem(at: tempURL)
            throw NSError(domain: "FileExportService", code: -3, userInfo: [NSLocalizedDescriptionKey: "Unable to resolve local Documents directory."])
        }

        let localDir = localDocs.appendingPathComponent("REPS Tracker/Exports", isDirectory: true)
        try fm.createDirectory(at: localDir, withIntermediateDirectories: true)

        let localURL = localDir.appendingPathComponent(fileName)
        if fm.fileExists(atPath: localURL.path) {
            try fm.removeItem(at: localURL)
        }
        try fm.moveItem(at: tempURL, to: localURL)
        print("Exported locally:", localURL)
        return localURL
    }
}
