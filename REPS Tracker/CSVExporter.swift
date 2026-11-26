import Foundation
import UniformTypeIdentifiers
import SwiftUI

struct CSVExporter {
    static func makeCSV(from activities: [REPSActivity]) -> String {
        var lines: [String] = []
        // Header
        lines.append("Start Time,End Time,Duration Minutes,Category,Description,Property")
        let df = ISO8601DateFormatter()
        for a in activities {
            let start = df.string(from: a.startTime)
            let end = a.endTime.map { df.string(from: $0) } ?? ""
            let duration = a.durationMinutes.map(String.init) ?? ""
            let category = a.category?.name.replacingOccurrences(of: ",", with: " ") ?? ""
            let desc = a.activityDescription.replacingOccurrences(of: ",", with: " ")
            let property = a.property?.name.replacingOccurrences(of: ",", with: " ") ?? ""
            let row = "\(start),\(end),\(duration),\(category),\(desc),\(property)"
            lines.append(row)
        }
        return lines.joined(separator: "\n")
    }

    static func defaultFilename() -> String {
        let df = DateFormatter()
        df.dateFormat = "yyyyMMdd_HHmm"
        return "REPS_\(df.string(from: Date())).csv"
    }
}

struct ActivityCSVDocument: FileDocument {
    static var readableContentTypes: [UTType] { [.commaSeparatedText] }
    static var writableContentTypes: [UTType] { [.commaSeparatedText] }

    var data: Data

    init(data: Data) { self.data = data }

    init(configuration: ReadConfiguration) throws {
        self.data = configuration.file.regularFileContents ?? Data()
    }

    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        return .init(regularFileWithContents: data)
    }
}
