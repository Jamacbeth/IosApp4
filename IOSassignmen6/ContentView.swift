//
//  ContentView.swift
//  IOSassignmen6
//
//  Created by Jake on 2026-06-25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            
            NavigationStack {
                HomeView(selectedTab: $selectedTab)
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            .tag(0)
            
            NavigationStack {
                LanguageView(title: "HTML/CSS", color: .orange, projects: htmlProjects)
            }
            .tabItem {
                Label("HTML", systemImage: "chevron.left.slash.chevron.right")
            }
            .tag(1)
            
            NavigationStack {
                LanguageView(title: "JavaScript", color: .yellow, projects: jsProjects)
            }
            .tabItem {
                Label("JS", systemImage: "curlybraces")
            }
            .tag(2)
            
            NavigationStack {
                LanguageView(title: "iOS", color: .blue, projects: iosProjects)
            }
            .tabItem {
                Label("iOS", systemImage: "iphone")
            }
            .tag(3)
            
            NavigationStack {
                LanguageView(title: "Android", color: .green, projects: androidProjects)
            }
            .tabItem {
                Label("Android", systemImage: "androidlogo")
            }
            .tag(4)
        }
    }
}

#Preview {
    ContentView()
}

