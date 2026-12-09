//
//  CreateBook.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//
import PhotosUI
import SwiftUI

struct CreateBook: View {
    @ObservedObject var viewModel = ContentViewModel()
    @ObservedObject var book: Books
    @Environment(\.dismiss) var dismiss
    var libApi = LibraryService()
    @State var searchedBook: [BookModel] = []
    @State var pickerImage: PhotosPickerItem?
    @State var selectedImage: UIImage?
    
    @State var bookName: String = ""
    @State var author: String = ""
    @State var chapters: Int = 0
    @State var rating: Int = 0
    
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                ScrollView {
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
                        TextField("", text: $bookName)
                            .textFieldStyle(CustomTextField.CustomizedField())
                            .previewLayout(.sizeThatFits)
                            .foregroundStyle(Color("TextColorAlt"))
                            .padding(.bottom, 16)
                        
                        Button {
                            Task {
                                do {
                                    searchedBook = try await libApi.fetch(searchWord: bookName)
                                } catch {
                                    print("Erro: \(error.localizedDescription)")
                                }
                            }
                            
                        } label: {
                            ZStack {
                                RoundedRectangle(cornerRadius: 8)
                                    .frame(width: 200, height: 50)
                                Text("Adicionar Livro")
                                    .foregroundStyle(.white)
                            }
                        }
                        ForEach(searchedBook.indices, id: \.self) { index in
                            
                            Button {
                                let selectedBook = searchedBook[index]
                                
                                bookName = selectedBook.bookTitle
                                author = selectedBook.authorName.joined(separator: ", ")
                                
                            } label: {
                                VStack(alignment: .leading) {
                                    Text(searchedBook[index].bookTitle)
                                    
                                    Text(searchedBook[index].authorName.joined(separator: ", "))
                                        .font(.caption)
                                }
                                .foregroundStyle(Color("TextColorAlt"))
                            }
                        }
                    }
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
            ToolbarItem(placement: .topBarTrailing) {
                Button{
                    viewModel.createBook(bookTitle: bookName, bookAuthor: author, bookChapters: chapters, bookCoverImg: (selectedImage ?? UIImage(named: "defaultCover"))!, bookStars: rating)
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
