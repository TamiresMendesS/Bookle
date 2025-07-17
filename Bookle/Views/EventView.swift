//
//  EventView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct EventView: View {
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                VStack(alignment: .leading){
                    HStack{
                        Image(systemName: "bell")
                        Text("Eventos marcados")
                    }
                    EventCard()
                    
                    HStack{
                        Image(systemName: "person.3")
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
                        Image(systemName: "shippingbox")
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
