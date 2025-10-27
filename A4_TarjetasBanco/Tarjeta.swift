//
//  Tarjeta.swift
//  A4_TarjetasBanco
//
//  Created by Fabiola Juárez Flores on 23/10/25.
//

import Foundation
import SwiftUI

struct Tarjeta: Identifiable, Hashable{
    var id: Int
    let banco: String
    let tipo: TipoTarjeta
    let color: Color
    let logo: String
}

enum TipoTarjeta{
    case credito
    case puntos
    case transporte
}
