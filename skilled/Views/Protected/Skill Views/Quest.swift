//
//  Quest.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 09/06/2026.
//

import SwiftUI

struct QuestDetails: View {
    @Environment(\.dismiss) private var dismiss
    let quest: Quest
    let color: Color
    
    var body: some View {
        NavigationStack {
            ScrollView{
                VStack(spacing: 20) {
                    HStack {
                        Text(quest.goal).font(.pixelTitle).foregroundStyle(color)
                        Spacer()
                    }
                    Divider().background(color).opacity(0.7)
                    HStack {
                        Text("Duration:")
                        Text(String(quest.duration)).foregroundStyle(color)
                        Text("min")
                        Spacer()
                    }
                    HStack {
                        Text("Created at:")
                        Text(formatSupabaseDate(quest.created_at)).foregroundStyle(color)
                        Spacer()
                    }
                    Divider().background(color).opacity(0.7)
                    HStack {
                        Text(quest.description).foregroundStyle(color).lineSpacing(10)
                        Spacer()
                    }
                    Spacer()
                }
                .padding(.horizontal)
                .font(.pixelSubtitle)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "xmark")
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    QuestDetails(quest: Quest(
        id: "1",
        goal: "Mock Quest 1",
        description: "Description 1Description 1Description 1Description 1Description 1Description 1Description 1Description 1Description 1Description 1Description 1Description 1Description 1Description 1Description 1Description 1",
        skill_id: "skill1",
        user_id: "user1",
        created_at: Date(),
        duration: 30,
    ), color: .yellow)
}
