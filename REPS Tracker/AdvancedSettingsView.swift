import SwiftUI
import SwiftData
import UniformTypeIdentifiers
import UIKit

struct AdvancedSettingsView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.openURL) private var openURL

    @Query(sort: [SortDescriptor(\REPSProperty.name)]) private var properties: [REPSProperty]
    @Query(sort: [SortDescriptor(\REPSActivity.startTime, order: .reverse)]) private var activities: [REPSActivity]

    @State private var iCloudAvailable: Bool? = nil

    @State private var isExporting = false
    @State private var exportDocument = ActivityCSVDocument(data: Data())

    var body: some View {
        Form {
            Section("iCloud Drive & Export") {
                HStack {
                    Image(systemName: iCloudAvailable == true ? "icloud" : "icloud.slash")
                        .foregroundStyle(iCloudAvailable == true ? .blue : .red)
                    VStack(alignment: .leading, spacing: 2) {
                        Text(iCloudAvailable == true ? "iCloud Drive Available" : "iCloud Drive Unavailable")
                        Text("Use Export to save to Files/iCloud Drive.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                Button("Authorize iCloud Drive") {
                    checkICloud()
                    if iCloudAvailable != true {
                        if let url = URL(string: UIApplication.openSettingsURLString) {
                            openURL(url)
                        }
                    }
                }

                Button("Export Activities CSV") {
                    let csv = CSVExporter.makeCSV(from: activities)
                    exportDocument = ActivityCSVDocument(data: csv.data(using: .utf8) ?? Data())
                    isExporting = true
                }
                .disabled(activities.isEmpty)
            }

            Section("Properties") {
                if properties.isEmpty {
                    Text("No properties yet. Add one below.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(properties) { prop in
                        Text(prop.name)
                    }
                }

                NavigationLink(destination: PropertyManagerView()) {
                    Label("Manage Properties", systemImage: "building.2")
                }
            }
        }
        .navigationTitle("Settings")
        .onAppear { checkICloud() }
        .fileExporter(
            isPresented: $isExporting,
            document: exportDocument,
            contentType: .commaSeparatedText,
            defaultFilename: CSVExporter.defaultFilename()
        ) { result in
            switch result {
            case .success:
                break
            case .failure(let error):
                print("Export failed: \(error)")
            }
        }
    }

    private func checkICloud() {
        iCloudAvailable = FileManager.default.ubiquityIdentityToken != nil
    }
}

#Preview {
    NavigationStack { AdvancedSettingsView() }
        .modelContainer(for: [REPSActivity.self, REPSCategoryTag.self, REPSProperty.self])
}
