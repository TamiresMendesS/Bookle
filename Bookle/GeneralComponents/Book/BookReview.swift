//
//  BookReview.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 29/07/25.
//

import SwiftUI

struct BookReview: View {
    @State var titleReview: String = ""
    @State var writtenReview: String = ""
    
    var body: some View{
        ZStack{
            Color("BackgroundColor")
                .ignoresSafeArea()
            VStack(alignment: .leading){
                
                Text("Participante:")
                TextField("", text: $titleReview)
                    .textFieldStyle(CustomTextField.CustomizedField())
                    .previewLayout(.sizeThatFits)
                    .foregroundStyle(Color("TextColor"))
                    .padding(.bottom, 16)
                
                Text("Sugestão de leitura:")
                TextField("", text: $writtenReview)
                    .textFieldStyle(CustomTextField.CustomizedField())
                    .previewLayout(.sizeThatFits)
                    .foregroundStyle(Color("TextColor"))
                    .padding(.bottom, 16)
                }
            .padding()
            }
            .foregroundStyle(Color("TextColor"))
            .bold()
            .toolbar{
                ToolbarItem{
                    Image(systemName: "plus")
                        .font(.title2)
                        .bold()
                        .foregroundStyle(Color("TextColor"))
                }
            }
        }
        
    }


#Preview {
    BookReview()
}
