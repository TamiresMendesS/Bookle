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
//                HStack{
//                    Image(systemName: "star.fill")
//                    Image(systemName: "star.fill")
//                    Image(systemName: "star.fill")
//                    Image(systemName: "star.fill")
//                    Image(systemName: "star.fill")
//                }
                Text("Capítulos:  \(convertString)")
                    .font(.title2)
                    .bold()
                    .padding(.top, 8)
                    .padding(.trailing, 32)
            }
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
