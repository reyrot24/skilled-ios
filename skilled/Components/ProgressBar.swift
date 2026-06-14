//
//  ProgressBar.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 31/05/2026.
//

import SwiftUI

struct SkillProgressBar: View {
    @Environment(\.colorScheme) private var colorScheme
    
    let currentXP: Int
    let neededXP: Int
    let color: String

    private var progress: CGFloat {
        guard neededXP > 0 else { return 0 }
        return CGFloat(currentXP) / CGFloat(neededXP)
    }

    var body: some View {
        VStack(spacing: 6) {
            HStack {
                Text("XP")
                    .font(.pixelSubBody)
                    .foregroundStyle(.primary)

                Spacer()

                Text("\(currentXP) / \(neededXP)")
                    .font(.pixelSubBody)
                    .foregroundStyle(.primary)
            }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(SweetieColors.color(for: color).opacity(0.4))

                    RoundedRectangle(cornerRadius: 4)
                        .fill(SweetieColors.color(for: color))
                        .frame(width: geo.size.width * progress)
                }
            }
            .frame(height: 8)
        }
    }
}
