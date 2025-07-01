
import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext

    @Query(sort: \REPSActivity.startTime, order: .reverse)
    private var activities: [REPSActivity]

    @Query(sort: \REPSCategoryTag.name)
    private var categories: [REPSCategoryTag]

    @State private var newDescription = ""
    @State private var selectedCategory: REPSCategoryTag?

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                HStack {
                    TextField("Activity description", text: $newDescription)
                        .textFieldStyle(.roundedBorder)

                    Picker("Category", selection: $selectedCategory) {
                        ForEach(categories) { category in
                            Text(category.name).tag(Optional(category))
                        }
                    }
                    .pickerStyle(.menu)

                    Button(action: addActivity) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .disabled(newDescription.trimmingCharacters(in: .whitespaces).isEmpty || selectedCategory == nil)
                }
                .padding(.horizontal)

                List {
                    ForEach(activities) { activity in
                        HStack(alignment: .top, spacing: 12) {
                            if let icon = activity.category?.iconName {
                                Image(systemName: icon)
                                    .foregroundColor(.blue)
                                    .padding(.top, 2)
                            }

                            VStack(alignment: .leading) {
                                Text(activity.activityDescription)
                                    .font(.headline)

                                Text(activity.category?.name ?? "New Category")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)

                                if let end = activity.endTime {
                                    Text("Duration: \(formattedDuration(from: activity.startTime, to: end))")
                                        .font(.caption)
                                }

                                Text(activity.startTime.formatted(date: .abbreviated, time: .shortened))
                                    .font(.caption2)
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                    .onDelete(perform: deleteActivities)
                }
            }
            .navigationTitle("REPS Activities")
        }
    }

    private func addActivity() {
        guard let category = selectedCategory else { return }
        let newActivity = REPSActivity(
            startTime: .now,
            activityDescription: newDescription,
            category: category
        )
        modelContext.insert(newActivity)

        do {
            try modelContext.save()
            newDescription = ""
        } catch {
            print("Failed to save new activity: \(error)")
        }
    }

    private func deleteActivities(at offsets: IndexSet) {
        offsets.map { activities[$0] }.forEach(modelContext.delete)
        do {
            try modelContext.save()
        } catch {
            print("Failed to delete activity: \(error)")
        }
    }

    private func formattedDuration(from start: Date, to end: Date) -> String {
        let duration = Int(end.timeIntervalSince(start) / 60)
        return "\(duration) min"
    }
}

