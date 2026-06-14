//
//  QuestsAPI.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 09/06/2026.
//

import Foundation
import Combine
import Supabase

@MainActor
class QuestsViewModel: ObservableObject {
    @Published var quests: [Quest] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    var skillsPerCategory: [String: Int] {
        Dictionary(
            grouping: quests,
            by: { formatSupabaseDate( $0.created_at) }
        )
        .mapValues(\.count)
    }
    
    func fetchQuests(for userId: String, skillId: String, count: Int?) async  {
        isLoading = true
        errorMessage = nil
        do {
            let quests: [Quest] = try await supabase
                .from("sessions")
                .select()
                .eq("user_id", value: userId)
                .eq("skill_id", value: skillId)
                .order("created_at", ascending: false)
                .execute()
                .value
            self.quests = quests
        } catch {
            self.errorMessage = error.localizedDescription
        }
        isLoading = false
    }
    
    func addQuest(goal: String,
                  description: String,
                  skillId: String,
                  userId: String,
                  duration: Int) async  {
        isLoading = true
        errorMessage = nil
        do {
            let quest = QuestInsert(
                goal: goal,
                description: description,
                skill_id: skillId,
                user_id: userId,
                duration: duration,
                xp_gained: 10
            )
            try await supabase
                .from("sessions")
                .insert(quest)
                .execute()
            
        } catch {
            self.errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
