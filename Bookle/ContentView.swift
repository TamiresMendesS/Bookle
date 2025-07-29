//
//  ContentView.swift
//  projetoTamires
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

//TODO: AJUSTAR PADDINGS E CHECAR RESPONSIVIDADE
struct ContentView: View {
    var body: some View {
        ZStack{
            TabView{
                HomeView()
                    .tabItem{
                        Label("Home", systemImage: "house")
                    }
                ShelfView()
                    .tabItem{
                        Label("Estante", systemImage: "books.vertical")
                    }
                DataView()
                    .tabItem{
                        Label("Dados", systemImage: "chart.pie")
                    }
                EventView()
                    .tabItem{
                        Label("Eventos", systemImage: "star")
                    }
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
