//
//  MainTabView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//


import SwiftUI
import SwiftData
import Foundation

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

            FilteredActivityLogView()
                .tabItem {
                    Label("Log", systemImage: "list.bullet.rectangle")
                }

            if FeatureFlags.showMapInV1 {
                NewMapView()
                    .tabItem{
                        Label("Map", systemImage: "map")
                    }
            }
            
            NavigationStack{
                AdvancedSettingsView()
            }
            .tabItem {
                Label("Settings", systemImage: "gearshape")
            }
            
            
            NavigationStack {
                HelpView()
            }
            .tabItem {
                Label("Help", systemImage: "questionmark.circle")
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

