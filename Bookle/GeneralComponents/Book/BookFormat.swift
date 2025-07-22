//
//  BookFormat.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct BookFormat: View {
    @StateObject var viewModel = ContentViewModel()
    
    var body: some View{
        ZStack{
            RoundedRectangle(cornerRadius: 4)
                .frame(width: 88, height: 120)
                .foregroundStyle(.gray)
            RoundedRectangle(cornerRadius: 4) //aqui vem a foto da capa
                .frame(width: 88, height: 120)
                .foregroundStyle(.blue)
                .padding(.trailing, 24)
                .padding(.bottom, 16)
        }
    }
}

#Preview {
    BookFormat()
}
