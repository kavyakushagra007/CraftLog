//
//  AddEditProjectView.swift
//  CraftLog
//
//  Created by Kushagra Singh on 06/08/26.
//

import SwiftUI
import SwiftData

struct AddEditProjectView: View {

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var projectName = ""
    @State private var date = Date()
    @State private var threadLength = ""
    @State private var notes = ""

    private var isFormValid: Bool {
        !projectName
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .isEmpty &&
        Double(threadLength) != nil
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Project Details") {
                    TextField("Project Name", text: $projectName)
                    DatePicker(   "Date", selection: $date, displayedComponents: .date )
                    
                    TextField("Thread Length (meters)", text: $threadLength )
                        .keyboardType(.decimalPad)
                    
                    TextField("Notes", text: $notes,axis: .vertical)
                }
            }
            .navigationTitle("New Project")
            .navigationBarTitleDisplayMode(.inline)

            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {

                        let project = CraftProject(
                            projectName: projectName,
                            date: date,
                            threadLength: Double(threadLength)!,
                            notes: notes)
                        modelContext.insert(project)
                        dismiss()
                    }
                    .disabled(!isFormValid)
                }
            }
        }
    }
}

#Preview {
    AddEditProjectView()
        .modelContainer(for: CraftProject.self)
}
