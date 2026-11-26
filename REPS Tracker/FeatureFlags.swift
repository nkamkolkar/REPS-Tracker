//
//  FeatureFlags.swift
//  REPS Tracker
//
//  Created by Assistant on 5/19/26.
//

import Foundation

/// Centralized feature flags to control what ships in V1 without deleting code.
enum FeatureFlags {
    /// Hide Map tab in V1 (code remains, view not shown)
    static let showMapInV1: Bool = true

    /// Hide Location permissions UI in Settings for V1
    static let showLocationSettingsInV1: Bool = false

    /// Hide Voice Logging UI in Settings for V1
    static let showVoiceLoggingInV1: Bool = false

    /// Hide Biometric gate for V1 to reduce friction
    static let showBiometricGateInV1: Bool = false
}
