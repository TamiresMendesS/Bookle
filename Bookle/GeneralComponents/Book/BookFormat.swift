//
//  BookFormat.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI
import PhotosUI

struct BookFormat: View {
    @ObservedObject var books: Books
    @StateObject var viewModel = ContentViewModel()
    
   // let img = UIImage(books.bookCoverImg)
//    let unecodedData = Data(base64Encoded: books.bookCoverImg ?? nil)
//    let image = UIImage(data: unecodedData)
    
    var body: some View{
        VStack{
            ZStack{
                RoundedRectangle(cornerRadius: 4)
                    .frame(width: 88, height: 120)
                    .foregroundStyle(.gray)
                //Image(uiImage: book.bookCoverImg!)
                RoundedRectangle(cornerRadius: 4)
                    .frame(width: 88, height: 120)
                    .foregroundStyle(.blue)
                    .padding(.trailing, 24)
                    .padding(.bottom, 16)
            }
            Text(books.bookTitle ?? "Sem Título")
                .lineLimit(1)
                .padding(.horizontal)
                .padding(.pi)
        }
//            Button{
//                NavigationLink(destination: BookView()){
//                    
//                }
//            }label: {
//                ZStack{
//                    RoundedRectangle(cornerRadius: 4)
//                        .frame(width: 88, height: 120)
//                        .foregroundStyle(.gray)
//                    RoundedRectangle(cornerRadius: 4)
//                        .frame(width: 88, height: 120)
//                        .foregroundStyle(.blue)
//                        .padding(.trailing, 24)
//                        .padding(.bottom, 16)
//                }
           // }
        
    }
}

//#Preview {
//    @Previewable @StateObject var books = Books()
//    
//    BookFormat(books: books)
//}
