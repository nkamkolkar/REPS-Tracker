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
    
    //NK: Past debugging note as not using the SortDescriptor explicity crashes the app.
    //@Query(sort: \REPSCategoryTag.name) private var categories: [REPSCategoryTag]
    /**Why the shorthand breaks while the explicit form works is the part I can't confirm from here. The two forms go through different @Query initializers. The shorthand takes a KeyPath & Sendable, while the explicit form takes a SortDescriptor, which is built differently. My best theory is still actor isolation: if the project uses Xcode 26's Default Actor Isolation = MainActor (or strict concurrency), REPSCategoryTag.name can be inferred as main-actor isolated. The shorthand then captures a key path that the runtime may evaluate off the main actor, which triggers an executor assertion and lands you in the debugger on that line. The explicit SortDescriptor doesn't go through that same check.
       
        To test it:
         Go to Build Settings and search "Default Actor Isolation" and "Strict Concurrency Checking". If the first is MainActor, set it to nonisolated temporarily and try the shorthand again.
         Look at the console text from the original crash. "Incorrect actor executor assumption" or similar would confirm it. If it says something different, such as an NSInvalidArgumentException, tell me and I'll revise the theory.
     */
    
    //NK: The fix for now is to use the descriptor explicitly.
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
            
            // ✅ REPS Compliance Info
            Section(header: Text("ℹ️ Compliance Note!!")) {
                Text("Only activities that are directly related to managing, maintaining, or improving rental property may qualify toward REPS time. Time spent acquiring knowledge or passive investment generally does **not** count.")
                    .font(.footnote)
                    .foregroundColor(.red)
            }
            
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
