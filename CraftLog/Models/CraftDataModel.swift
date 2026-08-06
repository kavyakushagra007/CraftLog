//
//  CraftDataModel.swift
//  CraftLog
//
//  Created by Kushagra Singh on 06/08/26.
//

import Foundation
import SwiftData

@Model
class CraftProject {
    
    var projectName: String
    var date: Date
    var threadLength: Double
    var notes: String
    
    init(projectName: String,date: Date,threadLength: Double,notes: String = "") {
        self.projectName = projectName
        self.date = date
        self.threadLength = threadLength
        self.notes = notes
    }
}
