//
//  SettingsStore.swift
//  VibePlayer
//
//  Created by Abdulmohammad BAIG on 2025-11-06.
//

import Foundation
import SwiftUI


/// Simple app settings persisted with AppStorage
final class SettingsStore: ObservableObject {
@AppStorage("autoplayEnabled") var autoplayEnabled: Bool = false
@AppStorage("defaultVolume") var defaultVolume: Double = 0.6 // 0.0 ... 1.0
}
