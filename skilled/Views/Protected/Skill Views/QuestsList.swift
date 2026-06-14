//
//  Quests.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 09/06/2026.
//

import SwiftUI

struct QuestsList: View {
    let skill: Skill
    @EnvironmentObject var questsViewModel: QuestsViewModel
    @State private var expandedDates: Set<String> = []
    @State private var showingModal = false
    
    var color: Color { SweetieColors.color(for: skill.color) }
    
    // Helper to group quests by date (as yyyy-MM-dd string)
    private var groupedQuests: [(date: String, quests: [Quest])] {
        let groups = Dictionary(grouping: questsViewModel.quests) { quest in
            formatSupabaseDate(quest.created_at, format: .isoDate)
        }
        // Sort by date descending (most recent first)
        return groups.sorted { $0.key > $1.key }.map { ($0.key, $0.value) }
    }
    
    var body: some View {
        ScreenLayout(navBar: nil)
        {
            HStack {
                Text("Quest List").font(.pixelTitle).foregroundStyle(color)
                Spacer()
            }.padding()
            List {
                ForEach(groupedQuests, id: \.date) { group in
                    Section(header:
                                Button(action: {
                        if expandedDates.contains(group.date) {
                            expandedDates.remove(group.date)
                        } else {
                            expandedDates.insert(group.date)
                        }
                    }) {
                        HStack {
                            Text(group.date).font(.pixelSubtitle).foregroundStyle(color)
                            Spacer()
                            Image(systemName: expandedDates.contains(group.date) ? "chevron.down" : "chevron.right")
                                .foregroundStyle(color)
                        }.contentShape(Rectangle())
                    }.buttonStyle(PlainButtonStyle())
                    ) {
                        if expandedDates.contains(group.date) {
                            ForEach(group.quests) { quest in
                                PixelButton(
                                    variant: .custom,
                                    customColor: .clear,
                                    isEnabled: true,
                                    action: {
                                        showingModal = true
                                    }) {
                                        HStack(alignment: .top) {
                                            Text(quest.goal).font(.pixelSubtitle).fontWeight(.bold)   .foregroundStyle(color)
                                            Spacer(minLength: 14)
                                            Text(formatSupabaseDate(quest.created_at, format: .time)).foregroundStyle(.secondary).font(.pixelBody)
                                        }
                                    }.sheet(isPresented: $showingModal) {
                                        QuestDetails(quest: quest, color: color)
                                    }
                                    .listRowBackground(
                                        Color(.clear)
                                    )
                            }
                        }
                    }
                }
            }.listStyle(.plain)
        }
    }
}

extension QuestsViewModel {
    static var preview: QuestsViewModel {
        let vm = QuestsViewModel()
        vm.quests = [
            Quest(
                id: "1",
                goal: "Mock Quest 1",
                description: "Description 1",
                skill_id: "skill1",
                user_id: "user1",
                created_at: Date(),
                duration: 30,
            ),
            Quest(
                id: "3",
                goal: "Mock Quest 3",
                description: "Description 3",
                skill_id: "skill3",
                user_id: "user1",
                created_at: Date(),
                duration: 30,
            ),
            Quest(
                id: "2",
                goal: "Mock Quest 2",
                description: "Description 2",
                skill_id: "skill2",
                user_id: "user1",
                created_at: Date().addingTimeInterval(-86400),
                duration: 45,
            )
        ]
        return vm
    }
}

#Preview {
    QuestsList(skill: Skill(
        id: "mock-skill-1",
        name: "Mock Skill",
        category: "Testing",
        level: 3,
        xp: 200,
        streak: 5,
        totalSessions: 10,
        lastPracticed: nil,
        createdAt: nil,
        updatedAt: nil,
        color: "sweetie-4",
        icon: "flame.fill",
        startDifficulty: "easy"
    ))
    .environmentObject(QuestsViewModel.preview)
}
