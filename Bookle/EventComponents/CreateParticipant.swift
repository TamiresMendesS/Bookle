//
//  CreateParticipant.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//
import SwiftUI

struct CreateParticipant: View {
    @State var participantName: String = ""
    @State var sugestion: String = ""
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                VStack(alignment: .leading){
                    
                    Text("Participante:")
                    TextField("", text: $participantName)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColor"))
                        .padding(.bottom, 16)
                    
                    Text("Sugestão de leitura:")
                    TextField("", text: $sugestion)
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
                        .foregroundStyle(Color("AccentColor"))
                }
            }
        }
    }
}

#Preview {
    CreateParticipant()
}
