//
//  ParticipantCard.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//

import SwiftUI

struct ParticipantCard: View {
    @State var participantName: String = ""
    @State var participantSugestion: String = ""
    
    var body: some View{
        ZStack{
            RoundedRectangle(cornerRadius: 4)
                .frame(width: 364, height: 48)
                .foregroundStyle(Color("TextColor"))
            HStack{
                Text(participantName) //nome do participante
                Text("-")
                Text(participantSugestion) //sugestão
            }
            .foregroundStyle(Color("InvertedTextColor"))
            .bold()
        }
    }
}

#Preview {
    ParticipantCard(participantName: "", participantSugestion: "")
}
