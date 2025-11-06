//
//  NotificationService.swift
//  VibePlayer
//
//  Created by Abdulmohammad BAIG on 2025-11-06.
//

import Foundation
import UserNotifications


@MainActor
final class NotificationService {
static let shared = NotificationService()
private init() {}


func requestAuthorization() async {
do {
let granted = try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge])
if !granted { print("Notifications not granted") }
} catch { print("Notification permission error: \(error)") }
}


func scheduleLocalNotification(at date: Date, title: String, body: String) async throws {
let content = UNMutableNotificationContent()
content.title = title
content.body = body
content.sound = .default


let triggerDate = Calendar.current.dateComponents([.year,.month,.day,.hour,.minute,.second], from: date)
let trigger = UNCalendarNotificationTrigger(dateMatching: triggerDate, repeats: false)


let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
try await UNUserNotificationCenter.current().add(request)
}
}
