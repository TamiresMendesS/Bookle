//
//  GoalsSection.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 14/07/25.
//

import SwiftUI

struct GoalsSection: View {
    var body: some View{
            VStack{
                ZStack{
                    Rectangle()
                        .frame(width: 424, height: 335)
                        .foregroundStyle(Color("GreenBG"))
                    Rectangle()
                        .frame(width: 424, height: 48)
                        .foregroundStyle(Color("BrownDetail"))
                        .padding(.top, 287)
                    HStack{
                        Text("Metas")
                            .foregroundStyle(Color("BlueDetail"))
                        Image(systemName: "chevron.right")
                            .foregroundStyle(Color("BlueDetail"))
                    }
                    .padding(.bottom, 120)
                    .padding(.trailing, 280)
                }
            }
    }
}

#Preview {
    GoalsSection()
}
