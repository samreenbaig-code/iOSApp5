//
//  VideoPlayerView.swift
//  VibePlayer
//
//  Created by Abdulmohammad BAIG on 2025-11-06.
//

import SwiftUI
import AVKit


struct VideoPlayerView: View {
let item: VideoItem
@EnvironmentObject private var settings: SettingsStore


@State private var player: AVPlayer? = nil


var body: some View {
VStack(spacing: 12) {
if let player {
VideoPlayer(player: player)
.onAppear {
player.volume = Float(settings.defaultVolume)
if settings.autoplayEnabled { player.play() }
}
.frame(height: 240)
.cornerRadius(8)
} else {
ProgressView().frame(height: 240)
}
HStack {
Button("Play") { player?.play() }
Button("Pause") { player?.pause() }
Button("Stop") { stopAndTearDown() }
}
.buttonStyle(.bordered)
.padding(.top, 4)
Spacer()
}
.padding()
.navigationTitle(item.title)
.task { player = AVPlayer(url: item.url) }
.onDisappear { stopAndTearDown() } // *** Critical fix Doug highlighted ***
}


private func stopAndTearDown() {
guard let p = player else { return }
p.pause()
p.replaceCurrentItem(with: nil) // release item; prevents background audio
player = nil
}
}
