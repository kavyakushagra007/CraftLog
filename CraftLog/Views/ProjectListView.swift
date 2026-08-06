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
    @State private var selectedProject: CraftProject?
    @State private var showAddProject = false
    @State private var showDeleteConfirmation = false
    @State private var offsetsToDelete: IndexSet?
    
    var body: some View {
        NavigationStack {
            Group{
                if projects.isEmpty {
                    EmptyStateView()
                } else {
                    List {
                        ForEach(projects) { project in
                            Button {
                                selectedProject = project
                            } label: {
                                ProjectRow(project: project)
                            }
                            .buttonStyle(.plain)
                        }
                        .onDelete{ offsets in
                            offsetsToDelete = offsets
                            showDeleteConfirmation = true
                        }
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
                AddEditProjectView(project: nil)
            }
            .sheet(item: $selectedProject) { project in
                AddEditProjectView(project: project)
            }
            .alert("Delete Project?", isPresented: $showDeleteConfirmation) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    if let offsets = offsetsToDelete {
                        deleteProject(at: offsets)
                    }
                }
            } message: {
                
                Text("This action cannot be undone.")
            }
        }
    }
    private func deleteProject(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(projects[index])
        }
        offsetsToDelete = nil

    }
}


#Preview {
    ProjectListView()
        .modelContainer(for: CraftProject.self)
}
