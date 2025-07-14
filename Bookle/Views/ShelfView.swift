//
//  ShelfView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct ShelfView: View {
    var body: some View{
        ZStack{
            Color("BackgroundColor")
                .ignoresSafeArea()
            Text("Shelf")
        }
    }
}

#Preview {
    ShelfView()
}
