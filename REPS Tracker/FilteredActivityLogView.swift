import SwiftUI
import SwiftData

struct FilteredActivityLogView: View {
    @Environment(\.modelContext) private var context

    @Query(
        filter: #Predicate<REPSActivity> { $0.activityDescription != "" },
        sort: [SortDescriptor(\REPSActivity.startTime, order: .reverse)]
    )
    private var activities: [REPSActivity]

    @Query(sort: [SortDescriptor(\REPSCategoryTag.name)])
    private var allCategories: [REPSCategoryTag]

    @Query(sort: [SortDescriptor(\REPSProperty.name)])
    private var allProperties: [REPSProperty]

    @State private var selectedCategory: REPSCategoryTag? = nil
    @State private var selectedPropertyFilter: REPSProperty? = nil
    @State private var searchText = ""

    private enum FilterMode: String, CaseIterable {
        case property
        case category
    }

    @State private var filterMode: FilterMode = .category

    // 🔐 Deletion support state
    @State private var showDeleteAlert = false
    @State private var activityToDelete: REPSActivity?

    init() {}

    var filteredActivities: [REPSActivity] {
        activities.filter { activity in
            let matchesSearch = searchText.isEmpty || activity.activityDescription.localizedCaseInsensitiveContains(searchText)
            switch filterMode {
            case .property:
                let matchesProperty = selectedPropertyFilter == nil || activity.property?.id == selectedPropertyFilter?.id
                return matchesProperty && matchesSearch
            case .category:
                let matchesCategory = selectedCategory == nil || activity.category?.id == selectedCategory?.id
                return matchesCategory && matchesSearch
            }
        }
    }

    var body: some View {
        NavigationView {
            VStack {
                // Filter mode segmented control
                Picker("Filter by", selection: $filterMode) {
                    Text("Property").tag(FilterMode.property)
                    Text("Category").tag(FilterMode.category)
                }
                .pickerStyle(.segmented)
                .padding([.horizontal, .top])

                // Dynamic chip bar based on filter mode
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        if filterMode == .property {
                            Button("All Properties") { selectedPropertyFilter = nil }
                                .buttonStyle(.borderedProminent)
                                .tint(selectedPropertyFilter == nil ? .accentColor : .gray)

                            ForEach(allProperties) { prop in
                                Button(prop.name) { selectedPropertyFilter = prop }
                                    .buttonStyle(.borderedProminent)
                                    .tint(selectedPropertyFilter?.id == prop.id ? .accentColor : .gray)
                            }
                        } else {
                            Button("All Categories") { selectedCategory = nil }
                                .buttonStyle(.borderedProminent)
                                .tint(selectedCategory == nil ? .accentColor : .gray)

                            ForEach(allCategories) { category in
                                Button(category.name) { selectedCategory = category }
                                    .buttonStyle(.borderedProminent)
                                    .tint(selectedCategory?.id == category.id ? .accentColor : .gray)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical, 4)

                // Results list (always present so search stays visible and layout is stable)
                List {
                    if filteredActivities.isEmpty {
                        // Empty placeholder row keeps list/search visible
                        VStack(spacing: 8) {
                            Image(systemName: "line.3.horizontal.decrease.circle")
                                .font(.system(size: 28))
                                .foregroundColor(.secondary)
                            Text("No activities match your filter.")
                                .foregroundColor(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.vertical, 40)
                        .listRowBackground(Color.clear)
                    } else {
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
                }
                .searchable(text: $searchText)
                .listStyle(.plain)
                .animation(.default, value: filteredActivities)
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
            .onChange(of: filterMode) { newMode in
                switch newMode {
                case .property:
                    selectedCategory = nil
                case .category:
                    selectedPropertyFilter = nil
                }
            }
        }
    }
}

