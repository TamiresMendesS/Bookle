//
//  BookFormat.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//
import SwiftUI

struct BookFormat: View {
    var body: some View{
        RoundedRectangle(cornerRadius: 4)
            .frame(width: 88, height: 120)
            .foregroundStyle(.gray)
    }
}

#Preview {
    BookFormat()
}
