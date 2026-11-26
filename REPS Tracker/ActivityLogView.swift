//
//  ActivityLogView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//
import SwiftUI
import SwiftData

struct ActivityLogView: View {
    @Environment(\.modelContext) private var context

    @Query(
        filter: #Predicate<REPSActivity> { $0.activityDescription != "" },
        sort: [SortDescriptor(\REPSActivity.startTime, order: .reverse)]
    )
    var activities: [REPSActivity]

    @Query(sort: [SortDescriptor(\REPSCategoryTag.name)])
    var allCategories: [REPSCategoryTag]

    @Query(sort: [SortDescriptor(\REPSProperty.name)])
    var allProperties: [REPSProperty]

    @State private var selectedCategory: REPSCategoryTag? = nil
    @State private var selectedPropertyFilter: REPSProperty? = nil
    @State private var searchText = ""

    // 🔐 Deletion support state
    @State private var showDeleteAlert = false
    @State private var activityToDelete: REPSActivity?

    init() {}

    var filteredActivities: [REPSActivity] {
        activities.filter { activity in
            (selectedCategory == nil || activity.category?.id == selectedCategory?.id) &&
            (selectedPropertyFilter == nil || activity.property?.id == selectedPropertyFilter?.id) &&
            (searchText.isEmpty || activity.activityDescription.localizedCaseInsensitiveContains(searchText))
        }
    }

    var body: some View {
        NavigationView {
            VStack {
                if filteredActivities.isEmpty {
                    Text("No activities logged yet")
                        .foregroundColor(.secondary)
                        .padding()
                } else {
                    // Property Filter Bar
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            Button("All Properties") { selectedPropertyFilter = nil }
                                .buttonStyle(.borderedProminent)
                                .tint(selectedPropertyFilter == nil ? .accentColor : .gray)
                            ForEach(allProperties) { prop in
                                Button(prop.name) { selectedPropertyFilter = prop }
                                    .buttonStyle(.borderedProminent)
                                    .tint(selectedPropertyFilter?.id == prop.id ? .accentColor : .gray)
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.vertical, 4)

                    List {
                        ForEach(filteredActivities) { activity in
                            NavigationLink(destination: ActivityDetailView(activity: activity)) {
                                ActivityRow(activity: activity)
                            }
                            .swipeActions(edge: .trailing) {
                                Menu {
                                    ForEach(allProperties) { prop in
                                        Button(prop.name) {
                                            activity.property = prop
                                            try? context.save()
                                        }
                                    }
                                } label: {
                                    Label("Assign Property", systemImage: "tag")
                                }
                                .tint(.blue)
                            }
                        }
                        .onDelete { indexSet in
                            if let index = indexSet.first {
                                activityToDelete = filteredActivities[index]
                                showDeleteAlert = true
                            }
                        }
                    }
                    .searchable(text: $searchText)
                    .listStyle(.plain)
                    .animation(.default, value: filteredActivities)
                }

                // Category Filter Bar
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        Button("All") {
                            selectedCategory = nil
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(selectedCategory == nil ? .accentColor : .gray)

                        ForEach(allCategories) { category in
                            Button(category.name) {
                                selectedCategory = category
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(selectedCategory?.id == category.id ? .accentColor : .gray)
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical, 4)
            }
            .navigationTitle("Activity Log")
            .toolbar {
                EditButton()
            }
            .alert("Delete Activity", isPresented: $showDeleteAlert, presenting: activityToDelete) { activity in
                Button("Delete", role: .destructive) {
                    withAnimation {
                        context.delete(activity)
                        try? context.save()
                    }
                    activityToDelete = nil
                }
                Button("Cancel", role: .cancel) {
                    activityToDelete = nil
                }
            } message: { activity in
                Text("Are you sure you want to delete this activity?\n\n\"\(activity.activityDescription)\"")
            }
        }
    }
}

