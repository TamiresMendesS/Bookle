//
//  CreateEvent.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//
import SwiftUI

struct CreateEvent: View {
    @State var texto: String = ""
    
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                VStack(alignment: .leading){
                    
                    Text("Título do Evento:")
                    TextField("", text: $texto)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColor"))
                        .padding(.bottom, 16)
                    
                    Text("Data:")
                    TextField("", text: $texto)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColor"))
                        .padding(.bottom, 16)
                    
                    Text("Descrição:")
                    TextField("", text: $texto)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColor"))
                        .padding(.bottom, 16)
                        
                }
                .padding()
                .padding(.bottom, 320)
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
    CreateEvent()
}
