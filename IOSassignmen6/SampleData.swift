//
//  SampleData.swift
//  IOSassignmen6
//
//  Created by Jake on 2026-06-25.
//

import SwiftUI

let htmlProjects: [DevProject] = [
    DevProject(
        name: "Portfolio Website",
        deadline: Date(),
        tasks: [
            TaskItem(title: "Build layout", isDone: true),
            TaskItem(title: "Add animations", isDone: false),
            TaskItem(title: "Optimize images", isDone: false)
        ],
        progress: 0.4
    )
]

let jsProjects: [DevProject] = [
    DevProject(
        name: "Movie API App",
        deadline: Date(),
        tasks: [
            TaskItem(title: "Fetch API", isDone: true),
            TaskItem(title: "Display results", isDone: false),
            TaskItem(title: "Add search", isDone: false)
        ],
        progress: 0.33
    )
]

let iosProjects: [DevProject] = [
    DevProject(
        name: "iOS Capstone",
        deadline: Date(),
        tasks: [
            TaskItem(title: "Build UI", isDone: true),
            TaskItem(title: "Add navigation", isDone: true),
            TaskItem(title: "Add data model", isDone: false)
        ],
        progress: 0.66
    )
]

let androidProjects: [DevProject] = [
    DevProject(
        name: "Kotlin App",
        deadline: Date(),
        tasks: [
            TaskItem(title: "Create screens", isDone: false),
            TaskItem(title: "Add ViewModel", isDone: false)
        ],
        progress: 0.0
    )
]
