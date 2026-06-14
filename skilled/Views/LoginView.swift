//
//  LoginView.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 23/05/2026.
//

import SwiftUI

struct LoginView: View {
    @ObservedObject var viewModel: AuthViewModel
    @State private var email = "test@test.com"
    @State private var password = "1234"
    private let fieldWidth: CGFloat = 320
    
    var body: some View {
        ZStack {
            // Gradient background
            LinearGradient(
                colors: [Color.purple.opacity(0.6), Color.blue.opacity(0.6), Color.green.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Content
            VStack(spacing: 20) {
                // Title (optional)
                Text("Welcome")
                    .font(.pixelTitle)
                    .foregroundStyle(.white.opacity(0.95))
                    .padding(.bottom, 10)
                
                // Email
                PixelTextField(title: "Email", text: $email, color: .clear)
                
                // Password field with liquid glass look
                PixelTextField(title: "Password", text: $password, color: .clear, isSecure: true,)
                
                PixelButton(
                    isEnabled: isFormValid()
                ) {
                    Task { await viewModel.signIn(email: email, password: password) }
                }
                label: {
                    Text("Sign In")
                }
                // Secondary action button (different tint)                        
                PixelButton(
                    variant: .secondary, isEnabled: true,
                ) {withAnimation {
                    viewModel.currentScreen = .signup
                }}
                label: {
                    Text("Create Accont ->")
                }
                Spacer(minLength: 0)
            }
            .padding(40)
            
            // MARK: - Snackbar
            VStack {
                Spacer()
                if let data = viewModel.snackbar {
                    SnackbarView(message: data.message, code: data.code)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                        .padding(.bottom, 20)
                }
            }
            .padding(.horizontal)
            .animation(.snappy, value: viewModel.snackbar != nil)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    withAnimation {
                        viewModel.snackbar = nil
                    }
                }
            }
        }
    }
    
    func isFormValid () -> Bool {
        let emailOK = email.contains("@") && email.contains(".") && email.isEmpty == false
        return emailOK && password.isEmpty == false
    }
    
}

#Preview {
    LoginView(viewModel: AuthViewModel())
}
