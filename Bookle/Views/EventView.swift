//
//  EventView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct EventView: View {
    // @ObservedObject var event: Events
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
                        Image(systemName: "book.closed.fill")
                        Text("Reuniões de leitura")
                    }
                    .padding()
                    List{
                        Section{
                            ForEach(viewModel.events.reversed()){event in
                                let eventNotification = Notification(event: event)
                                
                                HStack{
                                    EventCard(title: event.eventTitle ?? "", date: event.eventDate ?? Date.now)
                                    Button{
                                        requirePermission()
                                        eventNotification.userNotification()
                                    }
                                    label: {
                                        Image(systemName: event.eventNotification ? "checkmark.square.fill" : "checkmark.square")
                                            .resizable()
                                            .frame(width: 36, height: 36)
                                            .foregroundStyle(Color("TextColor"))
                                            .padding()
                                            .onTapGesture{
                                                viewModel.toggleDone(event)
                                            }
                                    }
                                }
                                .swipeActions{
                                    Button(role: .destructive){
                                        viewModel.deleteEvent(event)
                                        viewModel.getEvents()
                                    } label: {
                                        Image(systemName: "trash")
                                    }
                                }
                            }
                        }
                        .listRowSeparator(.hidden)
                        .listRowBackground(Color("BackgroundColor"))
                        .listRowInsets(EdgeInsets())
                        
                    }
                    .scrollContentBackground(.hidden)
                    .onAppear{
                        viewModel.getEvents()
                    }
                    
                    //MARK: - ÁREA DE ADD PARTICIPANTES
                    HStack{
                        Image(systemName: "person.3.fill")
                        Text("Gerenciar grupo de leitura")
                    }
                    .padding()
                    VStack{
                        ScrollView(showsIndicators: false){
                            ForEach(viewModel.participants.reversed()){participant in
                                ParticipantCard(participantName: participant.name ?? "", participantSugestion: participant.sugestion ?? "")
                                    .contextMenu{
                                        Button(role: .destructive){
                                            viewModel.deleteParticipant(participant)
                                            viewModel.getParticipants()
                                        } label: {
                                            Label("Deletar participante", systemImage: "trash")
                                        }
                                    }
                            }
                        }
                    }
                    .padding()
                    .onAppear{
                        viewModel.getParticipants()
                    }
                    
                    //MARK: - botão para add participante
                    Button {
                        isClicked.toggle()
                    } label: {
                        VStack{
                            Text("Adicionar participante")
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
                    }
                    .padding()
                    .sheet(isPresented: $isClicked, content: {
                        CreateParticipant()
                    })
                    
                }
                .foregroundStyle(Color("TextColor"))
            }
            .toolbar{
                ToolbarItem(placement: .navigation){
                    Text("Eventos de leitura")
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
    
    func requirePermission(){
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { status, error in
            if !status, let error = error{
                fatalError("Não é possível notificar (\(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    EventView()
}
