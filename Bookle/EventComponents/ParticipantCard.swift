//
//  ParticipantCard.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//

import SwiftUI

struct ParticipantCard: View {
    var body: some View{
        ZStack{
            RoundedRectangle(cornerRadius: 4)
                .frame(width: 364, height: 48)
                .foregroundStyle(Color("TextColor"))
            HStack{
                Text("Tamires") //nome do participante
                Text("A Casa de Hades") //sugestão
            }
            .foregroundStyle(Color("InvertedTextColor"))
            .bold()
        }
    }
}

#Preview {
    ParticipantCard()
}
