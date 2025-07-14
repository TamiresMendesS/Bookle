//
//  BookCover.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct BookCover: View {
    var body: some View{
        RoundedRectangle(cornerRadius: 4)
            .frame(width: 88, height: 120)
            .foregroundStyle(.blue)
    }
}

#Preview {
    BookCover()
}
