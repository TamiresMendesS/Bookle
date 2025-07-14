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
                VStack{
                    HStack{
                        Image(systemName: "bell")
                        Text("Eventos marcados")
                    }
                    HStack{
                        Image(systemName: "person.3")
                        Text("Gerenciar grupo de leitura")
                    }
                }
            }
            .toolbar{
                ToolbarItem(placement: .navigation){
                    Text("Eventos")
                        .font(.title)
                        .bold()
                        .foregroundStyle(Color("TextColor"))
                }
                ToolbarItem{
                    Image(systemName: "plus")
                        .font(.title2)
                        .bold()
                        .foregroundStyle(Color("TextColor"))
                }
            }
        }
    }
}

#Preview {
    EventView()
}
