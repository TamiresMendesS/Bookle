//
//  CreateBook.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//
import PhotosUI
import SwiftUI

struct CreateBook: View {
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
                    TextField("", text: $texto)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColor"))
                        .padding(.bottom, 16)
                    
                    Text("Escritor(a):")
                    TextField("", text: $texto)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColor"))
                        .padding(.bottom, 16)
                    
                    Text("Quantidade de Capítulos:")
                    TextField("", text: $texto)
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
                } label: {
                    Text("OK")
                        .foregroundStyle(Color("TextColor"))
                }
            }
        }
    }
}

#Preview {
    CreateBook()
}
