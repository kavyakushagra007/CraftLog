//
//  EmptyStateView.swift
//  CraftLog
//
//  Created by Kushagra Singh on 06/08/26.
//

import SwiftUI

struct EmptyStateView: View {
    var body: some View {
        ContentUnavailableView("No Projects Yet", systemImage: "hammer.fill",description: Text("Tap the + button to create first project"))
    }
}

#Preview {
    EmptyStateView()
}
