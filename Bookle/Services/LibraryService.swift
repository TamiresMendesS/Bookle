//
//  LibraryApi.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 09/12/26.
//
// API!
import Foundation

class LibraryService {
    
    func fetch(searchWord: String) async throws -> [BookModel] {
        
        guard var components = URLComponents(string: "https://openlibrary.org/search.json") else { return [] }
        components.queryItems = [
            URLQueryItem(name: "q", value: searchWord),
            URLQueryItem(
                name: "fields",
                value: "title,author_name,subject,first_publish_year,number_of_pages_median"
            )
        ]
        
        guard let endpoint = components.url else { return [] }
        let request = URLRequest(url: endpoint)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            print("Erro na resposta do servidor")
            return []
        }
        
        do {
            let json = try JSONSerialization.jsonObject(with: data)
            
            if let result = json as? [String: Any] {
                if let books = result["docs"] as? [[String: Any]] {
                    
                    var bookList: [BookModel] = []
                    
                    for book in books {
                        let title = book["title"] as? String ?? "Sem Título"
                        let author = book["author_name"] as? [String] ?? []
                        let genre = book["subject"] as? [String] ?? []
                        let year = book["first_publish_year"] as? Int ?? 0
                        let pages = book["number_of_pages_median"] as? Int ?? 0
                        
                        let newBook = BookModel(bookTitle: title, authorName: author, textGenre: genre, launchingYear: year, numberPages: pages)

                        bookList.append(newBook)
                    }
                    return bookList
                }
            }
        } catch {
            print("Error, \(error.localizedDescription)")
        }
        return []
    }
    
}
