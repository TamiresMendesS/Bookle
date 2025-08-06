//
//  CoreDataController.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 17/07/25.
//
import PhotosUI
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
    
    //MARK: - BOOKS RELATED
    
    func createBook(bookTitle: String, bookAuthor: String, bookChapters: Int, bookCoverImg: UIImage, bookStars: Int, isFav: Bool) -> Books{
        let book = Books(context: viewContext)
        
        book.id = UUID()
        book.bookTitle = bookTitle
        book.bookAuthor = bookAuthor
        book.bookChapters = Int16(bookChapters)
        book.bookCoverImg = bookCoverImg.jpegData(compressionQuality: 1.0)
        book.bookStars = Int16(bookStars)
        book.isFav = isFav

        print(book)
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
    
//    func fetchAllFavs() -> [Books] {
//        let fetchRequest: NSFetchRequest<Books> = Books.fetchRequest()
//        
//        do{
//            let result = try viewContext.fetch(fetchRequest)
//            saveContext()
//            return result
//        } catch {
//            print("Error fetching Books: \(error.localizedDescription)")
//            return[]
//        }
//    }
    
    func deleteBook(_ book: Books){
        viewContext.delete(book)
        saveContext()
    }
    
    //MARK: - EVENTS RELATED
    
    func createEvent(eventTitle: String, eventDesc: String, eventDate: Date, eventNotification: Bool) -> Events{
        let event = Events(context: viewContext)
        
        event.id = UUID()
        event.eventTitle = eventTitle
        event.eventDesc = eventDesc
        event.eventDate = eventDate
        event.eventNotification = eventNotification

        saveContext()
        return event
    }
    
    func fetchAllEvents() -> [Events] {
        let fetchRequest: NSFetchRequest<Events> = Events.fetchRequest()
        
        do{
            let result = try viewContext.fetch(fetchRequest)
            saveContext()
            return result
        } catch {
            print("Error fetching Events: \(error.localizedDescription)")
            return[]
        }
    }
    
    func deleteEvent(_ event: Events){
        viewContext.delete(event)
        saveContext()
    }
    
    //MARK: - GOALS RELATED
    
    func createGoal(goalNote: String, booksAmount: Int, goalDate: Date) -> Goals {
        let goal = Goals(context: viewContext)
        
        goal.goalNote = goalNote
        goal.booksAmount = Int16(booksAmount)
        goal.goalDate = goalDate
        
        saveContext()
        return goal
    }
    
    func fetchAllGoals() -> [Goals] {
        let fetchRequest: NSFetchRequest<Goals> = Goals.fetchRequest()
        
        do{
            let result = try viewContext.fetch(fetchRequest)
            saveContext()
            return result
        } catch {
            print("Error fetching Goals: \(error.localizedDescription)")
            return[]
        }
    }
    
    func deleteGoal(_ goal: Goals){
        viewContext.delete(goal)
        saveContext()
    }
    
    //MARK: - PARTICIPANTS RELATED
    
    func createParticipant(name: String, sugestion: String) -> Participants {
        let participant = Participants(context: viewContext)
        
        participant.name = name
        participant.sugestion = sugestion
        
        saveContext()
        return participant
    }
    
    func fetchAllParticipants() -> [Participants] {
        let fetchRequest: NSFetchRequest<Participants> = Participants.fetchRequest()
        
        do{
            let result = try viewContext.fetch(fetchRequest)
            saveContext()
            return result
        } catch {
            print("Error fetching Participants: \(error.localizedDescription)")
            return[]
        }
    }
    
    func deleteParticipant(_ participant: Participants){
        viewContext.delete(participant)
        saveContext()
    }
    
    //MARK: - REVIEWS RELATED
    
    func createReview(reviewTitle: String, reviewWritten: String, bookId: UUID) -> Review {
        let review = Review(context: viewContext)
        
        review.reviewId = UUID()
        review.reviewTitle = reviewTitle
        review.reviewWritten = reviewWritten
        review.bookId = bookId
        
        saveContext()
        return review
    }
    
    func fetchAllReviews() -> [Review] {
        let fetchRequest: NSFetchRequest<Review> = Review.fetchRequest()
        
        do{
            let result = try viewContext.fetch(fetchRequest)
            saveContext()
            return result
        } catch {
            print("Error fetching Reviews: \(error.localizedDescription)")
            return[]
        }
    }
    
    func deleteReview(_ review: Review){
        viewContext.delete(review)
        saveContext()
    }
}
