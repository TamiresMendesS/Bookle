//
//  GoalCard.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct GoalCard: View {
    
    var body: some View{
        var fases = GoalProgress()
        
            VStack{
                ZStack{
                    Rectangle()
                        .frame(width: 424, height: 420)
                        .foregroundStyle(Color("GreenBG"))
                    Rectangle()
                        .frame(width: 424, height: 48)
                        .foregroundStyle(Color("BrownDetail"))
                        .padding(.top, 380)
                    Text("Você não possui nenhuma meta ainda...")
                        .foregroundStyle(Color("GreenLowOpacity"))
                        .padding(.bottom, 64)
                    Image(fases.flowerProgression())
                        .resizable()
                        .frame(width: 326, height: 326)
                        .padding(.top, 240)
                        .padding(.trailing, 25)
                }
            }
    }
}

#Preview {
    GoalCard()
}
