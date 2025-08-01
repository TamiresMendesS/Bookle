//
//  DataView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct DataView: View {
    //@ObservedObject var viewModel = ContentViewModel()
    
    var body: some View{
        //let convertString = String(viewModel.books.count)
        
        ZStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                VStack{
                    Text("Você já leu...")
                        .padding(.trailing, 200)
                    Text("0")
                        .font(.system(size: 128))
                    Text("livros!")
                        .padding(.leading, 200)
                }
                .foregroundStyle(Color("TextColor"))
                .font(.title)
                .bold()
                .padding(.bottom, 424)
            }
                ProgressContent()
                    .padding(.top, 300)
        }
//        .onAppear{
//            viewModel.getBook()
//        }
    }
}

#Preview {
    DataView()
}
