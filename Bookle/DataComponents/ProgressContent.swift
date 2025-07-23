//
//  ProgressContent.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct ProgressContent: View {
    var body: some View{
        List{
            Section{
                Text("Livros adicionados: ")
                Text("Finalizados: ")
                Text("Em andamento: ")
                Text("Metas concluídas: ")
            }
            .foregroundStyle(Color("TextColor"))
            .listRowSeparatorTint(Color("TextColor"))
            .listRowBackground(Color.clear)
        }
        .scrollContentBackground(.hidden)
        Text("Sua plantinha atual:")
            .foregroundStyle(Color("TextColor"))
    }
}

#Preview {
    ProgressContent()
}
