//
//  User Structs.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 06/06/2026.
//

import Foundation

struct User: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    let email: String

    let level: Int?
    let totalXP: Int?
    let quests: Int?
    let streak: Int?

    let profileData: ProfileData
    let settings: UserSettings

    let createdAt: Date
    let updatedAt: Date

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case email
        case level
        case quests
        case streak
        case settings

        case totalXP = "total_xp"
        case profileData = "profile_data"

        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

struct ProfileData: Codable, Hashable {
    let age: Int?
    let bio: String?
    let avatar: String?
    let banner: String?
    let hobbies: [String]
    let location: String?
    let timezone: String?
    let lastActiveDate: Date
    let motivationalPhrase: String?

    enum CodingKeys: String, CodingKey {
        case age
        case bio
        case avatar
        case banner
        case hobbies
        case location
        case timezone
        case lastActiveDate = "last_active_date"
        case motivationalPhrase = "motivational_phrase"
    }
}

struct UserSettings: Codable, Hashable {
    let privacy: PrivacySettings
    let preferences: PreferenceSettings
}

struct PrivacySettings: Codable, Hashable {
    let profilePublic: Bool
    let shareProgress: Bool
}

enum CodingKeys: String, CodingKey {
    case profilePublic = "profile_public"
    case shareProgress = "share_progress"
}


struct PreferenceSettings: Codable, Hashable {
    let theme: Theme
    let showTips: Bool

    enum CodingKeys: String, CodingKey {
        case theme
        case showTips = "show_tips"
    }
}

enum Theme: String, Codable, Hashable {
    case dark
    case light
    case system
}
