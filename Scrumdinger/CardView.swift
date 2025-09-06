//  CardView.swift
//  Scrumdinger
//
//  Created by Dhalcir Anaya Vences on 3/09/25.

//  S – Single Responsibility (Responsabilidad Única) , solo uan accion a la ves solo una responsabilidad,Separación clara de modelo/estilo/vistas.
//CardView solo dibuja una tarjeta.
// D -Dependency Inversion (DI) -reciben sus dependencias (datos) por inicializador.Los módulos de alto nivel (vistas, lógica de negocio) no deben depender directamente de módulos de bajo nivel (fuentes de datos concretas). Ambos deben depender de abstracciones.

import SwiftUI

struct CardView: View {
    let scrum:DailyScrum // 👈 dependencia inyectada -D
    var body: some View {
        VStack(alignment: .leading) {
            Text(scrum.titulo)
                .font(.headline)
                .accessibilityAddTraits(.isHeader)
            Spacer()
            HStack{
                Label("\(scrum.asistentes.count)",  systemImage: "person.3")
                    .accessibilityLabel("\(scrum.asistentes.count) asistentes")
                Spacer()
                Label("\(scrum.longitudEnMinutos)",  systemImage: "clock")
                    .accessibilityLabel("\(scrum.longitudEnMinutos)reunion de minutos")
                    .labelStyle(.trailingIcon)
            }
            .font(.caption)
        }
        .padding()
        .foregroundColor(scrum.tema.accentColor)
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 60)) {
    let scrum = DailyScrum.sampleData[0]
    return CardView(scrum: scrum)
        .background(scrum.tema.mainColor)
}
