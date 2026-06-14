//
//  AddQuest.swift
//  skilled
//
//  Created by Rotaru Vasile Andrei on 13/06/2026.
//

import SwiftUI

struct AddQuestView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var questsViewModel: QuestsViewModel

    let userId: String
    let skillId: String
    let color: Color

    @State private var goal = "test"
    @State private var description = "test"
    @State private var createdAt = Date()
    @State private var duration = 30

    var body: some View {
        NavigationStack {
            VStack (spacing: 24) {
                Section("New Quest") {
                    PixelTextField(title: "Goal", text: $goal, color: color)
                    
                    PixelTextField(title: "Description", text: $description, color: color, isTextArea: true)
                }.foregroundStyle(color)

                Section("Details") {
                    Stepper(
                        "Duration: \(duration) min",
                        value: $duration,
                        in: 5...600,
                        step: 5
                    )
                }.foregroundStyle(color)

                Section {
                    PixelButton(variant: .custom, customColor: color){
                        Task {
                            await saveQuest()
                        }
                    } label: {
                        if questsViewModel.isLoading {
                            ProgressView()
                                .frame(maxWidth: .infinity)
                        } else {
                            Text("Create Quest")
                                .frame(maxWidth: .infinity)
                        }
                    }
                }
            }
            .font(.pixelSubtitle)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                    }
                }
            }
            .padding()
            Spacer()
        }
    }

    private func saveQuest() async {
        await questsViewModel.addQuest(
            goal: goal,
            description: description,
            skillId: skillId,
            userId: userId,
            duration: duration
        )

        if questsViewModel.errorMessage == nil {
            dismiss()
        }
    }
}

#Preview {
        AddQuestView(
            userId: "90c739d8-ac5a-464b-89de-9a56e218d099",
            skillId: "39136834-134c-4020-a3f1-8eb877464f06", color: .green
        )
    .environmentObject(QuestsViewModel.preview)
}
