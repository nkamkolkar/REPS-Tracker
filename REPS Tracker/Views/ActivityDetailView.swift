//
//  ActivityDetailView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//

import SwiftUI
import SwiftData
import UniformTypeIdentifiers

struct ActivityDetailView: View {
    let activity: REPSActivity

    @Environment(\.modelContext) private var context

    @Query(sort: [SortDescriptor(\REPSProperty.name)])
    private var allProperties: [REPSProperty]

    @State private var selectedProperty: REPSProperty?

    var body: some View {
        Form {
            Section("Property") {
                Picker("Assigned Property", selection: $selectedProperty) {
                    Text("Select Property").tag(Optional<REPSProperty>(nil))
                    ForEach(allProperties) { prop in
                        Text(prop.name).tag(Optional(prop))
                    }
                }
                .pickerStyle(.menu)
                .onChange(of: selectedProperty) { newValue in
                    activity.property = newValue
                    try? context.save()
                }

                if activity.property == nil {
                    Text("Required for export. Assign a property to this activity.")
                        .font(.caption)
                        .foregroundStyle(.red)
                }
            }

            Section {
                Group {
                    Text("Activity Description")
                        .font(.headline)
                    Text(activity.activityDescription)
                        .font(.body)
                }

                Divider()

                Group {
                    Text("Category")
                        .font(.headline)

                    HStack(spacing: 8) {
                        if let iconName = activity.category?.iconName {
                            Image(systemName: iconName)
                                .foregroundStyle(.primary)
                        }

                        Text(activity.category?.name ?? "Uncategorized")
                            .font(.body)
                    }
                }

                Divider()

                Group {
                    Text("Start Time")
                        .font(.headline)
                    Text(formattedDate(activity.startTime))
                        .font(.body)

                    if let end = activity.endTime {
                        Text("End Time")
                            .font(.headline)
                        Text(formattedDate(end))
                            .font(.body)

                        Text("Duration")
                            .font(.headline)
                        Text("\(activity.durationMinutes ?? 0) minutes")
                            .font(.body)
                    } else {
                        Text("End Time")
                            .font(.headline)
                        Text("Ongoing")
                            .font(.body)
                    }
                }
            }
        }
        .onAppear {
            selectedProperty = activity.property
        }
        .navigationTitle("Activity Details")
    }

    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.timeZone = TimeZone.current

        let timeZoneAbbr = TimeZone.current.abbreviation() ?? ""
        return "\(formatter.string(from: date)) \(timeZoneAbbr)"
    }
}
