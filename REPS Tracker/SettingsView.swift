//
//  SettingsView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//

import SwiftUI
import SwiftData
import CoreLocation
import UniformTypeIdentifiers
import Foundation

struct SettingsView: View {
    @AppStorage("voiceLoggingEnabled") private var voiceLoggingEnabled = true
    @AppStorage("lastExportDate") private var lastExportDate: Date?
    @AppStorage("isRegistered") private var isRegistered = false

    @State private var showingExportAlert = false
    @State private var showingLocationAlert = false
    @State private var locationStatus: CLAuthorizationStatus = CLLocationManager().authorizationStatus

    @Query private var profiles: [UserProfile]

    var body: some View {
        NavigationView {
            Form {
                // ✅ User Profile Section
                Section(header: Text("👤 User Profile")) {
                    if let user = profiles.first {
                        HStack {
                            Text("Name")
                            Spacer()
                            Text(user.name)
                                .foregroundColor(.secondary)
                        }
                        if let email = user.email, !email.isEmpty {
                            HStack {
                                Text("Email")
                                Spacer()
                                Text(email)
                                    .foregroundColor(.secondary)
                            }
                        }
                        Button("Log Out") {
                            isRegistered = false
                        }
                        .foregroundColor(.red)
                    } else {
                        Text("No profile found")
                            .foregroundColor(.gray)
                    }
                }

                // ✅ REPS Categories
                Section(header: Text("🗂️ REPS Categories")) {
                    NavigationLink(destination: CategoryManagerView()) {
                        Label("Edit Activity Categories", systemImage: "tag")
                    }
                }

                if FeatureFlags.showVoiceLoggingInV1 {
                    Section(header: Text("🔊 Voice Logging")) {
                        Toggle("Enable Voice Logging", isOn: $voiceLoggingEnabled)
                            .disabled(true) // Until implemented
                    }
                }

                if FeatureFlags.showLocationSettingsInV1 {
                    Section(header: Text("📍 Location Permissions")) {
                        HStack {
                            Text("Status: \(statusText(for: locationStatus))")
                            Spacer()
                            Button("Request Access") {
                                requestLocationAccess()
                            }
                        }
                    }
                }

                // ✅ iCloud Export
                Section(header: Text("☁️ iCloud Drive Export")) {
                    Button("Export to iCloud Drive Now") {
                        exportNow()
                    }
                    if let last = lastExportDate {
                        Text("Last export: \(last.formatted(date: .abbreviated, time: .shortened))")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }

                // ✅ REPS Compliance Info
                Section(header: Text("ℹ️ Compliance Info")) {
                    Text("Only activities that are directly related to managing, maintaining, or improving rental property may qualify toward REPS time. Time spent acquiring knowledge or passive investment generally does **not** count.")
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Settings")
            .alert("Export Complete", isPresented: $showingExportAlert) {
                Button("OK", role: .cancel) { }
            }
            .alert("Location Access Required", isPresented: $showingLocationAlert) {
                Button("OK", role: .cancel) { }
            }
        }
    }

    // MARK: - Location & Export Support

    private func exportNow() {
        Task {
            do {
                let context = try ModelContext(.init(for: REPSActivity.self))
                let descriptor = FetchDescriptor<REPSActivity>()
                let activities = try context.fetch(descriptor)

                try FileExportService.exportToCSV(activities: activities)
                lastExportDate = Date()
                showingExportAlert = true
            } catch {
                print("Export failed:", error.localizedDescription)
            }
        }
    }

    private func statusText(for status: CLAuthorizationStatus) -> String {
        switch status {
            case .authorizedAlways: return "Authorized (Always)"
            case .authorizedWhenInUse: return "Authorized (When In Use)"
            case .denied: return "Denied"
            case .restricted: return "Restricted"
            case .notDetermined: return "Not Determined"
            @unknown default: return "Unknown"
        }
    }

    private func requestLocationAccess() {
        let locationManager = CLLocationManager()
        locationManager.requestWhenInUseAuthorization()
        locationStatus = locationManager.authorizationStatus
    }
}

