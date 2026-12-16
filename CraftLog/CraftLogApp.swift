//
//  CraftLogApp.swift
//  CraftLog
//
//  Created by Kushagra Singh on 06/08/26.
//

import SwiftUI
import SwiftData

@main
struct CraftLogApp: App {
    var body: some Scene {
        WindowGroup {
            ProjectListView()
        }
        .modelContainer(for: CraftProject.self)
    }
}
 
