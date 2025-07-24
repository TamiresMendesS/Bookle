////
////  BookFormat.swift
////  Bookle
////
////  Created by Tamires Mendes da Silva on 14/07/25.
////
//import SwiftUI
//import PhotosUI
//
//struct BookFormat: View {
//    @ObservedObject var books: Books
//    @StateObject var viewModel = ContentViewModel()
//    @State var isClicked = false
//    
//    var body: some View{
//        VStack{
//            VStack{
//                ZStack{
//                    RoundedRectangle(cornerRadius: 4)
//                        .frame(width: 88, height: 120)
//                        .foregroundStyle(.gray)
//                    let imgCover = UIImage(data: books.bookCoverImg!)
//                    Image(uiImage: imgCover!)
//                        .resizable()
//                        .frame(width: 88, height: 120)
//                        .padding(.trailing, 24)
//                        .padding(.bottom, 16)
//                }
//                Text(books.bookTitle ?? "Sem Título")
//                    .lineLimit(1)
//                    .padding(.horizontal)
//                    .padding(.pi)
//            }
//            
//            
//        }
//    }
//    
//    //#Preview {
//    //    @Previewable @StateObject var books = Books()
//    //
//    //    BookFormat(books: books)
//    //}
//}
////            Button{
////                isClicked.toggle()
////            }label: {
////                ZStack{
////                    RoundedRectangle(cornerRadius: 4)
////                        .frame(width: 88, height: 120)
////                        .foregroundStyle(.gray)
////                    RoundedRectangle(cornerRadius: 4)
////                        .frame(width: 88, height: 120)
////                        .foregroundStyle(.blue)
////                        .padding(.trailing, 24)
////                        .padding(.bottom, 16)
////                }
////            }
////        }
////        .sheet(isPresented: $isClicked, content: {
////            BookView(book: books)
////        })
