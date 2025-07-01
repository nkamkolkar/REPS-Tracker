//
//  ActivityDetailView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//

import SwiftUI
import SwiftData

struct ActivityDetailView: View {
    let activity: REPSActivity

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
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

            Spacer()
        }
        .padding()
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
