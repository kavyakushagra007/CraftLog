//
//  ContentView.swift
//  CraftLog
//
//  Created by Kushagra Singh on 06/08/26.
//

import SwiftUI
import SwiftData

struct ProjectListView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \CraftProject.date, order: .reverse) private var projects: [CraftProject]
    @State private var showAddProject = false
    
    var body: some View {
        NavigationStack {
            Group{
                if projects.isEmpty {
                    EmptyStateView()
                } else {
                    List {
                        ForEach(projects) { project in
                            ProjectRow(project: project)
                        }
                        .onDelete(perform: deleteProject)
                    }
                }
            }
            .navigationTitle("Craft Log")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAddProject = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showAddProject) {
                AddEditProjectView()
            }
        }
    }
        private func deleteProject(at offsets: IndexSet) {
            for index in offsets {
                modelContext.delete(projects[index])
            }
        }
    }


#Preview {
    ProjectListView()
        .modelContainer(for: CraftProject.self)
}
