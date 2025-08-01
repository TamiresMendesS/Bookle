//
//  ReviewCard.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 30/07/25.
//
import SwiftUI

struct ReviewCard: View {
    @State var reviewTitle: String = ""
    
    var body: some View{
        HStack{
            ZStack{
                RoundedRectangle(cornerRadius: 4)
                    .frame(width: 350, height: 62)
                    .foregroundStyle(Color("TextColorAlt"))
                
                Text(reviewTitle)
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .frame(width: 300)
                    .padding(.trailing, 120)
                    .fontWeight(.heavy)
                    .padding(.leading, 120)
            }
            .foregroundStyle(Color("InvertedTextColor"))
        }
    }
}

#Preview {
    ReviewCard(reviewTitle: "")
}
