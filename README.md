# 📱 iOSApp5 — VibePlayer  
**Assignment 8 — iOS Development (Doug Jasper)**  

VibePlayer is a custom iOS app built in SwiftUI for Assignment 8.  
It demonstrates multiple features learned since Assignment 7, including multimedia playback, app settings, and local notifications.  

---

## 🎯 Overview
This app combines video playback, thumbnail generation, notifications, and persistent user settings into one simple, modern SwiftUI interface.  
It follows the assignment guidelines:
- Built in **Xcode**
- Pushed to **GitHub** repository named `iOSApp5`
- Uses **features learned since Assignment 7**
- Properly **commented**, structured, and version-controlled

---

## 🧩 Features

### 🎬 Media Player
- Displays a list of sample videos (remote or bundled)
- Shows **thumbnail previews** and **formatted duration**
- Opens a **VideoPlayer** view with play/pause/stop controls
- Stops playback automatically when navigating back (lifecycle managed)

### ⚙️ Settings
- **Autoplay toggle** for videos  
- **Volume slider** (stored persistently using `@AppStorage`)  

### 🔔 Notifications
- Demonstrates scheduling of **local notifications** using a **DatePicker**
- Requests permission at launch
- Shows confirmation when scheduled successfully

### 📆 Structure (MVVM-style)
VibePlayer/
├─ VibePlayerApp.swift
├─ Models/
├─ Services/
│ ├─ VideoLibrary.swift
│ ├─ SettingsStore.swift
│ └─ NotificationService.swift
└─ Views/
├─ ContentView.swift
├─ VideoListView.swift
├─ VideoPlayerView.swift
├─ SettingsView.swift
└─ NotificationDemoView.swift

---

## 🧠 Technologies Used
- **SwiftUI** — declarative UI framework  
- **AVKit / AVFoundation** — video playback and thumbnails  
- **UserNotifications** — scheduling local alerts  
- **AppStorage / ObservableObject** — persistent app settings  
- **Git & GitHub** — version control and collaboration  

---

## 🧪 How to Run
1. Open `VibePlayer.xcodeproj` in **Xcode 15+**
2. Choose **iPhone SE (3rd gen)** or newer simulator
3. Build & run (`⌘R`)
4. Ensure your videos load:
   - Option A: Add a file named `sample.mp4` to the project bundle  
   - Option B: Use the included **remote video URLs** in `VideoLibrary.swift`

---

## 🧰 Future Improvements
- Add audio playback module  
- Introduce persistent video favorites  
- Implement dark mode styling  

---

## 📤 Submission Info
**Repository Name:** `iOSApp5`  
**Instructor:** Doug Jasper  
**Student:** [Your Full Name]  
**Date:** [Submission Date]  
**GitHub Link:** ][(https://github.com/samreenbaig-code/iOSApp5)(https://github.com/samreenbaig-code/iOSApp5)](https://github.com/samreenbaig-code/iOSApp5)

---

## 🪪 License
This project is for educational purposes under Nusayibah’s Workspace.  
You may reuse or modify it for learning or portfolio demonstrations.
