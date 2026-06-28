//
//  LanguageView.swift
//  IOSassignmen6
//
//  Created by Jake on 2026-06-25.
//

import SwiftUI

struct LanguageView: View {
    var title: String
    var color: Color
    var projects: [DevProject]
    
    var body: some View {
        VStack(spacing: 30) {
            Text(title)
                .font(.largeTitle)
                .bold()
            
            ProgressRingView(
                progress: averageProgress(),
                label: title,
                color: color,
                size: 180
            )
            
            List(projects) { project in
                NavigationLink(destination: ProjectDetailView(project: project, color: color)) {
                    VStack(alignment: .leading) {
                        Text(project.name)
                            .font(.headline)
                        Text("Due: \(project.deadline.formatted(date: .abbreviated, time: .omitted))")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .padding()
    }
    
    func averageProgress() -> Double {
        guard !projects.isEmpty else { return 0 }
        return projects.map { $0.progress }.reduce(0, +) / Double(projects.count)
    }
}
