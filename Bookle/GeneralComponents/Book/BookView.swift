//
//  BookView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 16/07/25.
//

import SwiftUI

struct BookView: View {
    @ObservedObject var book: Books
    @ObservedObject var viewModel = ContentViewModel()
    
    @State var progressionBar: Int = 0
    @State var isFavorite: Bool = false
    
    var body: some View{
        let convertString = String(book.bookChapters)
        
        ZStack{
            Color("BackgroundColor")
                .ignoresSafeArea()
            VStack{
                let imgCover = UIImage(data: book.bookCoverImg!)
                Image(uiImage: imgCover!)
                    .resizable()
                    .frame(width: 125, height: 192)
                Text(book.bookTitle ?? "Sem título")
                    .font(.title2)
                    .bold()
                Text(book.bookAuthor ?? "Sem autor")
                    .foregroundStyle(.white)
                
                if book.bookStars == 1{
                    HStack{
                        Image(systemName: "star.fill")
                        Image(systemName: "star")
                        Image(systemName: "star")
                        Image(systemName: "star")
                        Image(systemName: "star")
                    }
                } else if book.bookStars == 2{
                    HStack{
                        Image(systemName: "star.fill")
                        Image(systemName: "star.fill")
                        Image(systemName: "star")
                        Image(systemName: "star")
                        Image(systemName: "star")
                    }
                } else if book.bookStars == 3{
                    HStack{
                        Image(systemName: "star.fill")
                        Image(systemName: "star.fill")
                        Image(systemName: "star.fill")
                        Image(systemName: "star")
                        Image(systemName: "star")
                    }
                } else if book.bookStars == 4{
                    HStack{
                        Image(systemName: "star.fill")
                        Image(systemName: "star.fill")
                        Image(systemName: "star.fill")
                        Image(systemName: "star.fill")
                        Image(systemName: "star")
                    }
                } else if book.bookStars == 5{
                    HStack{
                        Image(systemName: "star.fill")
                        Image(systemName: "star.fill")
                        Image(systemName: "star.fill")
                        Image(systemName: "star.fill")
                        Image(systemName: "star.fill")
                    }
                } else {
                    HStack{
                        Image(systemName: "star")
                        Image(systemName: "star")
                        Image(systemName: "star")
                        Image(systemName: "star")
                        Image(systemName: "star")
                    }
                }
                
                Text("Capítulos:  \(convertString)")
                    .font(.title3)
                    .bold()
                    .padding(.top, 16)
                    .padding(.trailing, 230)
                
                Divider()
                    .frame(width: 320)
                    .overlay(Color("TextColor"))
                
                HStack{
                    Text("Adicionar Análise")
                        .font(.title3)
                        .bold()
                        .padding(.top, 8)
                        .padding(.trailing, 170)
                    NavigationLink(destination: BookReview(book: book)){
                        Image(systemName: "plus")
                            .font(.title2)
                            .bold()
                            .foregroundStyle(Color("TextColor"))
                    }
                }
                
                List{
                    Section{
                        ForEach(viewModel.reviews.filter({ $0.bookId == book.id})) { review in
                            NavigationLink(destination: ReviewView(review: review)){
                                ReviewCard(reviewTitle: review.reviewTitle ?? "")
                                    .swipeActions{
                                        Button(role: .destructive){
                                            viewModel.deleteReview(review)
                                            viewModel.getReviews()
                                        } label: {
                                            Image(systemName: "trash")
                                        }
                                    }
                            }
                        }
                    }
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color("BackgroundColor"))
                }
                .scrollContentBackground(.hidden)
                .scrollIndicators(.hidden)
                
                
                //                Text("Progresso dos Capítulos: ")
                //fazer aqui uma barra de progresso provavelmente
                //                ProgressView(value: book.bookChapters)
                //                Button("More") { progressionBar+=0.05 }
                
            }
            .padding(.bottom, 20)
            .onAppear(perform: viewModel.getReviews)
        }
        .foregroundStyle(Color("TextColor"))
        .onAppear(){
            viewModel.getBook()
        }
        .toolbar{
            ToolbarItem(placement: .confirmationAction){
                    Button{
                        isFavorite.toggle()
                        book.isFav = isFavorite
                    } label: {
                        Image(systemName: book.isFav ? "star.fill" : "star")
                            .resizable()
                            .frame(width: 36, height: 36)
                            .foregroundStyle(Color("GoldenDetail"))
                            .padding()
                            .onTapGesture{
                                viewModel.toggleFav(book)
                            }
                    }
                }
        }
    }
}

//#Preview {
//    BookView()
//}
