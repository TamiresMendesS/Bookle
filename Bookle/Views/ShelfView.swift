//
//  ShelfView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct ShelfView: View {
    @StateObject var viewModel = ContentViewModel()
    @State var searchableText = ""
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
    ]
    
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                
//                LazyVGrid(columns: columns){
//                        GridRow{
//                            ForEach() { _ in
//                                BookFormat()
//                            }
//                    }
//                }
                
//                VStack{
//                    ForEach(viewModel.books.suffix(5).reversed()){book in
//                        BookFormat()
//                    }
//                }
//                .onAppear{
//                    viewModel.getBook()
//                }
                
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
