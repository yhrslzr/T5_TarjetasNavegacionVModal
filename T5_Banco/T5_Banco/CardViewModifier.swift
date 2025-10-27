//
//  CardViewModifier.swift
//  T5_Banco
//
//  Created by Fabiola Juárez Flores on 26/10/25.
//

import SwiftUI

// 🧱 VIEWMODIFIER (decorador visual)
// Este se aplica a las tarjetas para darles una sombra consistente.

struct CardViewModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .shadow(color: .gray, radius: 4, x: 0, y: 2)
    }
}
