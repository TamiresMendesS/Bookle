//
//  EventView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct EventView: View {
    @StateObject var viewModel = ContentViewModel()
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
    ]
    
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
                    
                    HStack{
                        Image(systemName: "person.3.fill")
                        Text("Gerenciar grupo de leitura")
                        Button{
                            //talvez subir uma sheet?
                        } label: {
                            Image(systemName: "plus")
                                .bold()
                        }
                    }
                    ParticipantCard()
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
