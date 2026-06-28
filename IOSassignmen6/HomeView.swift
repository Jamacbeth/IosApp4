//
//  HomeView.swift
//  IOSassignmen6
//
//  Created by Jake on 2026-06-25.
//

import SwiftUI

struct HomeView: View {
    @Binding var selectedTab: Int
    
    var body: some View {
        VStack(spacing: 40) {
            Text("DevTrack Dashboard")
                .font(.largeTitle)
                .bold()
            
            VStack(spacing: 40) {
                HStack(spacing: 60) {
                    languageButton(progress: 0.4, label: "HTML/CSS", color: .orange, tab: 1)
                    languageButton(progress: 0.33, label: "JavaScript", color: .yellow, tab: 2)
                }
                
                HStack(spacing: 60) {
                    languageButton(progress: 0.66, label: "iOS", color: .blue, tab: 3)
                    languageButton(progress: 0.0, label: "Android", color: .green, tab: 4)
                }
            }
        }
        .padding(.top, 80)
    }
    
    func languageButton(progress: Double, label: String, color: Color, tab: Int) -> some View {
        Button {
            selectedTab = tab
        } label: {
            ProgressRingView(progress: progress, label: label, color: color, size: 150)
        }
        .buttonStyle(.plain)
    }
}
