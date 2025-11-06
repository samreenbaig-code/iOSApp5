//
//  VideoLibrary.swift
//  VibePlayer
//
//  Created by Abdulmohammad BAIG on 2025-11-06.
//
import Foundation

enum VideoLibrary {
    static var items: [VideoItem] {
        var list: [VideoItem] = []

        // Remote video link (works instantly)
        if let url = URL(string: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4") {
            list.append(VideoItem(title: "Big Buck Bunny", url: url))
        }

        // Optional second video
        if let url2 = URL(string: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4") {
            list.append(VideoItem(title: "Elephant’s Dream", url: url2))
        }

        return list
    }
}
