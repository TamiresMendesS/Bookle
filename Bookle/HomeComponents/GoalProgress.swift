////
////  GoalProgress.swift
////  Bookle
////
////  Created by Tamires Mendes da Silva on 22/07/25.
////
import Foundation
import SwiftUI

struct GoalProgress{
    @ObservedObject var viewModel = ContentViewModel()
    
    public static func flowerProgression(viewModel: ContentViewModel) -> String{
        viewModel.getBook()
        
        if viewModel.books.count == 5{
            return "fase2"
        } else if viewModel.books.count > 5 && viewModel.books.count < 10{
            return "fase3"
        } else if viewModel.books.count >= 10 && viewModel.books.count < 15{
            return "fase4"
        } else if viewModel.books.count >= 15 && viewModel.books.count < 20{
            return "fase5"
        } else if viewModel.books.count > 20{
            return "fase6"
        } else {
            return "fase1"
        }
    }
}
