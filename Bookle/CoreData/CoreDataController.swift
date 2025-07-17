//
//  CoreDataController.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 17/07/25.
//

import Foundation
import CoreData

class CoreDataController: ObservableObject{
    static let shared = CoreDataController()
    
    let persistentContainer: NSPersistentContainer
    var viewContext: NSManagedObjectContext{
        persistentContainer.viewContext
    }
    
    private init(){
        persistentContainer = NSPersistentContainer(name: "BooksData")
        
        persistentContainer.loadPersistentStores{ _, error in
            if let error = error{
                fatalError("Could not load CoreData stack: \(error.localizedDescription)")
            }
        }
    }
    
    func saveContext(){
        if viewContext.hasChanges{
            do{
                try viewContext.save()
            } catch {
                print("Error saving context: \(error.localizedDescription)")
            }
        }
    }
    
    func createBook(bookTitle: String, bookAuthor: String, bookChapters: Int) -> Books{
        let book = Books(context: viewContext)
        
        book.id = UUID()
        book.bookTitle = bookTitle
        book.bookAuthor = bookAuthor
        book.bookChapters = Int16(bookChapters)
        
        saveContext()
        return book
    }
    
    func fetchAllBooks() -> [Books] {
        let fetchRequest: NSFetchRequest<Books> = Books.fetchRequest()
        
        do{
            let result = try viewContext.fetch(fetchRequest)
            saveContext()
            return result
        } catch {
            print("Error fetching Books: \(error.localizedDescription)")
            return[]
        }
    }
    
    func deleteBook(_ book: Books){
        viewContext.delete(book)
        saveContext()
    }
    
}
