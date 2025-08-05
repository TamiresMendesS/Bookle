//
//  BookReview.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 29/07/25.
//

import SwiftUI

struct BookReview: View {
    @ObservedObject var book: Books
    @ObservedObject var viewModel = ContentViewModel()
    @Environment(\.dismiss) var dismiss
    
    @State var titleReview: String = ""
    @State var writtenReview: String = ""
    
    var body: some View{
        
        ZStack{
            Color("BackgroundColor")
                .ignoresSafeArea()
            VStack(alignment: .leading){
                
                Text("Título da Review:")
                TextField("", text: $titleReview)
                    .textFieldStyle(CustomTextField.CustomizedField())
                    .previewLayout(.sizeThatFits)
                    .foregroundStyle(Color("TextColor"))
                    .padding(.bottom, 5)
                
                Text("Análise:")
                    .padding(.bottom, 56)
                TextField("", text: $writtenReview, axis: .vertical)
                    .textFieldStyle(CustomTextField.OtherField())
                    .previewLayout(.sizeThatFits)
                    .foregroundStyle(Color("TextColor"))
                    .padding(.bottom, 380)
                    .lineLimit(5...30)
                }
            .padding()
            }
            .foregroundStyle(Color("TextColor"))
            .bold()
            .toolbar{
                ToolbarItem{
                    Button{
                        viewModel.createReview(reviewTitle: titleReview, reviewWritten: writtenReview, bookId: book.id ?? UUID())
                        dismiss()
                    } label: {
                        Text("OK")
                            .foregroundStyle(Color("TextColor"))
                    }
                }
            }
        }
        
    }


//#Preview {
//    BookReview()
//}
