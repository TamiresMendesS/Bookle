//
//  CreateBook.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//
import PhotosUI
import SwiftUI

struct CreateBook: View {
    @ObservedObject var viewModel: ContentViewModel
    @Environment(\.dismiss) var dismiss
    
    @State var title: String = ""
    @State var author: String = ""
    @State var chapters: Int = 0
    
    @State var pickerImage: PhotosPickerItem?
    @State var selectedImage: UIImage?
    
    @State var texto: String = ""
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                VStack(alignment: .leading){
                    BookCover()
                        .padding(.leading, 116)
                        .padding(.bottom, 16)
                    
                    Text("Título do Livro:")
                    TextField("", text: $title)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColor"))
                        .padding(.bottom, 16)
                    
                    Text("Escritor(a):")
                    TextField("", text: $author)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColor"))
                        .padding(.bottom, 16)
                    
                    Text("Quantidade de Capítulos:")
                    TextField("", value: $chapters, formatter: numberFormatter)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColor"))
                        .padding(.bottom, 16)
                }
                .padding()
            }
            .foregroundStyle(Color("TextColor"))
            .bold()
        }
        .toolbar{
            ToolbarItem(placement: .topBarTrailing) {
                Button{
                    viewModel.createBook(bookTitle: title, bookAuthor: author, bookChapters: chapters)
                    dismiss()
                } label: {
                    Text("OK")
                        .foregroundStyle(Color("TextColor"))
                }
            }
        }
    }
    
    let numberFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.zeroSymbol = ""
        return formatter
    }()
    
}

#Preview {
    CreateBook(viewModel: ContentViewModel())
}
