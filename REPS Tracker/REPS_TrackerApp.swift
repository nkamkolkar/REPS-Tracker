//
//  REPS_TrackerApp.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//

import SwiftUI
import SwiftData

@main
struct REPS_TrackerApp: App {
    let modelContainer = try! ModelContainer(for: REPSActivity.self, REPSCategoryTag.self, UserProfile.self, REPSProperty.self)

    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(modelContainer)
    }
}
