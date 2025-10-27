//
//  ActionsView.swift
//  T5_Banco
//
//  Created by Fabiola Juárez Flores on 27/10/25.
//

import SwiftUI

struct ActionsView: View {
    //variables
    @State var nameAction: String = ""
    @State var priceAction: Double = 0
    @State var descriptionAction: String = ""
    @State var dateAction: String = ""
    @State var imageAction: String = ""
    @State var colorAction: Color = .blue
    
    var body: some View {
        HStack(spacing: 10){
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(colorAction)
                
                Image(systemName: imageAction)
                    .foregroundColor(.white)
                    .font(.title2)
            }
            .frame(width: 50, height: 50)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(nameAction)
                        .fontWeight(.semibold)
                        .lineLimit(1)
                    Spacer()
                    Text("JPY  \(priceAction.formatted())")
                        .fontWeight(.semibold)
                        .lineLimit(1)
                }
                
                Text(descriptionAction)
                    .font(.subheadline)
                    .foregroundColor(.init(white: 0.6))
                
                Text(dateAction)
                    .font(.footnote)
                    .foregroundColor(.gray)
            }
            
            //flecha
            Image(systemName: "chevron.right")
                .font(.footnote)
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(red: 0.1, green: 0.1, blue: 0.11))
        .cornerRadius(20)
        .foregroundColor(.white)
        .padding(.horizontal)
        Divider()
            .background(Color.gray)
            .padding(.horizontal)
    }
}

#Preview {
    ActionsView(nameAction: "MINATO, TOKYO", priceAction: 300.2, descriptionAction: "Crédito", dateAction: "27/10/25", imageAction: "creditcard", colorAction: .pink)
}
