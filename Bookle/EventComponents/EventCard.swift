//
//  EventCard.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 17/07/25.
//
import SwiftUI

struct EventCard: View {
    @State var title: String = ""
    @State var date = Date()
    
    var body: some View{
        VStack{
            HStack{
                ZStack{
                    RoundedRectangle(cornerRadius: 4)
                        .frame(width: 160, height: 48)
                        .foregroundStyle(Color("TextColorAlt"))
                    Text(title)
                }
                ZStack{
                    RoundedRectangle(cornerRadius: 4)
                        .frame(width: 160, height: 48)
                        .foregroundStyle(Color("TextColorAlt"))
                    Text(date.formatted(.iso8601.day().month().year()))
                }
            }
            .foregroundStyle(Color("InvertedTextColor"))
            .bold()
        }
    }
}

#Preview {
    EventCard(title: "", date: Date.now)
}
