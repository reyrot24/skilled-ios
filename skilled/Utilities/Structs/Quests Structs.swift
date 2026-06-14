//
//  Quests Structs.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 09/06/2026.
//
import Foundation

struct Quest: Codable, Identifiable, Hashable {
    let id: String
    let goal: String
    let description: String
    let skill_id: String
    let user_id: String
    let created_at: Date
    let duration: Int
//    let xp_gained: Int
}

struct QuestInsert: Encodable {
    let goal: String
    let description: String
    let skill_id: String
    let user_id: String
    let duration: Int
    let xp_gained: Int
}
