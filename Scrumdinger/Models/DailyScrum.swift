
//  DailyScrum.swift
//  Scrumdinger
//
//  Created by Dhalcir Anaya Vences on 3/09/25.


// S – Single Responsibility (Responsabilidad Única) , solo uan accion a la ves solo una responsabilidad,Separación clara de modelo/estilo/vistas.
//DailyScrum solo modela datos.

import Foundation
import ThemeKit

struct DailyScrum:Identifiable {
    let id: UUID
    var titulo: String
    var asistentes: [Attendee]
    var longitudEnMinutos: Int
    var tema : Theme
    
    init(id: UUID, titulo: String, asistentes: [String], longitudEnMinutos: Int, tema: Theme) {
        self.id = id
        self.titulo = titulo
        self.asistentes = asistentes.map {Attendee(name: $0)}
        self.longitudEnMinutos = longitudEnMinutos
        self.tema = tema
    }}


extension DailyScrum {
    struct Attendee : Identifiable {
        let id: UUID
        var name :String
        
        init(id: UUID = UUID(), name: String) {
            self.id = id
            self.name = name
        }
    }
}
