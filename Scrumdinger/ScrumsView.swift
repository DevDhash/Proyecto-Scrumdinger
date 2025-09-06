//
//  ScrumsView.swift
//  Scrumdinger
//
//  Created by Dhalcir Anaya Vences on 4/09/25.
// // D -Dependency Inversion (DI) -reciben sus dependencias (datos) por inicializador.Los módulos de alto nivel (vistas, lógica de negocio) no deben depender directamente de módulos de bajo nivel (fuentes de datos concretas). Ambos deben depender de abstracciones.


import SwiftUI

struct ScrumsView: View {
    
    let scrums : [DailyScrum]// 👈 dependencia inyectada- D
    var body: some View {
        
        NavigationStack {
            List(scrums) { scrum in
                NavigationLink(destination: DetailView(scrum:scrum)){
                    
                    CardView(scrum: scrum)// 👈 se inyecta cada scrum en la subvista
                }
                .listRowBackground(scrum.tema.mainColor)
            }
            .navigationTitle("Daily Scrums")
            .toolbar{
                Button(action: {}){
                    Image(systemName: "plus")
                }
                .accessibilityLabel("New Scrum")
            }
        }
    }
}

#Preview {
    ScrumsView(scrums: DailyScrum.sampleData)
}
