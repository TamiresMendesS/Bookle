//
//  ContentViewModel.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 17/07/25.
//

import Foundation
import CoreData

class ContentViewModel: ObservableObject{
    @Published var books: [Books] = []
    
    func getBook(){
        books = CoreDataController.shared.fetchAllBooks()
    }
    
    func createBook(bookTitle: String, bookAuthor: String, bookChapters: Int){
        let result = CoreDataController.shared.createBook(bookTitle: bookTitle, bookAuthor: bookAuthor, bookChapters: bookChapters)
        self.books.append(result)
        print(result)
    }
    
    func deleteBook(_ book: Books){
        CoreDataController.shared.deleteBook(book)
    }
}
