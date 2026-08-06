//
//  ProjectRow.swift
//  CraftLog
//
//  Created by Kushagra Singh on 06/08/26.
//

import SwiftUI

struct ProjectRow: View {
    let project: CraftProject
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            
            HStack {
                Image(systemName: "briefcase.fill")
                    .foregroundStyle(.brown)
                Text(project.projectName)
                    .font(.headline)
                Spacer()
            }
            Label {
                Text(project.date, format: .dateTime.day().month().year())
            } icon: {
                Image(systemName: "calendar")
                    .foregroundStyle(.brown)
            }
            Label {
                Text("\(project.threadLength, specifier: "%.1f") m")
            } icon: {
                Image(systemName: "scissors")
                    .foregroundStyle(.brown)
            }
            .font(.subheadline)
            
            if !project.notes.isEmpty {
                Text(project.notes)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ProjectRow(
        project: CraftProject(projectName: "Wallet",date: .now,threadLength: 2.5,notes: "Black leather")
    )
}
