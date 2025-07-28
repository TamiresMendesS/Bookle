//
//  EventCard.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 17/07/25.
//
import SwiftUI
import UserNotifications
//TODO: - NÃO TÁ PEGANDO A VARIÁVEL DA DATA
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
                    Text(Date.now.formatted(date: .abbreviated, time: .omitted))
                    Text(Date.now.formatted(date: .omitted, time: .shortened))
                }
                .fontWeight(.heavy)
                .padding(.leading, 120)
            }
            .foregroundStyle(Color("InvertedTextColor"))
            Button {
                UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { sucess, error in
                    if sucess{
                        print("All set!")
                    } else if let error {
                        print(error.localizedDescription)
                    }
                }
            } label: {
                Image(systemName: "bell")
                    .resizable()
                    .frame(width: 36, height: 36)
                    .foregroundStyle(Color("TextColor"))
            }
        }
    }
}

#Preview {
    EventCard(title: "", date: Date.now)
}
