//
//  BookModel.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 09/12/26.
//

import Foundation

struct BookModel: Decodable, Encodable {
    var bookTitle: String
    var authorName: [String]
    var textGenre: [String]
    var launchingYear: Int
    var numberPages: Int
}
