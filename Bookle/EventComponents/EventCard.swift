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
        }
    }
}

#Preview {
    EventCard(title: "", date: Date.now)
}
