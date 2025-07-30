//
//  DataView.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct DataView: View {
    var body: some View{
        ZStack{
            ZStack{
                Color("BackgroundColor")
                    .ignoresSafeArea()
                VStack{
                    Text("Você já leu...")
                        .padding(.trailing, 200)
                    Text("5")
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
    }
}

#Preview {
    DataView()
}
