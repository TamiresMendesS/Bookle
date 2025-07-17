//
//  EventCard.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 17/07/25.
//
import SwiftUI

struct EventCard: View {
    var body: some View{
        HStack{
            ZStack{
                RoundedRectangle(cornerRadius: 4)
                    .frame(width: 160, height: 48)
                    .foregroundStyle(Color("TextColor"))
                Text("Desc") //descrição do evento
            }
            ZStack{
                RoundedRectangle(cornerRadius: 4)
                    .frame(width: 160, height: 48)
                    .foregroundStyle(Color("TextColor"))
                Text("Data e hora") //data e hora
            }
        }
        .foregroundStyle(Color("InvertedTextColor"))
        .bold()
    }
}

#Preview {
    EventCard()
}
