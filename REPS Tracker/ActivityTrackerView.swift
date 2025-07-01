//
//  ActivityTrackerView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//

import SwiftUI
import SwiftData

struct ActivityTrackerView: View {
    @Environment(\.modelContext) private var context

    @Query(
        filter: #Predicate<REPSActivity> { $0.endTime == nil },
        sort: [SortDescriptor(\REPSActivity.startTime)]
    )
    private var incompleteActivities: [REPSActivity]

    @Query(sort: [SortDescriptor(\REPSCategoryTag.name)])
    private var allCategories: [REPSCategoryTag]

    @State private var currentActivity: REPSActivity?
    @State private var activityDescription = ""
    @State private var selectedCategory: REPSCategoryTag?
    @State private var startTime: Date?

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                if let activity = currentActivity {
                    trackingCard(for: activity)
                } else {
                    // Start New Activity Form
                    VStack(alignment: .leading, spacing: 16) {
                        TextField("What are you working on?", text: $activityDescription)
                            .textFieldStyle(.roundedBorder)

                        Text("Select Category")
                            .font(.headline)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(allCategories) { cat in
                                    CategoryCard(category: cat, isSelected: cat == selectedCategory)
                                        .onTapGesture {
                                            selectedCategory = cat
                                        }
                                }
                            }
                            .padding(.vertical, 4)
                        }

                        if allCategories.count > 3 {
                            Text("← Swipe to see more")
                                .font(.footnote)
                                .foregroundColor(.secondary)
                        }

                        Button(action: startNewActivity) {
                            Label("Start Activity", systemImage: "play.circle.fill")
                                .font(.title2)
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .padding(.top)
                    }
                    .padding(.horizontal)
                }

                Spacer()
            }
            .padding(.top)
            .navigationTitle("REPS Tracker")
            .onAppear {
                restoreOngoingActivity()
            }
        }
    }

    // MARK: - Tracking Card View

    @ViewBuilder
    private func trackingCard(for activity: REPSActivity) -> some View {
        VStack(spacing: 12) {
            Text("🟢 Tracking In Progress")
                .font(.headline)

            Text("\"\(activity.activityDescription)\"")
                .font(.subheadline)
                .foregroundColor(.primary)

            if let cat = activity.category {
                Label(cat.name, systemImage: cat.iconName)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Text("Started at: \(formattedTime(activity.startTime))")
                .font(.caption)
                .foregroundColor(.secondary)

            // Live Timer
            TimelineView(.periodic(from: .now, by: 1.0)) { context in
                let elapsed = context.date.timeIntervalSince(activity.startTime)
                Text(elapsedString(from: elapsed))
                    .font(.system(size: 42, design: .monospaced))
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(.systemGray6))
                            .shadow(radius: 2)
                    )
            }

            Button("Stop") {
                stopCurrentActivity()
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
            .padding(.top, 8)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(radius: 4)
        )
        .padding(.horizontal)
    }

    // MARK: - Helpers

    private func restoreOngoingActivity() {
        if currentActivity == nil, let running = incompleteActivities.first {
            currentActivity = running
            activityDescription = running.activityDescription
            selectedCategory = running.category
            startTime = running.startTime
        }
    }

    private func startNewActivity() {
        guard !activityDescription.trimmingCharacters(in: .whitespaces).isEmpty else { return }

        let new = REPSActivity(
            activityDescription: activityDescription,
            category: selectedCategory
        )
        new.startTime = Date()
        context.insert(new)
        try? context.save()

        currentActivity = new
        startTime = new.startTime
        activityDescription = ""
    }

    private func stopCurrentActivity() {
        guard let activity = currentActivity else { return }
        activity.endTime = Date()
        try? context.save()

        currentActivity = nil
        startTime = nil
    }

    private func formattedTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        formatter.timeZone = TimeZone.current
        return "\(formatter.string(from: date)) \(TimeZone.current.abbreviation() ?? "")"
    }

    private func elapsedString(from interval: TimeInterval) -> String {
        let seconds = Int(interval)
        let hrs = seconds / 3600
        let mins = (seconds % 3600) / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d:%02d", hrs, mins, secs)
    }

    // Placeholder for future ActivityKit integration
    func startLiveActivity() {}
    func endLiveActivity() {}
}

