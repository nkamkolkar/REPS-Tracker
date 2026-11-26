//
//  BiometricUnlockView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/11/25.
//


import SwiftUI
import LocalAuthentication

struct BiometricUnlockView: View {
    var onUnlockSuccess: (() -> Void)?

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "faceid")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.blue)

            Text("Unlock with Biometrics")
                .font(.title2)

            Button("Simulate Unlock") {
                onUnlockSuccess?()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.purple)
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.secondarySystemGroupedBackground))
                .shadow(radius: 4)
        )
        .padding()
    }
}


/**
 
 
 struct BiometricUnlockView: View {
 // Add a completion closure property
 var onUnlockSuccess: (() -> Void)?
 
 @State private var authError: String?
 
 var body: some View {
 VStack(spacing: 24) {
 // ... existing UI code ...
 Button(action: authenticate) {
 // button UI
 }
 .padding(.horizontal)
 }
 .padding(30)
 .background(
 RoundedRectangle(cornerRadius: 20, style: .continuous)
 //.fill(Color.repsCard)
 .fill(Color(.secondarySystemGroupedBackground))
 .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
 )
 .padding()
 .animation(.easeInOut, value: authError)
 .accessibilityElement(children: .combine)
 .accessibilityLabel("Biometric unlock screen")
 .accessibilityHint("Tap the unlock button to authenticate using biometrics")
 }
 
 private func authenticate() {
 let context = LAContext()
 var error: NSError?
 
 if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
 let reason = "Unlock REPS Tracker using biometrics."
 
 context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, evaluateError in
 DispatchQueue.main.async {
 if success {
 authError = nil
 onUnlockSuccess?()
 } else {
 authError = evaluateError?.localizedDescription ?? "Failed to authenticate."
 }
 }
 }
 } else {
 authError = error?.localizedDescription ?? "Biometric authentication not available."
 }
 }
 }
 
 */

