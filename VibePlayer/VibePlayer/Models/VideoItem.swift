//
//  VideoItem.swift
//  VibePlayer
//
//  Created by Abdulmohammad BAIG on 2025-11-06.
//

import Foundation


struct VideoItem: Identifiable, Hashable {
let id = UUID()
let title: String
let url: URL
// Optional cached metadata
var durationSeconds: Double?
var thumbnailData: Data?
}
