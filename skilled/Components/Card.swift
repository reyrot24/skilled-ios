//
//  Card.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 06/06/2026.
//

import SwiftUI

struct Card<Content: View>: View {
    let content: Content
    
    var body: some View {
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color(.secondarySystemBackground))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
    }
}

