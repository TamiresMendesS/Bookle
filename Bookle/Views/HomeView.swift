//
//  HomeView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct HomeView: View {
    var body: some View{
        ZStack{
            Color("BackgroundColor")
                .ignoresSafeArea()
            GoalsSection()
                .padding(.bottom, 568)
            VStack{
                Text("Em Andamento")
                    .font(.title2)
                    .bold()
                    .foregroundStyle(Color("TextColor"))
                Text("Recentes")
                    .font(.title2)
                    .bold()
                    .foregroundStyle(Color("TextColor"))
            }
        }
    }
}

#Preview {
    HomeView()
}
