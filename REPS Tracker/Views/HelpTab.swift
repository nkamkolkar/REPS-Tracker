//
//  HelpTab.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 3/28/26.
//


import SwiftUI

struct HelpTab: View {
    var body: some View {
        NavigationStack {
            HelpView()
        }
        .tabItem {
            Image(systemName: "questionmark.circle")
            Text("Help")
        }
    }
}

#Preview {
    TabView {
        HelpTab()
    }
}
