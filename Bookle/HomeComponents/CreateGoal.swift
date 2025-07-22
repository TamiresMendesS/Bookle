//
//  CreateGoal.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//

import SwiftUI

struct CreateGoal: View {
    @ObservedObject var viewModel = ContentViewModel()
    @Environment(\.dismiss) var dismiss
    
    @State var quant: Int = 0
    @State var note: String = ""
    @State var date = Date()
    
    var body: some View{
        NavigationStack{
            VStack{
                Form{
                    Section{
                        HStack{
                            Text("Quantidade de Livros:")
                            TextField("", value: $quant, formatter: numberFormatter)
                        }
                        DatePicker(
                            "Término de leitura:",
                            selection: $date, in: (Date.now...),
                            displayedComponents: [.date]
                        )
                        .datePickerStyle(.automatic)
                        HStack{
                            Text("Anotações:")
                            TextField("", text: $note)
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
        .toolbar{
            ToolbarItem(placement: .topBarTrailing) {
                Button{
                    viewModel.createGoal(goalNote: note, booksAmount: quant, goalDate: date)
                    dismiss()
                } label: {
                    Text("OK")
                        .foregroundStyle(Color("TextColor"))
                }
            }
        }

    }
    
    let numberFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.zeroSymbol = ""
        return formatter
    }()
}

#Preview {
    CreateGoal()
}
