//
//  ActivityRow.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//


import SwiftUI

struct ActivityRow: View {
    let activity: REPSActivity

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(activity.activityDescription)
                .font(.headline)

            if activity.property == nil {
                Text("Assign a property to export")
                    .font(.caption2)
                    .foregroundColor(.red)
            }

            HStack {
                Text(activity.category?.name ?? "Uncategorized")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Text("·")
                    .foregroundColor(.secondary)

                Text(activity.property?.name ?? "No Property")
                    .font(.subheadline)
                    .foregroundColor(activity.property == nil ? .red : .secondary)

                Spacer()

                if let duration = activity.durationMinutes {
                    Text("\(duration) min")
                        .font(.subheadline)
                }
            }

            Text(activity.startTime.formatted(date: .abbreviated, time: .shortened))
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding(.vertical, 6)
    }
}
