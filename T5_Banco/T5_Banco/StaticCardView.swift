//
//  StaticCardView.swift
//  T5_Banco
//
//  Created by Fabiola Juárez Flores on 26/10/25.
//

import SwiftUI

struct StaticCardView: View {
    //variables de la tarjeta
    @State var banco: String = ""
    @State var icon: String = ""
    @State var nombre: String = ""
    @State var num: String = ""
    @State var color: Color = .blue
    
    //body
    var body: some View {
        RoundedRectangle(cornerRadius: 15)
                    .frame(width: 350, height: 200)
                    .foregroundStyle(color)
                    .overlay{ //Sobre la figura
                        
                        VStack (alignment: .leading){
                            
                            //Título de banco y logo
                            HStack(){
                                Text(banco)
                                    .multilineTextAlignment(.leading)
                                    .foregroundStyle(Color.white)
                                    .font(.system(size: 20, weight: .semibold))
                                    .frame(height: 30)
                                Image(icon)
                                    .resizable()
                                    .padding(.trailing)
                                    .frame(width: 50, height: 30)
                                Spacer()
                                Image("less02")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 50, height: 30)
                            }.padding([.bottom, .top], 10)
                            
                            //Número de tarjeta
                            HStack{
                                Text(num)
                                    .multilineTextAlignment(.leading)
                                    .foregroundStyle(Color.white)
                                    .font(.system(size: 23))
                                Spacer()

                            }.padding(.bottom, 15)
                            
                            //Nombre del titular
                            HStack{
                                Text(nombre)
                                    .multilineTextAlignment(.leading)
                                    .foregroundStyle(Color.white)
                                    .font(.system(size: 18))
                                    .lineLimit(1)
                                Spacer()
                            }.padding(.bottom, 20)
                            
                            //Botón de candado Bloquear y logo
                            HStack{
                                Image(systemName: "lock.open")
                                    .foregroundStyle(Color.white)
                                    .font(.system(size: 18, weight: .semibold))
                                    .padding([.leading, .trailing], 10)
                                
                                Spacer()
                                
                                Circle()
                                    .fill(Color.orange)
                                    .stroke(.white, lineWidth: 2)
                                    .frame(width: 30, height: 30)
                                    .overlay{
                                        Circle()
                                            .fill(Color.blue)
                                            .stroke(.white, lineWidth: 2)
                                            .frame(width: 30, height: 30)
                                            .offset(x: -20, y: 0)
                                    }
                            }
                            Spacer()
                        }.padding()
                        
                    }.modifier(CardViewModifier())
    }
}

#Preview {
    StaticCardView(banco: "Banamex", icon: "bnmx", nombre: "FABIOLA JUÁREZ FLORES", num: "1234 5678 9111 2233", color: .red)
}
