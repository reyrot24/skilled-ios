//
//  SwiftUIView.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 22/05/2026.
//

import SwiftUI
internal import Auth

struct Home: View {
    @EnvironmentObject var viewModel: AuthViewModel
    // Replace these with your real view model bindings
    @State private var username: String = "Good evening 👋"
    @State private var level: Int = 7
    @State private var currentXP: Int = 320
    @State private var nextLevelXP: Int = 420
    
    @State private var dailyMinutes: Int = 45
    @State private var dailyGoal: Int = 60
    
    @State private var streakDays: Int = 12
    
    var body: some View {
        ScreenLayout(
            navBar: PixelNavBar(
                config: NavBarConfig(
                    title: "Good evening, \(viewModel.profile?.name ?? "")👋",
                )
            )
        ) {
            VStack(alignment: .leading, spacing: 16) {
                
                // Level + XP Card
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Level")
                            .font(.pixelSubtitle)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text("\(viewModel.profile?.level ?? 1)")
                            .font(.pixelSubtitle)
                    }
                    .padding(.bottom, 4)
                    
                    HStack {
                        Text("XP")
                            .font(.pixelBody)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Text("\(currentXP) / \(nextLevelXP)")
                            .font(.pixelBody)
                            .foregroundStyle(.secondary)
                    }
                    
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.white.opacity(0.1))
                            
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.yellow.opacity(0.9))
                                .frame(width: geo.size.width * progress)
                        }
                    }
                    .frame(height: 10)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.secondarySystemBackground))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
                .padding(.horizontal)
                
                // Daily Goal
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Daily Goal")
                            .font(.pixelSubtitle)
                        Spacer()
                        Text("\(dailyMinutes) / \(dailyGoal) min")
                            .font(.pixelBody)
                            .foregroundStyle(.secondary)
                    }
                    
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.white.opacity(0.1))
                            
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.green.opacity(0.9))
                                .frame(width: geo.size.width * dailyProgress)
                        }
                    }
                    .frame(height: 10)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.secondarySystemBackground))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
                .padding(.horizontal)
                
                // Actions
                HStack(spacing: 12) {
                    PixelButton {
                        // Continue Practice action
                    } label: {
                        Text("Continue Practice")
                    }
                    
                    PixelButton(variant: .secondary) {
                        // Start Session action
                    } label: {
                        Text("Start Session")
                    }
                }
                .padding(.horizontal)
                
                // Streak
                HStack {
                    Text("Streak")
                        .font(.pixelSubtitle)
                    Spacer()
                    Text("🔥 \(String((viewModel.profile?.streak ?? 1))) Days")
                        .font(.pixelSubtitle)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.secondarySystemBackground))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
                .padding(.horizontal)

                Spacer()
            }
        }
    }
    
    private var progress: CGFloat {
        guard nextLevelXP > 0 else { return 0 }
        return CGFloat(currentXP) / CGFloat(nextLevelXP)
    }
    
    private var dailyProgress: CGFloat {
        guard dailyGoal > 0 else { return 0 }
        return min(1, CGFloat(dailyMinutes) / CGFloat(dailyGoal))
    }
}
