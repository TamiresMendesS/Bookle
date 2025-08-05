//
//  ContentView.swift
//  projetoTamires
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

//TODO: AJUSTAR PADDINGS E CHECAR RESPONSIVIDADE
struct ContentView: View {
    @ObservedObject var viewModel = ContentViewModel()
    @State var fases = ""
    
    var body: some View {
        ZStack{
            TabView{
                HomeView(fases: $fases)
                    .tabItem{
                        Label("Início", systemImage: "house")
                    }
                ShelfView()
                    .tabItem{
                        Label("Estante", systemImage: "books.vertical")
                    }
                    .onDisappear{
                        fases = GoalProgress.flowerProgression(viewModel: viewModel)
                    }
//                DataView()
//                    .tabItem{
//                        Label("Dados", systemImage: "chart.pie")
//                    }
//                    .onDisappear{
//                        fases = GoalProgress.flowerProgression(viewModel: viewModel)
//                    }
                EventView()
                    .tabItem{
                        Label("Eventos de Leitura", systemImage: "book.fill")
                    }
                    .onDisappear{
                        fases = GoalProgress.flowerProgression(viewModel: viewModel)
                    }
            }
        }
        .onAppear{
            fases = GoalProgress.flowerProgression(viewModel: viewModel)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
