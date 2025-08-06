//
//  HomeView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct HomeView: View {
    @StateObject var viewModel = ContentViewModel()
    @Binding var fases: String

    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                GoalCard(fases: $fases)
                    .padding(.bottom, 575)
                VStack(alignment: .leading){
                    
                    //MARK: - LIVROS RECENTEMENTE ADICIONADOS
                    Text("Recentemente Adicionados")
                        .font(.title2)
                        .bold()
                    if viewModel.books.count == 0{
                        Text("Nenhum livro foi adicionado.")
                            .padding(.top,40)
                            .padding(.bottom, 40)
                    } else {
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack{
                                ForEach(viewModel.books.suffix(5).reversed(), id: \.id){ book in
                                    NavigationLink(destination: BookView(book: book)){
                                        ZStack{
                                            RoundedRectangle(cornerRadius: 4)
                                                .frame(width: 88, height: 120)
                                                .foregroundStyle(.gray)
                                            let imgCover = UIImage(data: book.bookCoverImg!)
                                            Image(uiImage: imgCover!)
                                                .resizable()
                                                .frame(width: 88, height: 120)
                                                .padding(.trailing, 24)
                                                .padding(.bottom, 16)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                    //MARK: - LIVROS FAVORITOS
                    Text("Favoritos")
                        .font(.title2)
                        .bold()
                    if viewModel.books.count == 0{
                        Text("Nenhum livro foi adicionado.")
                            .padding(.top,40)
                            .padding(.bottom, 40)
                    } else {
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack{
//                                viewModel.reviews.filter({ $0.bookId == book.id})
                                ForEach(viewModel.books.reversed(), id: \.id){ book in
                                    NavigationLink(destination: BookView(book: book)){
                                        ZStack{
                                            RoundedRectangle(cornerRadius: 4)
                                                .frame(width: 88, height: 120)
                                                .foregroundStyle(.gray)
                                            let imgCover = UIImage(data: book.bookCoverImg!)
                                            Image(uiImage: imgCover!)
                                                .resizable()
                                                .frame(width: 88, height: 120)
                                                .padding(.trailing, 24)
                                                .padding(.bottom, 16)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                .padding(.top, 220)
                .padding(.leading, 20)
            }
            .foregroundStyle(Color("TextColor"))
            .padding(.leading, 20)
            .padding(.top, 100)
            .onAppear(perform: viewModel.getBook)
            //.onAppear(perform: viewModel.getFav)
//            .toolbar{
//                ToolbarItem(placement: .confirmationAction){
//                    NavigationLink(destination: GoalsView()){
//                        HStack{
//                            Text("Metas")
//                                .foregroundStyle(Color("BlueDetail"))
//                                .bold()
//                            Image(systemName: "chevron.right")
//                                .foregroundStyle(Color("BlueDetail"))
//                        }
//                    }
//                }
//            }
        }
    }
}


#Preview {
    @Previewable @State var fases = ""
    HomeView(fases: $fases)
}
