//
//  CustomTextField.swift
//  Bookle
//
//  Created by Tamires Mendes da Silva on 16/07/25.
//

import SwiftUI

struct CustomTextField: View {
    @State var texto: String = ""
    
    var body: some View{
        TextField("", text: $texto)
            .textFieldStyle(OtherField())
            .previewLayout(.sizeThatFits)
            .foregroundStyle(Color("TextColor"))
    }
    struct CustomizedField: TextFieldStyle{
        func _body(configuration: TextField <Self._Label>) -> some View{
            configuration
                .padding()
                        .overlay(alignment: .leading){
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .stroke(Color("TextColorAlt"), lineWidth: 2)
                                .frame(width: 360, height: 60)
                        }
                    }
            }
    
    struct OtherField: TextFieldStyle{
        func _body(configuration: TextField <Self._Label>) -> some View{
            configuration
                .padding()
                        .overlay(alignment: .leading){
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .stroke(Color("TextColorAlt"), lineWidth: 2)
                                .frame(width: 360, height: 250)
                        }
                    }
            }
    
}

#Preview {
    CustomTextField()
}
