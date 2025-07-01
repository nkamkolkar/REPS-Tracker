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
    var body: some Scene {
        WindowGroup {
            MainTabView()
        }
        .modelContainer(for: [REPSActivity.self, REPSCategoryTag.self])
    }
}


