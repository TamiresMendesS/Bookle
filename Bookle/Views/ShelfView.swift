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
   // @ObservedObject var books: Books
    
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
                ScrollView{
                    LazyVGrid(columns: columns){
                        GridRow{
                            ForEach(viewModel.books) { book in
//                                VStack{
//                                    VStack{
//                                        ZStack{
//                                            RoundedRectangle(cornerRadius: 4)
//                                                .frame(width: 88, height: 120)
//                                                .foregroundStyle(.gray)
//                                            let imgCover = UIImage(data: books.bookCoverImg!)
//                                            Image(uiImage: imgCover!)
//                                                .resizable()
//                                                .frame(width: 88, height: 120)
//                                                .padding(.trailing, 24)
//                                                .padding(.bottom, 16)
//                                        }
//                                        Text(books.bookTitle ?? "Sem Título")
//                                            .lineLimit(1)
//                                            .padding(.horizontal)
//                                            .padding(.pi)
//                                    }
//                                    
//                                    
//                                }
                            }
                        }
                    }
                    .padding(.leading, 16)
                }
                .padding()
                .scrollIndicators(.hidden)
                .onAppear{
                    viewModel.getBook()
                }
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
    //@Previewable @StateObject var books = Books()
    
    ShelfView()
}
