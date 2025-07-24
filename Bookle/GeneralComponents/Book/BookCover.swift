//
//  BookCover.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import PhotosUI
import SwiftUI

struct BookCover: View {
    @State var pickerImage: PhotosPickerItem?
    @State var selectedImage: UIImage?
    
    var body: some View{
        VStack{
            ZStack{
                ZStack{
                    Rectangle()
                        .frame(width: 125, height: 192)
                        .foregroundStyle(Color("BrownDetail"))
                    Image(systemName: "photo.badge.plus.fill")
                        .foregroundStyle(.white)
                        .font(.system(size: 56))
                }
                if selectedImage != nil{
                    Image(uiImage: (selectedImage)!)
                        .resizable()
                        .frame(width: 125, height: 192)
                }else{
                    Image("icon2")
                }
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
    }
}

#Preview {
    BookCover()
}
