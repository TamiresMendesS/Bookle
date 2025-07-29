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
    
    func flowerProgression() -> String{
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
        
//        switch viewModel.books.count{
//        case  5:
//            return "fase1"
//        case viewModel.books.count > 5 && viewModel.books.count < 10:
//            return "fase2"
//        case viewModel.books.count > 10:
//            return "fase3"
//        case viewModel.books.count > 15:
//            return "fase4"
//        default:
//            return "fase0"
//        }
    }
}





//import Foundation
//import SwiftUI
//
////class GoalProgress{
////    switch {
////    case 1:
////    }
////}
//
////TODO: - comparar a quantidade de livros adicionadas com os livros da meta e mudar a plantinha de acordo com a comparação
//
//struct GoalProgress: View {
////    var flowerImg: [String] = [
////        "fase1",
////        "fase2",
////        "fase3",
////        "fase4",
////        "fase5",
////        "fase6"
////    ]
//    
//    var body: some View{
//        
//    }
//    
//    func progress(_ pro: String?){
//        
//    
//        
//        //return 2.2
//    }
//}
//
//#Preview {
//    GoalProgress()
//}
