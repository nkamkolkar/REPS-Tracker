//
//  RegistrationWrapperView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/11/25.
//


import SwiftUI
import SwiftData

struct RegistrationWrapperView: View {
    @Query private var profiles: [UserProfile]
    @AppStorage("isRegistered") private var isRegistered = false

    var body: some View {
        if profiles.first != nil {
            MainTabView()
                .onAppear { isRegistered = true }
        } else {
            RegistrationView()
        }
    }
}
