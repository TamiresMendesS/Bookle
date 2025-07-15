//
//  HomeView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct HomeView: View {
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                GoalCard()
                    .padding(.bottom, 568)
                VStack{
                    Text("Em Andamento")
                        .font(.title2)
                        .bold()
                    Text("Recentes")
                        .font(.title2)
                        .bold()
                }
                .foregroundStyle(Color("TextColor"))
            }
            .toolbar{
                ToolbarItem(placement: .navigation){
                    NavigationLink(destination: GoalsView()){
                        HStack{
                            Text("Metas")
                                .foregroundStyle(Color("BlueDetail"))
                                .bold()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(Color("BlueDetail"))
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
