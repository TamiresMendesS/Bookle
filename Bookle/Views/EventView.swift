//
//  EventView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct EventView: View {
    @StateObject var viewModel = ContentViewModel()
    @State var isClicked = false
    
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                
                //MARK: - ÁREA DE ADD EVENTOS
                VStack(alignment: .leading){
                    HStack{
                        Image(systemName: "bell.fill")
                        Text("Eventos marcados")
                    }
                    VStack{
                        ScrollView(showsIndicators: false){
                            ForEach(viewModel.events.suffix(10).reversed()){event in
                                EventCard(title: event.eventTitle ?? "", date: event.eventDate ?? Date.now)
                            }
                        }
                    }
                    .onAppear{
                        viewModel.getEvents()
                    }
                    
                    //MARK: - ÁREA DE ADD PARTICIPANTES
                    HStack{
                        Image(systemName: "person.3.fill")
                        Text("Gerenciar grupo de leitura")
                    }
                    VStack{
                        ScrollView(showsIndicators: false){
                            ForEach(viewModel.participants.suffix(10).reversed()){participant in
                                ParticipantCard(participantName: participant.name ?? "", participantSugestion: participant.sugestion ?? "")
                            }
                        }
                    }
                    .onAppear{
                        viewModel.getParticipants()
                    }
                    
                    //MARK: - botão para add participate
                    Button {
                        isClicked.toggle()
                    } label: {
                        ZStack{
                            RoundedRectangle(cornerRadius: 4)
                                .frame(width: 364, height: 35)
                                .foregroundStyle(Color("TextColor"))
                            Image(systemName: "plus")
                                .font(.title2)
                                .bold()
                                .foregroundStyle(Color("InvertedTextColor"))
                        }
                    }
                    .sheet(isPresented: $isClicked, content: {
                        CreateParticipant()
                    })
                    
                    //MARK: - ÁREA DE SORTEIO (provavelmente vai ser removido)
//                    HStack{
//                        Image(systemName: "shippingbox.fill")
//                        Text("Sortear sugestões de leitura")
//                            .underline()
//                    }
//                    .padding(.leading, 50)
//                    .padding(.bottom, 25)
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
