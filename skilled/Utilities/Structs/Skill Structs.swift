//
//  Skill Structs.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 06/06/2026.
//

import Foundation

struct Skill: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    let category: String
    let level: Int
    let xp: Int
    let streak: Int
    
    let totalSessions: Int
    let lastPracticed: String?
    
    let createdAt: String?
    let updatedAt: String?
    
    let color: String
    let icon: String
    let startDifficulty: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case category
        case level
        case xp
        case streak
        
        case totalSessions = "total_sessions"
        case lastPracticed = "last_practiced"
        
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        
        case color
        case icon
        
        case startDifficulty = "start_difficulty"
    }
}
