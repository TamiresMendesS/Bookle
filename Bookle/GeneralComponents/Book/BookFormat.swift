////
////  BookFormat.swift
////  Bookle
////
////  Created by Tamires Mendes da Silva on 14/07/25.
////
//import SwiftUI
//import PhotosUI
////TODO: TEM ALGUMA COISA ERRADA AQUI
///
// TODO: APAGAR 
//struct BookFormat: View {
//    @StateObject var viewModel = ContentViewModel()
//    
//    var body: some View{
//        ZStack{
//            ForEach(viewModel.books, id: \.id){ book in
//                NavigationLink(destination: BookView(book: book)){
//                    VStack{
//                        ZStack{
//                            RoundedRectangle(cornerRadius: 4)
//                                .frame(width: 88, height: 120)
//                                .foregroundStyle(.gray)
//                            let imgCover = UIImage(data: book.bookCoverImg!)
//                            Image(uiImage: imgCover!)
//                                .resizable()
//                                .frame(width: 88, height: 120)
//                                .padding(.trailing, 24)
//                                .padding(.bottom, 16)
//                        }
//                        Text(book.bookTitle ?? "Sem Título")
//                            .lineLimit(1)
//                            .padding(.horizontal)
//                            .padding(.pi)
//                    }
//                }
//            }
//        }
//        .onAppear{
//            viewModel.getBook()
//        }
//    }
//}
//
//#Preview {
//    BookFormat()
//}
//
//
