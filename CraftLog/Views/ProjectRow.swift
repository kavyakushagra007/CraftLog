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

            Text(project.projectName)
                .font(.headline)
            Text(project.date, style: .date)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("\(project.threadLength, specifier: "%.2f") meters")
                .font(.subheadline)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ProjectRow(
        project: CraftProject(projectName: "Wallet",date: .now,threadLength: 2.5,notes: "Black leather"
        )
    )
}
