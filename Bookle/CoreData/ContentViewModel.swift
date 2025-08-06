//
//  ContentViewModel.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 17/07/25.
//
import PhotosUI
import Foundation
import CoreData

class ContentViewModel: ObservableObject{
    @Published var books: [Books] = []
    @Published var events: [Events] = []
    @Published var goals: [Goals] = []
    @Published var participants: [Participants] = []
    @Published var reviews: [Review] = []
//    @Published var favorites: [Books] = []
    
    //MARK: - BOOKS RELATED
    
    func getBook(){
        books = CoreDataController.shared.fetchAllBooks()
        //print(books.isFav)
    }
    
//    func getFav(){
//        favorites = CoreDataController.shared.fetchAllBooks()
//    }
    
    func createBook(bookTitle: String, bookAuthor: String, bookChapters: Int, bookCoverImg: UIImage, bookStars: Int){
        let result = CoreDataController.shared.createBook(bookTitle: bookTitle, bookAuthor: bookAuthor, bookChapters: bookChapters, bookCoverImg: bookCoverImg, bookStars: bookStars, isFav: false)
        
//        if isFav == true{
//            self.favorites.append(result)
//        }
//        print(isFav)
        self.books.append(result)
        
    }
    
    func deleteBook(_ book: Books){
        CoreDataController.shared.deleteBook(book)
    }
    
    func toggleFav(_ book: Books){
        book.isFav.toggle()
        CoreDataController.shared.saveContext()
        self.objectWillChange.send()
    }
    
    //MARK: - EVENTS RELATED
    
    func getEvents(){
        events = CoreDataController.shared.fetchAllEvents()
    }
    
    func createEvent(eventTitle: String, eventDesc: String, eventDate: Date){
        let result = CoreDataController.shared.createEvent(eventTitle: eventTitle, eventDesc: eventDesc, eventDate: eventDate, eventNotification: false)
        self.events.append(result)
    }
    
    func deleteEvent(_ event: Events){
        CoreDataController.shared.deleteEvent(event)
    }
    
    func toggleDone(_ event: Events){
        event.eventNotification.toggle()
        CoreDataController.shared.saveContext()
        self.objectWillChange.send()
    }
    
    //MARK: - GOALS RELATED
    
    func getGoals(){
        goals = CoreDataController.shared.fetchAllGoals()
    }
    
    func createGoal(goalNote: String, booksAmount: Int, goalDate: Date){
        let result = CoreDataController.shared.createGoal(goalNote: goalNote, booksAmount: booksAmount, goalDate: goalDate)
        self.goals.append(result)
    }
    
    func deleteGoal(_ goal: Goals){
        CoreDataController.shared.deleteGoal(goal)
    }
    
    //MARK: - PARTICIPANTS RELATED
    
    func getParticipants(){
        participants = CoreDataController.shared.fetchAllParticipants()
    }
    
    func createParticipant(name: String, sugestion: String){
        let result = CoreDataController.shared.createParticipant(name: name, sugestion: sugestion)
        self.participants.append(result)
    }
    
    func deleteParticipant(_ participant: Participants){
        CoreDataController.shared.deleteParticipant(participant)
    }
    
    //MARK: - REVIEWS RELATED
    
    func getReviews(){
        reviews = CoreDataController.shared.fetchAllReviews()
    }
    
    func createReview(reviewTitle: String, reviewWritten: String, bookId: UUID){
        let result = CoreDataController.shared.createReview(reviewTitle: reviewTitle, reviewWritten: reviewWritten, bookId: bookId)
        self.reviews.append(result)
    }
    
    func deleteReview(_ review: Review){
        CoreDataController.shared.deleteReview(review)
    }
}
