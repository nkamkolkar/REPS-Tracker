//
//  CategoryManagerView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/6/25.
//


import SwiftUI
import SwiftData

struct CategoryManagerView: View {
    @Environment(\.modelContext) private var context
    //@Query(sort: \REPSCategoryTag.name) private var categories: [REPSCategoryTag]

    @Query(
        sort: [SortDescriptor(\REPSCategoryTag.name)]
    )
    private var categories: [REPSCategoryTag]
    
    
    @State private var newCategoryName = ""
    @State private var selectedIcon = "tag"
    @State private var showDeleteConfirmation = false
    @State private var categoryToDelete: REPSCategoryTag?

    let availableIcons = ["wrench", "dollarsign", "person.crop.circle", "car", "book", "chart.bar", "tray", "hammer", "map", "tag", "calendar"]

    var body: some View {
        Form {
            Section(header: Text("Add New Category")) {
                TextField("Category Name", text: $newCategoryName)
                Picker("Icon", selection: $selectedIcon) {
                    ForEach(availableIcons, id: \.self) { icon in
                        Label(icon.capitalized, systemImage: icon)
                            .tag(icon)
                    }
                }

                Button("Add Category") {
                    addCategory()
                }
                .disabled(newCategoryName.trimmingCharacters(in: .whitespaces).isEmpty)
            }

            Section(header: Text("Existing Categories")) {
                ForEach(categories) { category in
                    HStack {
                        Label(category.name, systemImage: category.iconName)
                        Spacer()
                        Button(role: .destructive) {
                            categoryToDelete = category
                            showDeleteConfirmation = true
                        } label: {
                            Image(systemName: "trash")
                        }
                        .buttonStyle(.borderless)
                    }
                }
                
            }
        }
        .navigationTitle("Activity Categories")
        .confirmationDialog("Delete Category?", isPresented: $showDeleteConfirmation, titleVisibility: .visible) {
            Button("Delete", role: .destructive) {
                deleteCategory()
            }
            Button("Cancel", role: .cancel) { }
        }
    }

    private func addCategory() {
        let new = REPSCategoryTag(name: newCategoryName, iconName: selectedIcon)
        context.insert(new)
        try? context.save()
        newCategoryName = ""
        selectedIcon = "tag"
    }

    private func deleteCategory() {
        if let category = categoryToDelete {
            context.delete(category)
            try? context.save()
            categoryToDelete = nil
        }
    }
}
