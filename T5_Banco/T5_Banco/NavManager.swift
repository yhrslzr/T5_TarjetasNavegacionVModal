//
//  NavManager.swift
//  T5_Banco
//
//  Created by Fabiola Juárez Flores on 26/10/25.
//

import SwiftUI

//Model
struct Card: Identifiable {
    let id = UUID()
    let banco: String
    let icon: String
    let nombre: String
    let num: String
    let color: Color
}

struct NavManager: View {
    
    //variables
    @State var clickteOnRing: Bool = false
    @State var cardSelected: Int = -1
    @State var starSelected: Int = -1 // <-- Estado para estrella seleccionada globalmente
    
    //ViewModel
    @State private var misTarjetas: [Card] = [
        Card(banco: "NU", icon: "nu", nombre: "FABIOLA JUÁREZ FLORES", num: "1232 7678 1012", color: .purple),
        Card(banco: "Banamex", icon: "bnmx", nombre: "FABIOLA JUÁREZ FLORES", num: "1232 7678 1012", color: .red),
        Card(banco: "Mercado Pago", icon: "mp", nombre: "FABIOLA JUÁREZ FLORES", num: "1232 7678 1012", color: .blue),
        Card(banco: "NU", icon: "nu", nombre: "FABIOLA JUÁREZ FLORES", num: "1232 7678 1012", color: .purple)
    ]
    
    var body: some View {
        
        NavigationStack{
            ScrollView(.vertical, showsIndicators: false){
                
                //título de la página
                Text("Mis Tarjetas")
                    .font(Font.title.bold())
                    .padding(.top)
                
                Spacer()
                
                //GroupBox con switch de Toggle
                GroupBox(label:
                            Label("Tarjetas de crédito", systemImage: clickteOnRing ? "lock.badge.clock.fill" : "lock.open")
                ) {
                    //Text(clickteOnRing ? "Tarjetas Activas" : "Tarjetas Desactivadas")
                    Text(clickteOnRing ? "Todas tus tarjetas están temporalmente desactivadas por seguridad." : "")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .padding(.top, 4)
                    Toggle(isOn: $clickteOnRing) {
                        Text(clickteOnRing ? "Congeladas" : "Activas")
                    }
                }//termina GroupBox
                .padding(.horizontal)
                
                Spacer()
                
                // Lista de tarjetas con navegación
                ForEach(Array(misTarjetas.enumerated()), id: \.element.id) { index, tarjeta in
                    NavigationLink(destination: DetailsView(card: tarjeta)) {
                        CardView(
                            banco: tarjeta.banco,
                            icon: tarjeta.icon,
                            nombre: tarjeta.nombre,
                            num: tarjeta.num,
                            color: tarjeta.color,
                            index: index,
                            bloqueadas: $clickteOnRing,
                            selectedFav: $starSelected
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                    .padding(.vertical, 8)
                }
                
            }//termina ScrollView
        }//termina NavigationStack
        
    }
}

#Preview {
    NavManager()
}
