//
//  DetailsView.swift
//  T5_Banco
//
//  Created by Fabiola Juárez Flores on 27/10/25.
//

import SwiftUI

struct DetailsView: View {
    //variables
    let card: Card //nuestro Model
    @State var showModal: Bool = false
    @State var montoAgregar: String = ""
    @State var saldoActual: Double = 1000.0
    @Environment(\.dismiss) var dismiss
    
    // Función para agregar saldo
    func agregarSaldo() {
        if let monto = Double(montoAgregar) {
            saldoActual += monto
            montoAgregar = ""
            showModal = false
        }
    }
    
    //body
    var body: some View {
        
        ScrollView(.vertical){
            VStack(spacing: 20){
                // Tarjeta estática
                StaticCardView(
                    banco: card.banco,
                    icon: card.icon,
                    nombre: card.nombre,
                    num: card.num,
                    color: card.color
                ).padding(.top, 20)
                
                //Saldo
                HStack(){
                    VStack(alignment: .leading, spacing: 0){
                        Text("Saldo")
                            .font(.headline)
                            .foregroundStyle(Color.white)
                            .padding([.top, .leading])
                            .padding(.bottom, 5)
                        Text("JPY \(String(format: "%.2f", saldoActual))")
                            .font(.title)
                            .foregroundStyle(Color.white)
                            .padding(.leading)
                        Spacer()
                    }
                    Spacer()
                    Button(action: {
                        showModal.toggle()
                    }){
                        Text("Añadir saldo")
                            .font(.headline)
                            .foregroundStyle(Color.black)
                    }.padding(5)
                        .background(Color.white)
                        .cornerRadius(10)
                        .padding()
                }
                .frame(maxWidth: .infinity)
                .frame(height: 100)
                .background(Color.black.opacity(0.3))
                .cornerRadius(10)
                .padding()
                
                //Transacciones recientes
                VStack(spacing: 20){
                    Text("Transacciones recientes")
                        .font(.headline)
                        .padding(.top, 20)
                    Divider()
                    ActionsView(
                        nameAction: "Tampico Aeropuerto",
                        priceAction: 100.00,
                        descriptionAction: "Viaje de negocios",
                        dateAction: "7 de abril del 2025",
                        imageAction: "airplane.arrival",
                        colorAction: .blue
                    )
                    ActionsView(
                        nameAction: "Tampico Aeropuerto",
                        priceAction: 100.00,
                        descriptionAction: "Viaje de negocios",
                        dateAction: "7 de abril del 2025",
                        imageAction: "airplane.arrival",
                        colorAction: .blue
                    )
                    ActionsView(
                        nameAction: "Tampico Aeropuerto",
                        priceAction: 100.00,
                        descriptionAction: "Viaje de negocios",
                        dateAction: "7 de abril del 2025",
                        imageAction: "airplane.arrival",
                        colorAction: .blue
                    )
                    ActionsView(
                        nameAction: "Tampico Aeropuerto",
                        priceAction: 100.00,
                        descriptionAction: "Viaje de negocios",
                        dateAction: "7 de abril del 2025",
                        imageAction: "airplane.arrival",
                        colorAction: .blue
                    )
                }
                
            }
        }.navigationTitle("Detalles de Tarjeta") //título de la página de Navegación
            .navigationBarTitleDisplayMode(.inline)
        //ventana modal:
            .sheet(isPresented: $showModal) {
                // Vista Modal para agregar saldo
                NavigationStack {
                    VStack(spacing: 20) {
                        
                        // Icono y título
                        Image(systemName: "creditcard.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .foregroundStyle(card.color)
                            .padding(.top, 30)
                        
                        Text("Agregar Saldo")
                            .font(.title)
                            .bold()
                        
                        Text("Tarjeta \(card.banco)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        // Campo de texto para el monto
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Monto a agregar (JPY)")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            
                            TextField("0.00", text: $montoAgregar)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
                                .font(.title2)
                                .multilineTextAlignment(.center)
                                .padding()
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(10)
                        }
                        .padding(.horizontal, 30)
                        
                        // Saldo actual
                        VStack(spacing: 5) {
                            Text("Saldo actual")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            Text("JPY \(String(format: "%.2f", saldoActual))")
                                .font(.title3)
                                .bold()
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                        .padding(.horizontal, 30)
                                                
                        // Botón para confirmar
                        Button(action: {
                            agregarSaldo()
                        }) {
                            Text("Confirmar")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(card.color)
                                .cornerRadius(10)
                        }
                        .padding(.horizontal, 30)
                        .disabled(montoAgregar.isEmpty || Double(montoAgregar) == nil)
                        
                    }
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Cancelar") {
                                showModal = false
                                montoAgregar = ""
                            }
                        }
                    }
                }
                .presentationDetents([.medium, .large])
            }
        
    }//termina body
}

#Preview {
    NavigationStack {
        DetailsView(card: Card(banco: "Banamex", icon: "bnmx", nombre: "FABIOLA JUÁREZ FLORES", num: "1232 7678 1012", color: .red))
    }
}
