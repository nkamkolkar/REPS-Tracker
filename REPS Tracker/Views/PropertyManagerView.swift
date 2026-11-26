//
//  PropertyManagerView.swift
//  REPS Tracker
//
//  Created by Assistant on 5/19/26.
//

import SwiftUI
import SwiftData

struct PropertyManagerView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: [SortDescriptor(\REPSProperty.name)]) private var properties: [REPSProperty]

    @State private var newPropertyName: String = ""
    @State private var showDeleteConfirmation = false
    @State private var showDeleteBlockedAlert = false
    @State private var propertyToDelete: REPSProperty?

    var body: some View {
        Form {
            Section("Add New Property") {
                TextField("Property Name (e.g., 13212 NE 10th)", text: $newPropertyName)
                Button("Add Property") {
                    addProperty()
                }
                .disabled(newPropertyName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }

            Section("Existing Properties") {
                
                
                ForEach(properties) { property in
                    HStack {
                        TextField("Name", text: Binding(
                            get: { property.name },
                            set: { newValue in
                                property.name = newValue
                                try? context.save()
                            }
                        ))
                        .textFieldStyle(.roundedBorder)

                        Spacer()

                        Text("\(property.activities.count)")
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        Button(role: .destructive) {
                            propertyToDelete = property
                            showDeleteConfirmation = true
                        } label: {
                            Image(systemName: "trash")
                        }
                        .buttonStyle(.borderless)
                    }
                }
                Text("You can delete a property only if it has no activities.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Properties")
        .confirmationDialog("Delete Property?", isPresented: $showDeleteConfirmation, titleVisibility: .visible) {
            Button("Delete", role: .destructive) {
                deleteProperty()
            }
            Button("Cancel", role: .cancel) { }
        }
        .alert("Cannot Delete Property", isPresented: $showDeleteBlockedAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("This property cannot be deleted because it has associated activities.")
        }
    }

    private func addProperty() {
        let trimmed = newPropertyName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let prop = REPSProperty(name: trimmed)
        context.insert(prop)
        try? context.save()
        newPropertyName = ""
    }

    private func deleteProperty() {
        guard let property = propertyToDelete else { return }
        // Prevent deletion if there are associated activities
        if !property.activities.isEmpty {
            showDeleteBlockedAlert = true
            propertyToDelete = nil
            return
        }
        context.delete(property)
        try? context.save()
        propertyToDelete = nil
    }
}

#Preview {
    NavigationStack {
        PropertyManagerView()
    }
    .modelContainer(for: [REPSProperty.self, REPSActivity.self])
}
