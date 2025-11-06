//
//  VideoListView.swift
//  VibePlayer
//
//  Created by Abdulmohammad BAIG on 2025-11-06.
//

import SwiftUI
import AVFoundation


struct VideoListView: View {
@State private var items: [VideoItem] = VideoLibrary.items
@State private var metadata: [UUID: (thumb: Image?, duration: String?)] = [:]


var body: some View {
NavigationStack {
List(items) { item in
NavigationLink(value: item) {
HStack(spacing: 12) {
(metadata[item.id]?.thumb ?? Image(systemName: "video"))
.resizable()
.scaledToFill()
.frame(width: 72, height: 44)
.clipped()
.cornerRadius(6)
VStack(alignment: .leading, spacing: 4) {
Text(item.title).font(.headline)
if let d = metadata[item.id]?.duration { Text(d).font(.caption).foregroundStyle(.secondary) }
}
}
}
}
.navigationTitle("Videos")
.navigationDestination(for: VideoItem.self) { item in
VideoPlayerView(item: item)
}
.task { await loadMetadata() }
.refreshable { await loadMetadata(force: true) }
}
}


private func loadMetadata(force: Bool = false) async {
// Generate thumbnails + durations off the main thread
await withTaskGroup(of: (UUID, Image?, String?).self) { group in
for item in items {
if !force, metadata[item.id] != nil { continue }
group.addTask { () -> (UUID, Image?, String?) in
let asset = AVAsset(url: item.url)
// Duration
let secs = CMTimeGetSeconds(asset.duration)
let durationText: String? = secs.isFinite ? format(seconds: secs) : nil
// Thumbnail (first frame)
let img: Image? = thumbnail(for: asset)
return (item.id, img, durationText)
}
}
for await (id, img, duration) in group {
metadata[id] = (img, duration)
}
}
}
}


// MARK: - Helpers
private func format(seconds: Double) -> String {
let s = Int(seconds.rounded())
let h = s / 3600
let m = (s % 3600) / 60
let sec = s % 60
return h > 0 ? String(format: "%d:%02d:%02d", h, m, sec) : String(format: "%d:%02d", m, sec)
}


private func thumbnail(for asset: AVAsset) -> Image? {
let generator = AVAssetImageGenerator(asset: asset)
generator.appliesPreferredTrackTransform = true
do {
let cg = try generator.copyCGImage(at: .zero, actualTime: nil)
return Image(uiImage: UIImage(cgImage: cg))
} catch { return nil }
}
