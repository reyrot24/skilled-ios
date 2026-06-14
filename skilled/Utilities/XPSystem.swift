//
//  XPSystem.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 31/05/2026.
//

import Foundation

enum XPConfig {
    enum Level {
        static let baseXP: Double = 60
        static let exponent: Double = 1.25
    }
}

func calculateXP(minutes: Int) -> Int {
    Int(floor(Double(minutes)))
}

func getXPForLevel(
    baseXP: Double,
    exponent: Double,
    level: Int
) -> Int {
    Int(floor(baseXP * pow(Double(level), exponent)))
}

func getLevelFromXP(
    baseXP: Double,
    exponent: Double,
    xp: Int
) -> Int {

    var level = 0

    while getXPForLevel(
        baseXP: baseXP,
        exponent: exponent,
        level: level + 1
    ) <= xp {
        level += 1
    }

    return level
}

func getSkillLevel(xp: Int) -> Int {
    getLevelFromXP(
        baseXP: XPConfig.Level.baseXP,
        exponent: XPConfig.Level.exponent,
        xp: xp
    )
}

struct SkillLevelProgress {
    let level: Int
    let xpInto: Int
    let xpNeeded: Int
    let percentage: Double
}

func getSkillLevelProgress(xp: Int) -> SkillLevelProgress {

    let level = getSkillLevel(xp: xp)

    let xpStart = getXPForLevel(
        baseXP: XPConfig.Level.baseXP,
        exponent: XPConfig.Level.exponent,
        level: level
    )

    let xpNext = getXPForLevel(
        baseXP: XPConfig.Level.baseXP,
        exponent: XPConfig.Level.exponent,
        level: level + 1
    )

    let xpInto = xp - xpStart
    let xpNeeded = xpNext - xpStart

    let percentage = min(
        100,
        max(
            0,
            Double(xpInto) / Double(xpNeeded) * 100
        )
    )

    return SkillLevelProgress(
        level: level,
        xpInto: xpInto,
        xpNeeded: xpNeeded,
        percentage: percentage
    )
}
