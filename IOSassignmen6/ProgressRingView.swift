//
//  ProgressRingView.swift
//  IOSassignmen6
//
//  Created by Jake on 2026-06-25.
//

import SwiftUI

struct ProgressRingView: View {
    var progress: Double
    var label: String
    var color: Color
    var size: CGFloat = 120
    
    var body: some View {
        VStack {
            ZStack {
                Circle()
                    .stroke(lineWidth: 12)
                    .foregroundColor(.gray.opacity(0.2))
                
                Circle()
                    .trim(from: 0, to: progress)
                    .stroke(style: StrokeStyle(lineWidth: 12, lineCap: .round))
                    .foregroundColor(color)
                    .rotationEffect(.degrees(-90))
                
                Text("\(Int(progress * 100))%")
                    .font(.title3)
                    .bold()
            }
            .frame(width: size, height: size)
            
            Text(label)
                .font(.headline)
        }
    }
}
