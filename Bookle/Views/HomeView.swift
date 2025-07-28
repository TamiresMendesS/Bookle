//
//  HomeView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct HomeView: View {
    @StateObject var viewModel = ContentViewModel()
    
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                GoalCard()
                    .padding(.bottom, 568)
                VStack(alignment: .leading){
                    Text("Em Andamento")
                        .font(.title2)
                        .bold()
                    ScrollView(.horizontal, showsIndicators: false){
                        HStack{
                            ForEach(viewModel.books, id: \.id) { book in
                                BookFormat()
                            }
                        }
                    }
                    Text("Recentemente Adicionados")
                        .font(.title2)
                        .bold()
                    ScrollView(.horizontal, showsIndicators: false){
                        HStack{
                            ForEach(viewModel.books, id: \.id) { book in
                                BookFormat()
                            }
                        }
                    }
                }
                .foregroundStyle(Color("TextColor"))
                .padding(.leading, 20)
                .padding(.top, 300)
                .onAppear{
                    viewModel.getBook()
                }
            }
            .toolbar{
                ToolbarItem(placement: .confirmationAction){
                    NavigationLink(destination: GoalsView()){
                        HStack{
                            Text("Metas")
                                .foregroundStyle(Color("BlueDetail"))
                                .bold()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(Color("BlueDetail"))
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
