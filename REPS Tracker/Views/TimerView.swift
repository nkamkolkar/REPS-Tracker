//
//  TimerView.swift
//  REPS Tracker
//
//  Created by Neelesh Kamkolkar on 7/1/25.
//

import SwiftUI
import SwiftData

struct TimerView: View {
    var startTime: Date
    @State private var now = Date()
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        Text(elapsedTime)
            .monospacedDigit()
            .onReceive(timer) { now = $0 }
    }

    var elapsedTime: String {
        let interval = now.timeIntervalSince(startTime)
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.hour, .minute, .second]
        formatter.unitsStyle = .positional
        formatter.zeroFormattingBehavior = .pad
        return formatter.string(from: interval) ?? "00:00:00"
    }
}
