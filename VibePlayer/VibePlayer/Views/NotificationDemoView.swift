//
//  NotificationDemoView.swift
//  VibePlayer
//
//  Created by Abdulmohammad BAIG on 2025-11-06.
//

import SwiftUI


struct NotificationDemoView: View {
    @State private var fireDate = Calendar.current.date(byAdding: .minute, value: 2, to: Date()) ?? Date().addingTimeInterval(120)
    @State private var scheduling = false
    @State private var scheduledOK = false
    
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Schedule a reminder") {
                    DatePicker("Fire at", selection: $fireDate)
                    Button(action: schedule) {
                        if scheduling { ProgressView() } else { Text("Schedule Local Notification") }
                    }
                    .disabled(scheduling)
                    if scheduledOK { Text("Scheduled!").foregroundStyle(.green) }
                }
            }
            .navigationTitle("Reminders")
        }
    }
    
    
    private func schedule() {
        scheduling = true
        Task {
            do {
                try await NotificationService.shared.scheduleLocalNotification(
                    at: fireDate,
                    title: "VibePlayer Reminder",
                    body: "Your scheduled reminder fired."
                )
                scheduledOK = true

            }
        }
    }
}
