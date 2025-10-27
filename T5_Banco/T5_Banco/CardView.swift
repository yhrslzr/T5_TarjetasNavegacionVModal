//
//  CardView.swift
//  T5_Banco
//
//  Created by Fabiola Juárez Flores on 26/10/25.
//

import SwiftUI

struct CardView: View {
    //variables de la tarjeta
    @State var banco: String = ""
    @State var icon: String = ""
    @State var nombre: String = ""
    @State var num: String = ""
    @State var color: Color = .blue
    var index: Int
    @State var showAlert : Bool = false
    
    //variables recibidas de NavManager
    @Binding var bloqueadas: Bool
    @Binding var selectedFav: Int
    
    //body
    var body: some View {
        RoundedRectangle(cornerRadius: 15)
                    .frame(width: 350, height: 200)
                    .foregroundStyle(bloqueadas ? Color.gray.opacity(0.4) : color)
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
                                //Ícono de favorito
                                Image(systemName: selectedFav == index ? "star.fill" : "star")
                                    .foregroundStyle(Color.white)
                                    .onTapGesture{
                                        withAnimation(){
                                            if selectedFav == index{
                                                //Si ya estaba seleccionado, deseleccionar
                                                selectedFav = -1
                                            }else{
                                                //Seleccionar esta estrellita
                                                selectedFav = index
                                                showAlert.toggle() //al pulsar la estrellita cambia su valor opuesto, false a true
                                            }
                                        }
                                    }.alert(isPresented: $showAlert) {
                                        Alert(title: Text("Método de pago favorito"), message: Text("Tarjeta \(banco) ha sido establecida como método preferido de pago exitosamente"), dismissButton: .default(Text("OK")))
                                    }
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
                                Image(systemName: bloqueadas ? "lock" : "lock.open")
                                    .foregroundStyle(Color.white)
                                    .font(.system(size: 18, weight: .semibold))
                                    .padding([.leading, .trailing], 10)
                                
                                Text(bloqueadas ? "Locked" : "Unlocked")
                                    .foregroundStyle(.white)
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
                        }.padding()
                        
                    }.modifier(CardViewModifier())
    }
}

#Preview {
    CardView(banco: "Banamex", icon: "bnmx", nombre: "Fabiola Juárez Flores", num: "1234 5678 9012 3456", color: .red, index: 0, bloqueadas: .constant(false), selectedFav: .constant(-1))
}
