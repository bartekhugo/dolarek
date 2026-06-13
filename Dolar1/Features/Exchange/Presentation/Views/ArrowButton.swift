//
//  ArrowButton.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI

struct ArrowButton: View {
    
    enum Direction {
        case up
        case down
        
        var angle: Angle {
            switch self {
            case .up: .degrees(180)
            case .down: .degrees(0)
            }
        }
    }
    
    let direction: Direction
    
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: "arrow.down" )
                .font(.title3.bold())
                .rotationEffect(direction.angle)
                .padding(Spacing.xs)
                .foregroundStyle(.white)
                .background{
                    Circle()
                        .fill(.green)
                        .stroke(Color(.secondarySystemBackground),
                                lineWidth: 4)
                }
        }
        .buttonStyle(.plain)
    }
}
