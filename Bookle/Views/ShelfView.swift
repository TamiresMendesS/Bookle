//
//  ShelfView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct ShelfView: View {
    @State var searchableText = ""
    
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
            }
            .toolbar{
                ToolbarItem(placement: .navigation){
                    Text("Estante")
                        .font(.title)
                        .bold()
                        .foregroundStyle(Color("TextColor"))
                }
                ToolbarItem{
                    NavigationLink(destination: CreateBook(viewModel: ContentViewModel())){
                        Image(systemName: "plus")
                            .font(.title2)
                            .bold()
                            .foregroundStyle(Color("TextColor"))
                    }
                }
            }
        }
        .searchable(text: $searchableText)
    }
}

#Preview {
    ShelfView()
}
