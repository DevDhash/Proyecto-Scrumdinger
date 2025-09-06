//
//  ScrumdingerApp.swift
//  Scrumdinger
//
//  Created by Dhalcir Anaya Vences on 3/09/25.
//

import SwiftUI

@main
struct ScrumdingerApp: App {
    var body: some Scene {
        WindowGroup {
            ScrumsView(scrums: DailyScrum.sampleData) //esta vista arrancara al empezar mi app Arranca la UI y inyecta la fuente de datos inicial: DailyScrum.sampleData.
        }
    }
}
