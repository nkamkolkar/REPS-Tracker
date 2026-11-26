//
//  RootView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/11/25.
//


import SwiftUI

struct RootView: View {
    @AppStorage("isRegistered") private var isRegistered = false
    @State private var isBiometricallyUnlocked = false

    var body: some View {
        Group {
            if !isRegistered {
                RegistrationWrapperView()
            } else {
                if FeatureFlags.showBiometricGateInV1 {
                    if isBiometricallyUnlocked {
                        MainTabView()
                            .backgroundStyle(Color.primary)
                    } else {
                        BiometricUnlockView {
                            isBiometricallyUnlocked = true
                        }
                    }
                } else {
                    MainTabView()
                        .backgroundStyle(Color.primary)
                }
            }
        }
    }
}
