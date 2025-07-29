////
////  BookCover.swift
////  Bookle
////
////  Created by Tamires Mendes da Silva on 14/07/25.
////
//import PhotosUI
//import SwiftUI
// TODO: APAGAR
//struct BookCover: View {
//    @State var pickerImage: PhotosPickerItem?
//    @State var selectedImage: UIImage?
//    
//    let imagePermission = PhotosPermission()
//    
//    var body: some View{
//        VStack{
//            ZStack{
//                if selectedImage != nil{
//                    Image(uiImage: (selectedImage)!)
//                        .resizable()
//                        .frame(width: 125, height: 192)
//                } else {
//                    Image("defaultCover")
//                        .resizable()
//                        .frame(width: 125, height: 192)
//                }
//            }
//            
//            PhotosPicker(selection: $pickerImage, matching: .images){
//                Text("Adicionar imagem")
//            }
//            
//            .onChange(of: pickerImage) { oldValue, newValue in
//                Task{
//                    guard let imageData = try await pickerImage?.loadTransferable(type: Data.self) else { return }
//                    guard let inputImage = UIImage(data: imageData) else { return }
//                    selectedImage = inputImage
//                }
//            }
//        }
//    }
//}
//
//#Preview {
//    BookCover()
//}
