//
//  constants.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 31/05/2026.
//
import SwiftUI

struct SkillCategory: Identifiable, Hashable {
    let id: String
    let label: String
    let color: Color
}

let categories: [SkillCategory] = [
    .init(id: "coding",   label: "Coding",   color: SweetieColors.color(for: "sweetie-10")),
    .init(id: "music",    label: "Music",    color: SweetieColors.color(for: "sweetie-4")),
    .init(id: "fitness",  label: "Fitness",  color: SweetieColors.color(for: "sweetie-21")),
    .init(id: "art",      label: "Art",      color: SweetieColors.color(for: "sweetie-19")),
    .init(id: "language", label: "Language", color: SweetieColors.color(for: "sweetie-11")),
    .init(id: "science",  label: "Science",  color: SweetieColors.color(for: "sweetie-7")),
    .init(id: "mental",   label: "Mental",   color: SweetieColors.color(for: "sweetie-20"))
]

enum SweetieColors {
    static let colors: [String: Color] = [
        "sweetie-1": Color(hex: "#1a1c2c")!,
        "sweetie-2": Color(hex: "#5d275d")!,
        "sweetie-3": Color(hex: "#b13e53")!,
        "sweetie-4": Color(hex: "#ef7d57")!,
        "sweetie-5": Color(hex: "#ffcd75")!,
        "sweetie-6": Color(hex: "#a7f070")!,
        "sweetie-7": Color(hex: "#38b764")!,
        "sweetie-8": Color(hex: "#257179")!,
        "sweetie-9": Color(hex: "#29366f")!,
        "sweetie-10": Color(hex: "#3b5dc9")!,
        "sweetie-11": Color(hex: "#41a6f6")!,
        "sweetie-12": Color(hex: "#73eff7")!,
        "sweetie-13": Color(hex: "#f4f4f4")!,
        "sweetie-14": Color(hex: "#94b0c2")!,
        "sweetie-15": Color(hex: "#566c86")!,
        "sweetie-16": Color(hex: "#333c57")!,
        "sweetie-17": Color(hex: "#141521")!,
        "sweetie-18": Color(hex: "#2dd4bf")!,
        "sweetie-19": Color(hex: "#7c3aed")!,
        "sweetie-20": Color(hex: "#ff7eb9")!,
        "sweetie-21": Color(hex: "#9c1029")!
    ]
    
    static func color(for value: String) -> Color {
        colors[value] ?? .gray
    }
}

extension Color {
    init?(hex: String) {
        let hex = hex.trimmingCharacters(in: .alphanumerics.inverted)

        guard let int = UInt(hex, radix: 16) else { return nil }

        let r = Double((int >> 16) & 0xff) / 255
        let g = Double((int >> 8) & 0xff) / 255
        let b = Double(int & 0xff) / 255

        self.init(red: r, green: g, blue: b)
    }
}
