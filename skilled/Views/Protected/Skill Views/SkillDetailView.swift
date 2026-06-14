import SwiftUI
internal import Auth

struct SkillDetailView: View {
    let skill: Skill
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var questsViewModel: QuestsViewModel
    
    @State private var openAddQuestModal = false
    
    private var progress: SkillLevelProgress {
        getSkillLevelProgress(xp: skill.xp)
    }
    
    var body: some View {
        ScreenLayout(navBar: nil)
        {
            ScrollView {
                VStack(spacing: 24) {
                    // Icon and name
                    VStack (spacing: 10) {
                        HStack {
                            ZStack {
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(SweetieColors.color(for: skill.color))
                                    .frame(width: 40, height: 40)
                                Image(systemName: skill.icon)
                                    .font(.system(size: 20))
                                    .foregroundStyle(.white)
                            }
                            
                            Text(skill.name)
                                .font(.pixelTitle)
                                .bold()
                                .padding(.top, 8)
                            
                            Spacer()
                            
                            Text("\(skill.streak)")
                                .font(.pixelTitle)
                                .bold()
                            
                            Text("🔥")
                        }
                        
                        HStack {
                            PixelChip(title: skill.category, icon: nil, color: SweetieColors.color(for: skill.color), count: nil, )
                            Spacer()
                        }
                        
                        PixelButton(
                            variant: .custom,
                            customColor: SweetieColors.color(for: skill.color),
                            isEnabled: true,
                            action: { openAddQuestModal = true }
                        ) {
                            Text("Start Practicing")
                        }.sheet(isPresented: $openAddQuestModal) {
                            if let userId = viewModel.session?.user.id.uuidString {
                                AddQuestView(
                                    userId: userId,
                                    skillId: skill.id, color: SweetieColors.color(for: skill.color)
                                )
                            }
                        }
                        
                        Card(content: VStack(spacing: 16) {
                            HStack {
                                StatItem(
                                    title: "Quests",
                                    value: "\(skill.totalSessions)"
                                )
                                
                                Spacer()
                                
                                StatItem(
                                    title: "Total XP / Minutes",
                                    value: "\(skill.xp)"
                                )
                                
                                Spacer()
                                
                                StatItem(
                                    title: "Level",
                                    value: "\(skill.level)"
                                )
                            }
                            SkillProgressBar(
                                currentXP: progress.xpInto,
                                neededXP: progress.xpNeeded,
                                color: skill.color
                            )
                        }
                        )
                        if let latestQuest = questsViewModel.quests.first{
                            Card(content: VStack(spacing: 16) {
                                HStack {
                                    VStack (spacing: 16) {
                                        HStack {
                                            
                                            let date = formatSupabaseDate(latestQuest.created_at, format: .isoDate)
                                            
                                            Text(date).font(.pixelSubBody)
                                            Spacer()
                                            Text(String(latestQuest.duration)).font(.pixelSubBody)
                                        }
                                        HStack{
                                            Text(latestQuest.goal).font(.pixelBody)
                                            Spacer()
                                        }
                                        HStack{
                                            NavigationLink(destination: QuestsList(skill: skill)) {
                                                Text("See all Quests ->")
                                                    .font(.pixelBody)
                                                    .padding()
                                                    .frame(maxWidth: .infinity)
                                                    .foregroundStyle(SweetieColors.color(for: skill.color))
                                                    .cornerRadius(8)
                                                    .border(SweetieColors.color(for: skill.color))
                                            }
                                            .frame(maxWidth: .infinity)
                                            
                                        }
                                    }
                                }
                            }
                            )
                        }
                        Spacer()
                    }
                }
                .padding()
            }.task {
                if let userId = viewModel.session?.user.id.uuidString {
                    await questsViewModel.fetchQuests(for: userId, skillId: skill.id, count: 1)
                }
            }
        }
    }
}
