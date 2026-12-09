//
//  RecommendationService.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 09/12/26.
//

import Foundation
import FoundationModels

@available(iOS 26.0, *)
class RecommendationService {
    let generalModel = SystemLanguageModel.default
    
    func recommendBooks(genres: [String]) async throws -> [BookRecommendationModel] {
        switch generalModel.availability {
        case .available:
            print("Disponibilidade: \(generalModel.availability)")
            // model utilizavel
            let session = LanguageModelSession(
                instructions: {
            """
            Você é um assistente especialista em Literatura.
            Recomende livros de acordo com os gêneros favoritos do usuário. 
            Escreva em português do Brasil.
            """
                })
            let prompt = """
                Recomende apenas 5 livros com base nos seguintes gêneros:
                \(genres.joined(separator: ", "))
                Para cada livro informe:
                - Título do livro
                - Nome do autor ou autores
                - Gênero do livro
                - Ano de lançamento do livro
                - Número de páginas do livro
                - Um motivo do porquê ele combina com os gêneros escolhidos.
                """
            let response = try await session.respond(to: prompt, generating: RecommendationResult.self)
            return response.content.books
        case .unavailable(let reason):
            throw NSError(
                domain: "RecommendationService",
                code: 1,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "Apple Intelligence não está disponível."
                ]
            )
        }
    }
}
