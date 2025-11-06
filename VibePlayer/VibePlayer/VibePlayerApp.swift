//
//  VibePlayerApp.swift
//  VibePlayer
//
//  Created by Abdulmohammad BAIG on 2025-11-06.
//
import SwiftUI

@main
struct VibePlayerApp: App {
    @StateObject private var settings = SettingsStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(settings)
                .task {
                    await NotificationService.shared.requestAuthorization()
                }
        }
    }
}
