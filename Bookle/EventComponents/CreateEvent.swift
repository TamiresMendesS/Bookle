//
//  CreateEvent.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 15/07/25.
//
import SwiftUI

struct CreateEvent: View {
    @ObservedObject var viewModel = ContentViewModel()
    @Environment(\.dismiss) var dismiss
    
    @State var eventTitle: String = ""
    @State var eventDescription: String = ""
    @State var date = Date()
    
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                VStack(alignment: .leading){
                    
                    Text("Título do Evento:")
                    TextField("", text: $eventTitle)
                        .textFieldStyle(CustomTextField.CustomizedField())
                        .previewLayout(.sizeThatFits)
                        .foregroundStyle(Color("TextColor"))
                        .padding(.bottom, 16)
                    
                    DatePicker(
                        "Data e Hora:",
                        selection: $date, in: (Date.now...),
                        displayedComponents: [.date, .hourAndMinute]
                    )
                    .datePickerStyle(.automatic)
                    
                    Text("Descrição:")
                    TextField("", text: $eventDescription)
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
                    viewModel.createEvent(eventTitle: eventTitle, eventDesc: eventDescription, eventDate: date)
                    dismiss()
                } label: {
                    Text("OK")
                        .foregroundStyle(Color("AccentColor"))
                }
            }
        }
    }
}

#Preview {
    CreateEvent()
}
