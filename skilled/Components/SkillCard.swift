//
//  Card.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 31/05/2026.
//

import SwiftUI

struct SkillCard: View {
    @Environment(\.colorScheme) private var colorScheme
    
    let skill: Skill
    let xpInto: Int
    let xpNeeded: Int
    
    private var progress: SkillLevelProgress {
        getSkillLevelProgress(xp: skill.xp)
    }
    
    var body: some View {
        VStack(spacing: 30) {
            VStack(spacing: 10) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14)
                        .fill(skillColor)
                        .frame(width: 56, height: 56)

                    Image(systemName: skill.icon)
                        .font(.system(size: 24))
                        .foregroundStyle(skillColor)
                }

                Text(skill.name)
                    .font(.pixelBody)
                    .lineLimit(1)

                Text("Level \(progress.level)")
                    .font(.pixelSubBody)
                    .fontWeight(.semibold)
            }

            SkillProgressBar(
                currentXP: progress.xpInto,
                neededXP: progress.xpNeeded,
                color: skill.color
            )
        }
        .foregroundStyle(colorScheme == .dark ? .white : .black)
        .padding()
        .frame(maxWidth: .infinity)
        .background(skillColor.opacity(0.15))
        .overlay {
            RoundedRectangle(cornerRadius: 4)
                .stroke(skillColor.opacity(0.6), lineWidth: 2)
        }
        .clipShape(RoundedRectangle(cornerRadius: 4))
        .shadow(
            color: skillColor.opacity(0.3),
            radius: 8,
            y: 4
        )
    }

    private var skillColor: Color {
        SweetieColors.color(for: skill.color)
    }
}
