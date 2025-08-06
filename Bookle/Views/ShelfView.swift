//
//  ShelfView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct ShelfView: View {
    @StateObject var viewModel = ContentViewModel()
    @State var book = Books()
    @State var searchableText = ""
    var flowerProgress = GoalProgress()
    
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
                        ForEach(viewModel.books, id: \.id) { book in
                            NavigationLink(destination: BookView(book: book)){
                                VStack{
                                    ZStack{
                                        RoundedRectangle(cornerRadius: 4)
                                            .frame(width: 88, height: 120)
                                            .foregroundStyle(.gray)
                                        let imgCover = UIImage(data: book.bookCoverImg!)
                                        Image(uiImage: imgCover!)
                                            .resizable()
                                            .frame(width: 88, height: 120)
                                            .padding(.trailing, 24)
                                            .padding(.bottom, 16)
                                    }
                                    Text(book.bookTitle ?? "Sem Título")
                                        .lineLimit(1)
                                        .padding(.horizontal)
                                        .padding(.pi)
                                }
                                .contextMenu{
                                    Button(role: .destructive){
                                        viewModel.deleteBook(book)
                                        viewModel.getBook()
                                    } label: {
                                        Label("Deletar livro", systemImage: "trash")
                                    }
                                }
                            }
                        }
                    }
                    .padding(.leading, 16)
                }
                .padding()
                .scrollIndicators(.hidden)
                .onAppear(perform: viewModel.getBook)
            }
            .toolbar{
                ToolbarItem(placement: .navigation){
                    Text("Estante")
                        .font(.title)
                        .bold()
                        .foregroundStyle(Color("TextColor"))
                }
                ToolbarItem{
                    NavigationLink(destination: CreateBook(viewModel: ContentViewModel(), book: book)){
                        Image(systemName: "plus")
                            .font(.title2)
                            .bold()
                            .foregroundStyle(Color("TextColor"))
                    }
                }
            }
        }
      //  .searchable(text: $searchableText)
    }
}

#Preview {
    ShelfView()
}
