//
//  MainTabView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//


import SwiftUI
import SwiftData

struct MainTabView: View {
    @Environment(\.modelContext) private var context
    @Query private var categories: [REPSCategoryTag]
    @AppStorage("didSeedCategories") private var didSeedCategories = false

    var body: some View {
        TabView {
            ActivityTrackerView()
                .tabItem {
                    Label("Track", systemImage: "clock")
                }

            ActivityLogView()
                .tabItem {
                    Label("Log", systemImage: "list.bullet.rectangle")
                }

            MapView()
                .tabItem {
                    Label("Map", systemImage: "map")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape")
                }
        }
        .onAppear {
            if !didSeedCategories {
                seedDefaultCategories()
                didSeedCategories = true
            }
        }
    }

    private func seedDefaultCategories() {
        let defaultCategories: [(String, String)] = [
            ("Property Management", "building.2"),
            ("Maintenance & Repairs", "wrench"),
            ("Tenant Communication", "message"),
            ("Bookkeeping & Records", "doc.plaintext"),
            ("Acquisition Activities", "house.circle"),
            ("Travel & Inspections", "car"),
            ("Marketing & Listings", "megaphone"),
            ("Vendor Coordination", "person.2.wave.2"),
            ("Lease/Rental Docs", "doc.text.magnifyingglass")
        ]

        for (name, icon) in defaultCategories {
            let tag = REPSCategoryTag(name: name, iconName: icon)
            context.insert(tag)
        }

        try? context.save()
    }
}

struct MapView: View {
    var body: some View {
        Text("Map goes here")
    }
}

#Preview {
    MainTabView()
        .modelContainer(for: [REPSActivity.self, REPSCategoryTag.self])
}


