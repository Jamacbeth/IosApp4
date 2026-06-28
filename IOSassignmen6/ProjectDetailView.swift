//
//  ProjectDetailView.swift
//  IOSassignmen6
//
//  Created by Jake on 2026-06-25.
//

import SwiftUI

struct ProjectDetailView: View {
    var project: DevProject
    var color: Color
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                Text(project.name)
                    .font(.largeTitle)
                    .bold()
                
                ProgressRingView(
                    progress: project.progress,
                    label: "Progress",
                    color: color,
                    size: 200
                )
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Deadline")
                        .font(.headline)
                    
                    DatePicker(
                        "Select deadline",
                        selection: .constant(project.deadline),
                        displayedComponents: .date
                    )
                    .datePickerStyle(.graphical)
                }
                .padding()
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("Tasks")
                        .font(.headline)
                    
                    ForEach(project.tasks) { task in
                        HStack {
                            Image(systemName: task.isDone ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(task.isDone ? .green : .gray)
                            Text(task.title)
                        }
                        .font(.title3)
                    }
                }
                .padding()
            }
            .padding()
        }
    }
}

