//
//  DailyScrum+Sample.swift
//  Scrumdinger
//
//  Created by Dhalcir Anaya Vences on 3/09/25.

//Principio SOLID en acción O – Open/Closed (Abierto/Cerrado) :
// Cerrado a modificación: no cambiaste el código de DailyScrum.
//Abierto a extensión: lo ampliaste con un extension que añade sampleData.


import Foundation
import ThemeKit

extension DailyScrum {
    static let sampleData: [DailyScrum] =
    [
        DailyScrum(id:UUID() , titulo:"Desing",
                   asistentes: ["Kath", "Diana", "Dhalcir","Enrique"],
                   longitudEnMinutos: 10,
                   tema: .yellow),
        DailyScrum( id:UUID() , titulo:"App Dev",
                    asistentes: ["Katie", "Gray", "Euna", "Luis", "Darla"],
                    longitudEnMinutos: 5,
                    tema: .orange),
        DailyScrum(id:UUID() , titulo:"Web Dev",
                   asistentes: ["Chella", "Chris", "Christina", "Eden", "Karla", "Lindsey", "Aga", "Chad", "Jenn"],
                   longitudEnMinutos: 5,
                   tema: .poppy
                   
                  )
    ]
}
