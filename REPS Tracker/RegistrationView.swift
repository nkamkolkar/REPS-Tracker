//
//  RegistrationView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/11/25.
//


import SwiftUI
import SwiftData

struct RegistrationView: View {
    @Environment(\.modelContext) private var context
    @Query private var profiles: [UserProfile]

    @State private var name = ""
    @State private var email = ""
    @State private var hasSubmitted = false

    var body: some View {
        VStack(spacing: 20) {
            Text("Welcome to REPS Tracker")
                .font(.largeTitle)
                .multilineTextAlignment(.center)

            TextField("Your Name", text: $name)
                .textFieldStyle(.roundedBorder)

            TextField("Email (optional)", text: $email)
                .keyboardType(.emailAddress)
                .textFieldStyle(.roundedBorder)

            Button("Continue") {
                register()
            }
            .buttonStyle(.borderedProminent)
            .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
        }
        .padding()
        .onAppear {
            if let existing = profiles.first {
                name = existing.name
                email = existing.email ?? ""
                hasSubmitted = true
            }
        }
    }

    private func register() {
        guard profiles.isEmpty else {
            hasSubmitted = true
            return
        }

        let profile = UserProfile(name: name.trimmingCharacters(in: .whitespaces), email: email)
        context.insert(profile)
        try? context.save()
        hasSubmitted = true
    }
}
