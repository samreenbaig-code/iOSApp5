//
//  SettingsView.swift
//  VibePlayer
//
//  Created by Abdulmohammad BAIG on 2025-11-06.
//

import SwiftUI


struct SettingsView: View {
@EnvironmentObject private var settings: SettingsStore


var body: some View {
Form {
Section("Playback") {
Toggle("Autoplay videos", isOn: $settings.autoplayEnabled)
HStack {
Text("Default volume")
Slider(value: $settings.defaultVolume, in: 0...1)
}
}
Section("About") {
Text("VibePlayer demonstrates media playback, settings, and notifications.")
.font(.footnote)
.foregroundStyle(.secondary)
}
}.navigationTitle("Settings")
}
}
