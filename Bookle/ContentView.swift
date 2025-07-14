//
//  ContentView.swift
//  projetoTamires
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{
            HomeView()
                .tabItem{
                    Label("Home", systemImage: "house")
                }
            HomeView()
                .tabItem{
                    Label("Home", systemImage: "books.vertical")
                }
            HomeView()
                .tabItem{
                    Label("Home", systemImage: "chart.pie")
                }
            HomeView()
                .tabItem{
                    Label("Home", systemImage: "star")
                }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
