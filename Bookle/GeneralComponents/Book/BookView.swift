//
//  BookView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 16/07/25.
//

import SwiftUI

struct BookView: View {
    @ObservedObject var book: Books
   // @ObservedObject var review: Review
    @ObservedObject var viewModel = ContentViewModel()
    
    //var review: Review
    @State var progressionBar: Int = 0
    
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
//                HStack{
//                    Image(systemName: "star.fill")
//                    Image(systemName: "star.fill")
//                    Image(systemName: "star.fill")
//                    Image(systemName: "star.fill")
//                    Image(systemName: "star.fill")
//                }
                Text("Capítulos:  \(convertString)")
                    .font(.title3)
                    .bold()
                    .padding(.top, 16)
                    .padding(.trailing, 230)
                
                Divider()
                    .frame(width: 320)
                    .overlay(Color("TextColor"))
                
//                HStack{
//                    Text("Adicionar Análise")
//                        .font(.title3)
//                        .bold()
//                        .padding(.top, 8)
//                        .padding(.trailing, 170)
//                    NavigationLink(destination: BookReview()){
//                        Image(systemName: "plus")
//                            .font(.title2)
//                            .bold()
//                            .foregroundStyle(Color("TextColor"))
//                    }
//                }
//                
//                List{
//                    Section{
//                        ForEach(viewModel.reviews.suffix(10).reversed()){ review in
//                            ReviewCard(reviewTitle: review.reviewTitle ?? "")
//                                .swipeActions{
//                                    Button(role: .destructive){
//                                        viewModel.deleteReview(review)
//                                        viewModel.getReviews()
//                                    } label: {
//                                        Image(systemName: "trash")
//                                    }
//                                }
//                        }
//                    }
//                    .listRowSeparator(.hidden)
//                    .listRowBackground(Color("BackgroundColor"))
//                }
//                .scrollContentBackground(.hidden)
                
                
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
    }
}

//#Preview {
//    BookView()
//}
