//
//  EventView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

@available(iOS 26.0, *)
struct EventView: View {
    // @ObservedObject var event: Events
    @StateObject var viewModel = ContentViewModel()
    @State var recommendationsBook: [BookRecommendationModel] = []
    @State var isLoading = false
    let service = RecommendationService()
    
    var body: some View{
        NavigationStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                
                //MARK: - ÁREA DE ADD EVENTOS
                VStack(alignment: .leading){
                    Button("Testar recomendações") {
                        Task {
                            isLoading = true
                            do {
                                if #available(iOS 26.0, *) {
                                    let service = RecommendationService()
                                } else {
                                    // Fallback on earlier versions
                                }

                                recommendationsBook = try await service.recommendBooks(
                                    genres: ["Fantasy", "Romance", "Adventure"]
                                )

                                for book in recommendationsBook {
                                    print("Título: \(book.bookRecTitle)")
                                    print("Autor: \(book.bookRecAuthor)")
                                    print("Genero: \(book.bookRecGenre)")
                                    print("Ano: \(book.bookRecYear)")
                                    print("Pages: \(book.bookRecPages)")
                                    print("Motivo: \(book.recommendationReason)")
                                    print("----------------")
                                }

                            } catch {
                                print("Erro: \(error.localizedDescription)")
                            }
                            isLoading = false
                        }
                    }
                    
                    if isLoading {
                        ProgressView("Gerando recomendações...")
                            .padding()
                    }

                    ScrollView {
                        LazyVStack(alignment: .leading, spacing: 16) {

                            ForEach(Array(self.recommendationsBook.enumerated()), id: \.offset) { index, book in

   
                                VStack(alignment: .leading, spacing: 8) {

                                    Text("Título: \(book.bookRecTitle)")
                                    Text("Autor: \(book.bookRecAuthor.joined(separator: ", "))")
                                    Text("Gênero: \(book.bookRecGenre.joined(separator: ", "))")
                                    Text("Ano: \(book.bookRecYear)")
                                    Text("Páginas: \(book.bookRecPages)")
                                    Text(book.recommendationReason)
                                        .font(.body)
                                        .foregroundStyle(.secondary)
                                }
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(Color("TextColor").opacity(0.1))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                            }
                        }
                    }
                    
                
                    
                }
                .foregroundStyle(Color("TextColor"))
            }
            .toolbar{
                ToolbarItem(placement: .navigation){
                    Text("Recomendações")
                        .font(.title)
                        .bold()
                        .foregroundStyle(Color("TextColor"))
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
    if #available(iOS 26.0, *) {
        EventView()
    } else {
        // Fallback on earlier versions
    }
}
