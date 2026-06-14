//
//  ContentView.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 20/05/2026.
//

import SwiftUI
internal import Auth

struct ContentView: View {
    @StateObject private var viewModel = AuthViewModel()
    @StateObject private var skillsViewModel = SkillsViewModel()
    @StateObject private var questsViewModel = QuestsViewModel()
    
    var body: some View {
        ZStack {
            Group {
                if viewModel.isAuthenticated {
                    // All three view models are now injected via environment objects
                    MainView()
                        .environmentObject(skillsViewModel)
                        .environmentObject(viewModel)
                        .environmentObject(questsViewModel)
                } else {
                    switch viewModel.currentScreen {
                    case .login:
                        LoginView(viewModel: viewModel)
                    case .signup:
                        SignUpView(viewModel: viewModel)
                    }
                }
            }
            
            // MARK: - Snackbar
            VStack {
                Spacer()
                if let snackbar = viewModel.snackbar {
                    SnackbarView(
                        message: snackbar.message,
                        code: snackbar.code
                    )
                    .padding(.bottom, 20)
                    .onAppear {
                        DispatchQueue.main.asyncAfter(
                            deadline: .now() + 3
                        ) {
                            withAnimation {
                                viewModel.snackbar = nil
                            }
                        }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .task {
            await viewModel.getInitialSession()            
        }
    }
}
#Preview {
    ContentView()
}
