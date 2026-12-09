//
//  GoalCard.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct GoalCard: View {
    
    @ObservedObject var viewModel = ContentViewModel()
    @Binding var fases: String

    var body: some View{
            VStack{
                ZStack{
                    Rectangle()
                        .frame(width: 424, height: 420)
                        .foregroundStyle(Color("GreenBG"))
                    Rectangle()
                        .frame(width: 424, height: 48)
                        .foregroundStyle(Color("BrownDetail"))
                        .padding(.top, 380)
                    Text("Adicione livros e acompanhe sua leitura!")
                        .foregroundStyle(Color("GreenLowOpacity"))
                        .padding(.bottom, 72)
                        .padding(.trailing, 20)
                    Image(fases)
                        .resizable()
                        .frame(width: 326, height: 326)
                        .padding(.top, 240)
                        .padding(.trailing, 25)
                }
            }
    }
}

#Preview {
    @Previewable @State var fases = ""
    GoalCard(fases: $fases)
}
