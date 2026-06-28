//
//  DevProject.swift
//  IOSassignmen6
//
//  Created by Jake on 2026-06-25.
//

import SwiftUI

struct DevProject: Identifiable {
    let id = UUID()
    var name: String
    var deadline: Date
    var tasks: [TaskItem]
    var progress: Double
}

struct TaskItem: Identifiable {
    let id = UUID()
    var title: String
    var isDone: Bool
}
