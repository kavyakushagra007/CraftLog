//
//  ContentView.swift
//  CraftLog
//
//  Created by Kushagra Singh on 06/08/26.
//

import SwiftUI
import SwiftData

struct ProjectListView: View {
    
    @Query(sort: \CraftProject.date, order: .reverse) private var projects: [CraftProject]
    
    var body: some View {
        NavigationStack {
            if projects.isEmpty {
                EmptyStateView()
            } else {
                List(projects) { project in
                    Text(project.projectName)
                }
            }
        }
        .navigationTitle("Craft Log")
    }
}

#Preview {
    ProjectListView()
        .modelContainer(for: CraftProject.self)
}
