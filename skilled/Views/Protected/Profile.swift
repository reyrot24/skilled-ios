//
//  ProfileView.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 22/05/2026.
//
import SwiftUI

struct Profile: View {
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var skillsViewModel: SkillsViewModel
    
    let dateFormatter = DateFormatter()
    
    let hobbies = [
        "Programming",
        "Guitar",
        "Martial Arts",
        "Reading",
        "Gaming"
    ]
    
    var body: some View {
        ScreenLayout(
            navBar: PixelNavBar(
                config: NavBarConfig(
                    title: "Good evening, \(viewModel.profile?.name ?? "")👋",
                )
            )
        ) {
            ScrollView {
                VStack(spacing: 16) {
                    
                    // MARK: Banner and avatar
                    ZStack(alignment: .center) {
                        if let bannerUrl = viewModel.profile?.profileData.banner,
                           let url = URL(string: bannerUrl) {
                            
                            AsyncImage(url: url) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                            } placeholder: {
                                Rectangle()
                                    .fill(.gray.opacity(0.2))
                            }
                            .frame(height: 180)
                            .clipped()
                        }
                        
                        if let avatar = viewModel.profile?.profileData.avatar,
                           let url = URL(string: avatar) {
                            
                            AsyncImage(url: url) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                            } placeholder: {
                                Rectangle()
                                    .fill(.gray.opacity(0.2))
                            }
                            .frame(width: 110, height: 110)
                            .clipShape(Rectangle())
                            .overlay(
                                Rectangle()
                                    .stroke(.white, lineWidth: 4)
                            )
                            .offset(y: 40)
                            .zIndex(1)
                        }}
                    
                    // MARK: Motivational Phrase
                    Card(content: Text(viewModel.profile?.profileData.motivationalPhrase ?? "")
                        .font(.pixelBody))
                        
                    
                    // MARK: Stats
                    Card(content: HStack {
                        StatItem(
                            title: "Level",
                            value: String(viewModel.profile?.level ?? 0)
                        )
                        
                        Spacer()
                        
                        StatItem(
                            title: "Total XP",
                            value: String(viewModel.profile?.totalXP ?? 0)
                        )
                        
                        Spacer()
                        
                        StatItem(
                            title: "Skills",
                            value: String(skillsViewModel.skills.count)
                        )
                    })
                    
                    // MARK: Bio
                    Card(content: VStack(alignment: .leading, spacing: 8) {
                        Text("Bio")
                            .font(.pixelBody)
                        
                        Text(viewModel.profile?.profileData.bio ?? "")
                            .font(.pixelSubBody).lineSpacing(6)
                    })
                    
                    // MARK: Personal Info
                    Card(content: VStack(alignment: .leading, spacing: 16) {
                        Text("Information")
                            .font(.pixelBody)
                        
                        KeyValueRow(
                            key: "Age",
                            value: String(viewModel.profile?.profileData.age ?? 18)
                        )
                        
                        KeyValueRow(
                            key: "Email",
                            value: viewModel.profile?.email ?? ""
                        )
                        
                        KeyValueRow(
                            key: "Location",
                            value: viewModel.profile?.profileData.location ?? ""
                        )
                        
                        if let date = viewModel.profile?.createdAt {
                            KeyValueRow(
                                key: "Member Since",
                                value: formatSupabaseDate(date, format: .monthYear)
                            )
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Hobbies & Interests")
                                .foregroundStyle(.secondary).font(.pixelBody)
                            HStack{
                                FlowLayout(items: hobbies)
                            }
                        }
                    })
                    
                }
                .padding(.bottom, 40)
                .padding(.horizontal)
            }
        }
    }
}

struct StatItem: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.pixelBody)
            
            Text(title)
                .font(.pixelSubBody)
                .foregroundStyle(.secondary)
        }
    }
}

struct KeyValueRow: View {
    let key: String
    let value: String
    
    var body: some View {
        HStack {
            Text(key)
                .foregroundStyle(.secondary).font(.pixelBody)
            
            Spacer()
            
            Text(value)
                .fontWeight(.medium).font(.pixelBody)
        }
    }
}

struct FlowLayout: View {
    let items: [String]
    
    @State private var totalHeight: CGFloat = .zero
    
    var body: some View {
        GeometryReader { geometry in
            self.generateContent(in: geometry)
        }
        .frame(height: computeHeight())
    }
    
    private func generateContent(in geometry: GeometryProxy) -> some View {
        var width = CGFloat.zero
        var height = CGFloat.zero
        
        return ZStack(alignment: .topLeading, ) {
            ForEach(items, id: \.self) { item in
                Text(item)
                    .font(.pixelSubBody)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color.gray.opacity(0.15))
                    .clipShape(Capsule())
                    .alignmentGuide(.leading, computeValue: { d in
                        if abs(width - d.width) > geometry.size.width {
                            width = 0
                            height -= d.height + 2
                        }
                        let result = width
                        if item == items.last {
                            width = 0 // last item
                        } else {
                            width -= d.width + 2
                        }
                        return result
                    })
                    .alignmentGuide(.top, computeValue: { _ in
                        let result = height
                        if item == items.last {
                            height = 0
                        }
                        return result
                    })
            }
        }
        .background(viewHeightReader($totalHeight))
    }
    
    private func viewHeightReader(_ binding: Binding<CGFloat>) -> some View {
        GeometryReader { geometry in
            Color.clear
                .preference(key: HeightPreferenceKey.self, value: geometry.size.height)
        }
        .onPreferenceChange(HeightPreferenceKey.self) { value in
            binding.wrappedValue = value
        }
    }
    
    private func computeHeight() -> CGFloat {
        totalHeight
    }
    
    private struct HeightPreferenceKey: PreferenceKey {
        static var defaultValue: CGFloat = 0
        static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
            value = max(value, nextValue())
        }
    }
}
