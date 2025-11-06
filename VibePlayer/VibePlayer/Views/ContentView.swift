//
//  ContentView.swift
//  VibePlayer
//
//  Created by Abdulmohammad BAIG on 2025-11-06.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            VideoListView()
                .tabItem { Label("Videos", systemImage: "play.rectangle") }

            NotificationDemoView()
                .tabItem { Label("Reminders", systemImage: "calendar.badge.plus") }

            SettingsView()
                .tabItem { Label("Settings", systemImage: "gear") }
        }
    }
}

