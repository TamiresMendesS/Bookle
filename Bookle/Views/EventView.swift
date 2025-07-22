//
//  EventView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct EventView: View {
    @StateObject var viewModel = ContentViewModel()
    
//    let columns = [
//        GridItem(.fixed(4)),
//        GridItem(.fixed(4)),
//    ]
    
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                VStack(alignment: .leading){
                    HStack{
                        Image(systemName: "bell.fill")
                        Text("Eventos marcados")
                    }
                    
//                    ScrollView{
//                        LazyVGrid(columns: columns){
//                                ForEach(viewModel.events) { event in
//                                    EventCard()
//                            }
//                        }
//                    }
//                    .onAppear{
//                        viewModel.getEvents()
//                    }
                    //dividir o EventCard em dois
                    
                    
                    VStack{
                        ScrollView{
                            ForEach(viewModel.events.suffix(5).reversed()){event in
                                EventCard(title: event.eventTitle ?? "", date: event.eventDate ?? Date.now)
                            }
                        }
                    }
                    .onAppear{
                        viewModel.getEvents()
                    }
                    
//                    HStack{
//                        Image(systemName: "person.3.fill")
//                        Text("Gerenciar grupo de leitura")
//                    }
//                    ParticipantCard()
                    HStack{
                        Image(systemName: "shippingbox.fill")
                        Text("Sortear sugestões de leitura")
                            .underline()
                    }
                }
                .foregroundStyle(Color("TextColor"))
            }
            .toolbar{
                ToolbarItem(placement: .navigation){
                    Text("Eventos")
                        .font(.title)
                        .bold()
                        .foregroundStyle(Color("TextColor"))
                }
                ToolbarItem{
                    NavigationLink(destination: CreateEvent()){
                        Image(systemName: "plus")
                            .font(.title2)
                            .bold()
                            .foregroundStyle(Color("TextColor"))
                    }
                }
            }
        }
    }
}

#Preview {
    EventView()
}
