//  Untitled.swift
//  Scrumdinger
//
//  Created by Dhalcir Anaya Vences on 4/09/25.
//S – Single Responsibility (Responsabilidad Única) , solo uan accion a la ves solo una responsabilidad
//TrailingIconLabelStyle solo define cómo se ve un Label. Separación clara de modelo/estilo/vistas.


import SwiftUI

struct TrailingIconLabelStyle: LabelStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack{
            configuration.title
            configuration.icon
        }
    }
}
// Aquí está el O - Open/Closed en acción:Cerrado a modificación: no tocaste Label,Abierto a extensión: definiste un nuevo estilo (TrailingIconLabelStyle) y lo aplicaste cuando lo necesitas.
extension LabelStyle where Self == TrailingIconLabelStyle   {
    static var trailingIcon: Self {Self()  }
}
//Aqui L -LIBSKON Si un programa espera un tipo base, debería poder usar cualquier subtipo sin que el programa se rompa. Con LabelStyle: el sistema espera un LabelStyle, y puedes darle TrailingIconLabelStyle (tu implementación) o cualquier otra sin romper nada.
