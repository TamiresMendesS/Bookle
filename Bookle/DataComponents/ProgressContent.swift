//
//  ProgressContent.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct ProgressContent: View {
    @ObservedObject var viewModel = ContentViewModel()
    
    var body: some View{
        let convertString = String(viewModel.books.count)
        let eventString = String(viewModel.events.count)
        let participantString = String(viewModel.participants.count)
        
        List{
            Section{
                Text("Livros adicionados: \(convertString)")
//                Text("Finalizados: 0")
//                Text("Em andamento: 2")
                Text("Eventos de leitura adicionados: \(eventString)")
                Text("Participantes em eventos adicionados: \(participantString)")
            }
            .foregroundStyle(Color("TextColor"))
            .listRowSeparatorTint(Color("TextColor"))
            .listRowBackground(Color.clear)
        }
        .onAppear{
            viewModel.getBook()
        }
        .scrollContentBackground(.hidden)
//        Text("Sua plantinha atual:")
//            .foregroundStyle(Color("TextColor"))
    }
}

#Preview {
    ProgressContent()
}
