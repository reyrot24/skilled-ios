//
//  Chip.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 31/05/2026.
//

import SwiftUI

struct PixelChip: View {
    @Environment(\.colorScheme) private var colorScheme
    
    let title: String
    let icon: String?
    let color: Color
    let count: Int?

    var isSelected: Bool = false
    var action: (() -> Void)? = nil

    var body: some View {
        Button {
            action?()
        } label: {
            HStack(spacing: 6) {
                if let icon {
                    Image(systemName: icon)
                        .font(.caption)
                }

                Text(title)
                    .font(.pixelBody)
            }
            .foregroundStyle(isSelected ? colorScheme == .dark ? .black : .white : color)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                Rectangle()
                    .fill(
                        isSelected
                        ? color
                        : .clear
                    )
            )
            .overlay(
                Rectangle()
                    .stroke(
                        isSelected
                        ? color
                        : Color.gray,
                        lineWidth: 1
                    )
            )
            .overlay(alignment: .topTrailing) {
                if count ?? 0 > 0 {
                    Text("\(count ?? 0)")
                                        .font(.pixelBody)
                                        .foregroundStyle(.white)
                                        .padding(.horizontal, 6)
                                        .padding(.vertical, 2)
                                        .background(color)
                                        .clipShape(Rectangle())
                                        .offset(x: 10, y: -10)
                                }
                            }
        }
        .buttonStyle(.plain)
    }
}
