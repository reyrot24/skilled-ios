//
//  Skills.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 30/05/2026.
//

import SwiftUI
internal import Auth
internal import PostgREST
import Supabase

struct Skills: View {
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var skillsViewModel: SkillsViewModel
    @EnvironmentObject var questsViewModel: QuestsViewModel
    @State private var selectedCategory: String = ""
    
    private func normalize(_ s: String) -> String {
        s.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }
    
    var body: some View {
        ScreenLayout(navBar: PixelNavBar(
            config: NavBarConfig(
                title: "Your Skills",
            )
        ))
        {
            if skillsViewModel.isLoading {
                ProgressView("Loading...")
            } else {
                VStack (spacing: 0) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(categories, id: \.self) { category in
                                PixelChip(
                                    title: category.label, icon: nil, color: category.color,
                                    count: skillsViewModel.skills.filter { normalize($0.category) == normalize(category.id) }.count,
                                    isSelected: normalize(selectedCategory) == normalize(category.id)
                                ) {
                                    if normalize(selectedCategory) == normalize(category.id) {
                                        selectedCategory = ""
                                    } else {
                                        selectedCategory = category.label
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 14)
                    }
                    
                    let displayedSkills = selectedCategory.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    ? skillsViewModel.skills
                    : skillsViewModel.skills.filter { normalize($0.category) == normalize(selectedCategory) }
                    
                    ScrollView {
                        LazyVGrid(
                            columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ]
                        ) {
                            ForEach(displayedSkills) { skill in
                                NavigationLink(destination: SkillDetailView(skill: skill)) {
                                    SkillCard(
                                        skill: skill,
                                        xpInto: skill.xp % 100,
                                        xpNeeded: 100
                                    )
                                }
                            }
                        }
                        .padding()
                    }
                }
            }}
    }
}

