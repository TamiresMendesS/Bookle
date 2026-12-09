//
//  Notification.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 28/07/25.
//
import SwiftUI
import UserNotifications

struct Notification {
    @ObservedObject var event: Events
    
    func userNotification(){
            let content = UNMutableNotificationContent()
            content.title = "Hora do Evento!"
            content.subtitle = "Está na hora do seu evento começar."
            content.sound = .default
            
            let comps = Calendar.current.dateComponents([.hour, .minute, .day, .month, .year], from: event.eventDate ?? Date.now)
            
            let trigger = UNCalendarNotificationTrigger(dateMatching: comps, repeats: false)
            
            let request = UNNotificationRequest(identifier: event.id?.uuidString ?? UUID().uuidString, content: content, trigger: trigger)
            
            UNUserNotificationCenter.current().add(request)
    }
}
