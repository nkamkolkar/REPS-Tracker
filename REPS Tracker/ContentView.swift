import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext

    @Query(sort: \REPSActivity.startTime, order: .reverse)
    private var activities: [REPSActivity]

    @Query(sort: \REPSCategoryTag.name)
    private var categories: [REPSCategoryTag]
    
    @Query(sort: [SortDescriptor(\REPSProperty.name)])
    private var properties: [REPSProperty]

    @State private var newDescription = ""
    @State private var selectedCategory: REPSCategoryTag?
    @State private var selectedProperty: REPSProperty?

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
                    
                    Picker("Property", selection: $selectedProperty) {
                        Text("Property").tag(Optional<REPSProperty>(nil))
                        ForEach(properties) { property in
                            Text(property.name).tag(Optional(property))
                        }
                    }
                    .pickerStyle(.menu)

                    Button(action: addActivity) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                    .disabled(newDescription.trimmingCharacters(in: .whitespaces).isEmpty || selectedCategory == nil || selectedProperty == nil)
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
                                
                                Text(activity.property?.name ?? "No Property")
                                    .font(.caption)
                                    .foregroundColor(activity.property == nil ? .red : .secondary)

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
        guard let category = selectedCategory, let property = selectedProperty else { return }
        let newActivity = REPSActivity(
            startTime: .now,
            activityDescription: newDescription,
            category: category,
            property: property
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

