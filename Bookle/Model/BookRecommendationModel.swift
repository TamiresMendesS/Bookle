//
//  BookRecommendationModel.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 09/12/26.
//

import Foundation
import FoundationModels

@available(iOS 26.0, *)
@Generable
struct BookRecommendationModel {
    var bookRecTitle: String
    var recommendationReason: String
    var bookRecAuthor: [String]
    var bookRecGenre: [String]
    var bookRecYear: Int
    var bookRecPages: Int
}

@available(iOS 26.0, *)
@Generable
struct RecommendationResult {
    var books: [BookRecommendationModel]
}
