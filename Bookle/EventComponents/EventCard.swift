//
//  EventCard.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 17/07/25.
//
import SwiftUI
import UserNotifications

struct EventCard: View {
    @State var title: String = ""
    @State var date = Date()
    
    var body: some View{
        HStack{
            ZStack{
                RoundedRectangle(cornerRadius: 4)
                    .frame(width: 296, height: 62)
                    .foregroundStyle(Color("TextColorAlt"))
                    .border(Color("BorderColor"), width: 7)
                
                Text(title)
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .frame(width: 128)
                    .padding(.trailing, 120)
                
                VStack{
                    Text(date.formatted(date: .abbreviated, time: .omitted))
                    Text(date.formatted(date: .omitted, time: .shortened))
                }
                .fontWeight(.heavy)
                .padding(.leading, 120)
            }
            .foregroundStyle(Color("InvertedTextColor"))
            Button {
                UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { sucess, error in
                    if sucess{
                        print("All set!")
                        let content = UNMutableNotificationContent()
                        content.title = "Hora do Evento!"
                        content.subtitle = "Está na hora do seu evento começar!"
                        content.sound = UNNotificationSound.defaultRingtone
                        
                        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 2, repeats: false)
                        
                        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
                        
                        UNUserNotificationCenter.current().add(request)
                    } else if let error {
                        print(error.localizedDescription)
                    }
                }
            } label: {
                Image(systemName: "bell")
                    .resizable()
                    .frame(width: 36, height: 36)
                    .foregroundStyle(Color("TextColor"))
                    .padding()
            }
        }
    }
}

#Preview {
    EventCard(title: "", date: Date.now)
}
