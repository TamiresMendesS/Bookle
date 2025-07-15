//
//  GoalsView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//

import SwiftUI

struct GoalsView: View {
    @State var qtde: String = ""
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                GoalCard()
                    .padding(.bottom, 568)
                VStack(alignment: .leading){
                    Text("Crie metas para se motivar!")
                    Text("Determine sua meta de leitura com os requisitos que deseja.")
                }
                .foregroundStyle(Color("TextColor"))
                CreateGoal()
            }
        }
        .toolbar{
            ToolbarItem(placement: .topBarTrailing) {
                Button{
                } label: {
                    Text("OK")
                        .foregroundStyle(Color("TextColor"))
                }
            }
        }
    }
}

#Preview {
    GoalsView()
}
