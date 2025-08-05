//
//  ReviewView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 30/07/25.
//
import SwiftUI

struct ReviewView: View {
    @ObservedObject var review: Review
    @ObservedObject var viewModel = ContentViewModel()
    
    var body: some View{
        ZStack{
            Color("BackgroundColor")
                .ignoresSafeArea()
            VStack{
                Text(review.reviewTitle ?? "")
                    .fontWeight(.heavy)
                    .font(.system(size: 28))
                Divider()
                    .frame(width: 320)
                    .overlay(Color("TextColor"))
                ScrollView{
                    Text(review.reviewWritten ?? "")
                        .multilineTextAlignment(.center)
                }
                .scrollIndicators(.hidden)
            }
            .foregroundStyle(Color("TextColor"))
            .padding(.bottom, 20)
            .padding()
        }
    }
}

#Preview {
    @Previewable @State var review = Review()
    ReviewView(review: review)
}
