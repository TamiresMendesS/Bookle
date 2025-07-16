//
//  BookFormat.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct BookFormat: View {
    var body: some View{
        ZStack{
            RoundedRectangle(cornerRadius: 4)
                .frame(width: 88, height: 120)
                .foregroundStyle(.blue)
            RoundedRectangle(cornerRadius: 4) //aqui vem a foto da capa
                .frame(width: 88, height: 120)
                .foregroundStyle(.gray)
                .padding(.trailing, 24)
                .padding(.bottom, 16)
        }    
    }
}

#Preview {
    BookFormat()
}
