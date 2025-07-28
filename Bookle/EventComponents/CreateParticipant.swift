//
//  CreateParticipant.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//
import SwiftUI

struct CreateParticipant: View {
    @ObservedObject var viewModel = ContentViewModel()
    @Environment(\.dismiss) var dismiss
    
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
                    Button{
                        viewModel.createParticipant(name: participantName, sugestion: sugestion)
                        dismiss()
                    } label: {
                        ZStack{
                            RoundedRectangle(cornerRadius: 4)
                                .frame(width: 364, height: 48)
                                .foregroundStyle(Color("TextColor"))
                            Text("Adicionar")
                                .foregroundStyle(Color("InvertedTextColor"))
                        }
                    }
                }
                .padding()
                .padding(.bottom, 320)
            }
            .foregroundStyle(Color("TextColor"))
            .bold()
        }
    }
}

#Preview {
    CreateParticipant()
}
