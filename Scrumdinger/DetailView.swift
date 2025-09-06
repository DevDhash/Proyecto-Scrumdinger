//
//  DetailView.swift
//  Scrumdinger
//
//  Created by Dhalcir Anaya Vences on 5/09/25.
//

import SwiftUI

struct DetailView: View {
    let scrum: DailyScrum
    var body: some View {
        List{
            Section(header:Text("Meeting Info")) {
                NavigationLink(destination: MeetingView()){
                    Label("Start Meeting",systemImage: "timer")
                        .font(.headline)
                        .foregroundColor(.accentColor)
                }
                HStack{
                    Label("Length",systemImage: "clock")
                    Spacer()
                    Text("\(scrum.longitudEnMinutos)minutes")
                    
                }
                .accessibilityElement(children: .combine)
                HStack{
                    Label("theme",systemImage: "paintpalette")
                    Spacer()
                    Text(scrum.tema.name)
                }
                .accessibilityElement(children: .combine)
        }
            Section(header: Text("Attendees")){
                ForEach(scrum.asistentes){ asistentes in
                    Label(asistentes.name , systemImage:"person")}
                
                
            }
    }
        .navigationTitle(scrum.titulo)
    }
   
}

#Preview {
    NavigationStack{
        DetailView(scrum:DailyScrum.sampleData[0])
    }
}
