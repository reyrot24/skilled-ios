//
//  SkillsViewModel.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 30/05/2026.
//

import Foundation
import Combine
import Supabase

@MainActor
class SkillsViewModel: ObservableObject {
    @Published var skills: [Skill] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    var skillsPerCategory: [String: Int] {
            Dictionary(
                grouping: skills,
                by: { $0.category }
            )
            .mapValues(\.count)
    }

    func fetchSkills(for userId: String) async {
        isLoading = true
        errorMessage = nil
        do {
            let skills: [Skill] = try await supabase
                .from("skills")
                .select()
                .eq("user_id", value: userId)
                .execute()
                .value
            self.skills = skills
        } catch {
            self.errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}
