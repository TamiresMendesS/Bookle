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
                    TextField("Quantidade de Livros", text: $qtde)
                    TextField("Período de leitura", text: $qtde)
                    TextField("Anotações", text: $qtde)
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
