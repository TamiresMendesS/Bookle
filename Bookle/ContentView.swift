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
                    
                if #available(iOS 26.0, *) {
                    EventView()
                        .tabItem{
                            Label("Recomendações", systemImage: "book.fill")
                        }
                        
                } else {
                    // Fallback on earlier versions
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
