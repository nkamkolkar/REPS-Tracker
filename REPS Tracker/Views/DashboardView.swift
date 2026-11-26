//
//  DashboardView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//
import SwiftUI
import SwiftData

struct DashboardView: View {
    @Environment(\.modelContext) private var context

    @Query(filter: #Predicate<REPSActivity> { $0.endTime == nil }, sort: \.startTime)
    private var incompleteActivities: [REPSActivity]

    @Query(sort: \REPSCategoryTag.name) private var allCategories: [REPSCategoryTag]
    @Query(sort: [SortDescriptor(\REPSProperty.name)]) private var allProperties: [REPSProperty]

    @State private var currentActivity: REPSActivity?
    @State private var activityDescription = ""
    @State private var selectedCategory: REPSCategoryTag?
    @State private var selectedProperty: REPSProperty?

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                if let activity = currentActivity {
                    VStack {
                        Text("⏱️ Tracking: \(activity.activityDescription)")
                            .font(.headline)
                        Text("Started at: \(activity.startTime.formatted(date: .omitted, time: .shortened))")

                        Button("Stop Activity") {
                            stopCurrentActivity()
                        }
                        .buttonStyle(.borderedProminent)
                        .foregroundColor(.white)
                    }
                } else {
                    TextField("What are you working on?", text: $activityDescription)
                        .textFieldStyle(.roundedBorder)

                    if !allCategories.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(allCategories) { category in
                                    CategoryCard(category: category, isSelected: category == selectedCategory)
                                        .onTapGesture {
                                            selectedCategory = category
                                        }
                                }
                            }
                            .padding(.vertical, 8)
                        }

                        if allCategories.count > 3 {
                            Text("← Swipe for more categories")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    } else {
                        Text("⚠️ No categories found. Please add some in Settings.")
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                            .padding()
                    }

                    if !allProperties.isEmpty {
                        Picker("Property", selection: $selectedProperty) {
                            Text("Select Property").tag(Optional<REPSProperty>(nil))
                            ForEach(allProperties) { property in
                                Text(property.name).tag(Optional(property))
                            }
                        }
                        .pickerStyle(.menu)
                    } else {
                        HStack(spacing: 8) {
                            Image(systemName: "building.2")
                            Text("No properties found. Add one in Settings → Properties.")
                        }
                        .foregroundColor(.red)
                    }

                    Button("Start Activity") {
                        startNewActivity()
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(selectedCategory == nil || selectedProperty == nil || activityDescription.trimmingCharacters(in: .whitespaces).isEmpty)
                }

                Spacer()
                
            }
            .padding()
            .navigationTitle("REPS Tracker")
            .onAppear {
                restoreOngoingActivity()
            }
            
        }
        
    }

    private func restoreOngoingActivity() {
        if currentActivity == nil, let running = incompleteActivities.first {
            currentActivity = running
            activityDescription = running.activityDescription
            selectedCategory = running.category
            selectedProperty = running.property
        }
    }

    private func startNewActivity() {
        let new = REPSActivity(
            activityDescription: activityDescription,
            category: selectedCategory,
            property: selectedProperty
        )
        context.insert(new)
        try? context.save()
        currentActivity = new
        activityDescription = ""
    }

    private func stopCurrentActivity() {
        guard let activity = currentActivity else { return }
        activity.endTime = .now
        try? context.save()
        currentActivity = nil
    }
}
