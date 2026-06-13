//
//  SelectionIndicator.swift
//  Dolar1
//
//  Created by Bartek Hugo on 13/6/26.
//

import SwiftUI

struct SelectionIndicator: View {
    
    let isSelected: Bool
    
    var body: some View {
        Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
            .resizable()
            .frame(width: 24, height: 24)
            .foregroundStyle(isSelected ? .green : Color(.tertiaryLabel))
    }
}
