//
//  BookView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 16/07/25.
//

import SwiftUI

struct BookView: View {
    var body: some View{
        ZStack{
            Color("BackgroundColor")
                .ignoresSafeArea()
            VStack{
                Rectangle()
                    .frame(width: 125, height: 192)
                Text("Título")
                    .font(.title2)
                    .bold()
                Text("Escritor")
                HStack{
                    Image(systemName: "star.fill")
                    Image(systemName: "star.fill")
                    Image(systemName: "star.fill")
                    Image(systemName: "star.fill")
                    Image(systemName: "star.fill")
                }
                Text("Capítulos")
                    .font(.title2)
                    .bold()
                    .padding(.top, 8)
                    .padding(.trailing, 32)
            }
        }
        .foregroundStyle(Color("TextColor"))
    }
}

#Preview {
    BookView()
}
