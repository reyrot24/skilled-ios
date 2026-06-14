//
//  SwiftUIView.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 22/05/2026.
//
import SwiftUI
internal import Auth

struct MainView: View {
    @EnvironmentObject var viewModel: AuthViewModel
    @EnvironmentObject var skillsViewModel: SkillsViewModel
    @EnvironmentObject var questsViewModel: QuestsViewModel

    var body: some View {
        TabView {
            NavigationStack {
                Skills()
            }
            .tabItem {
                Label("", systemImage: "pencil")
            }
            
            
            NavigationStack {
                Home()
            }
            .tabItem {
                Label("", systemImage: "house")
            }
            
            NavigationStack {
                Profile()
            }
            .tabItem {
                Label("", systemImage: "person")
            }
            
            NavigationStack {
                Settings()
            }
            .tabItem {
                Label("", systemImage: "gear")
            }
        }.task {            
            if let userId = viewModel.session?.user.id.uuidString {
                print(userId)
                await skillsViewModel.fetchSkills(for: userId)
            }
        }
    }
}
