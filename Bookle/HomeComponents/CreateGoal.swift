//
//  CreateGoal.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//

import SwiftUI

struct CreateGoal: View {
    @State var qtde: String = ""
    var body: some View{
        VStack{
            Form{
                Section{
                    HStack{
                        Text("Quantidade de Livros:")
                        TextField("", text: $qtde)
                    }
                    HStack{
                        Text("Período de leitura:")
                        TextField("", text: $qtde)
                    }
                    HStack{
                        Text("Anotações:")
                        TextField("", text: $qtde)
                    }
                }
                .foregroundColor(Color("TextColor"))
                .listRowSeparatorTint(Color("TextColor"))
                .listRowBackground(Color.clear)
            }
            .scrollContentBackground(.hidden)
            .padding(.top, 580)
        }
    }
}

#Preview {
    CreateGoal()
}
