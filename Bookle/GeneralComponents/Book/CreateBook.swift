//
//  CreateBook.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//
import PhotosUI
import SwiftUI

//TODO: TALVEZ REMOVER FAVORITOS DO CONTROLLER OU MUDAR LÁ

struct CreateBook: View {
    @ObservedObject var viewModel = ContentViewModel()
    @ObservedObject var book: Books
    @Environment(\.dismiss) var dismiss
    
    @State var pickerImage: PhotosPickerItem?
    @State var selectedImage: UIImage?
    
    @State var title: String = ""
    @State var author: String = ""
    @State var chapters: Int = 0
    @State var rating: Int = 0
    //@State var isFavorite: Bool = false
    
    var body: some View{
        var favoriteVar = BookView(book: book)
        
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                VStack(alignment: .leading){
                    VStack{
                        if selectedImage != nil{
                            Image(uiImage: (selectedImage)!)
                                .resizable()
                                .frame(width: 125, height: 192)
                        } else {
                            Image("defaultCover")
                                .resizable()
                                .frame(width: 125, height: 192)
                        }
                        
                        PhotosPicker(selection: $pickerImage, matching: .images){
                            Text("Adicionar imagem")
                        }
                        
                        .onChange(of: pickerImage) { oldValue, newValue in
                            Task{
                                guard let imageData = try await pickerImage?.loadTransferable(type: Data.self) else { return }
                                guard let inputImage = UIImage(data: imageData) else { return }
                                selectedImage = inputImage
                            }
                        }
                    }
                        .padding(.leading, 116)
                        .padding(.bottom, 16)
                    
                    HStack{
                        Text("Estrelas: ")
                        Picker("Rating", selection: $rating){
                            ForEach(0..<6){
                                Text(String($0))
                            }
                        }
                    }
                    
                    Text("Título do Livro:")
                    TextField("", text: $title)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColorAlt"))
                        .padding(.bottom, 16)
                    
                    Text("Escritor(a):")
                    TextField("", text: $author)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColorAlt"))
                        .padding(.bottom, 16)
                    
                    Text("Quantidade de Capítulos:")
                    TextField("", value: $chapters, formatter: numberFormatter)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColorAlt"))
                        .padding(.bottom, 16)
                }
                .padding()
            }
            .foregroundStyle(Color("TextColorAlt"))
            .bold()
        }
        .onAppear{
            PHPhotoLibrary.requestAuthorization(for: .readWrite) { status in
                switch status{
                case .authorized:
                    print("Acesso de fotos autorizado.")
                case .denied, .restricted:
                    print("Acesso de fotos negado ou restrito.")
                case .notDetermined:
                    print("Acesso de fotos não determinado.")
                case .limited:
                    print("Acesso de fotos limitado.")
                @unknown default:
                    print("Acesso de fotos desconhecido.")
                }
            }
        }
        .toolbar{
//            ToolbarItem(placement: .principal){
//                    Button{
//                        isFavorite = true
//                    } label: {
//                        Image(systemName: isFavorite ? "star.fill" : "star")
//                            .resizable()
//                            .frame(width: 36, height: 36)
//                            .foregroundStyle(Color("TextColor"))
//                            .padding()
////                                    .onTapGesture{
////                                        book.isFav = isFavorite
////                                    }
//                    }
//                }
            ToolbarItem(placement: .topBarTrailing) {
                Button{
                    viewModel.createBook(bookTitle: title, bookAuthor: author, bookChapters: chapters, bookCoverImg: (selectedImage ?? UIImage(named: "defaultCover"))!, bookStars: rating)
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
    @Previewable @State var book = Books()
    
    CreateBook(book: book)
}
//
//ToolbarItem(placement: .principal){
//        Button{
//            isFavorite = true
//        } label: {
//            Image(systemName: isFavorite ? "star.fill" : "star")
//                .resizable()
//                .frame(width: 36, height: 36)
//                .foregroundStyle(Color("TextColor"))
//                .padding()
////                        .onTapGesture{
////                            book.isFav = isFavorite
////                        }
//        }
//    }
