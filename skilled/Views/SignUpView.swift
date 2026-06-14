//
//  SignUpView.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 24/05/2026.
//

import SwiftUI

struct SignUpView: View {
    @ObservedObject var viewModel: AuthViewModel
    
    struct RegisterForm {
        var username = ""
        var name = ""
        var birthDate = Date()
        var email = ""
        var password = ""
        var countryCode = Locale.current.region?.identifier ?? "IT"
        var timezoneIdentifier = TimeZone.current.identifier
    }
    
    func flag(from countryCode: String) -> String {
        countryCode
            .uppercased()
            .unicodeScalars
            .compactMap { scalar in
                UnicodeScalar(127397 + scalar.value)
            }
            .map(String.init)
            .joined()
    }
    
    // Fields
    @State private var form = RegisterForm()
    
    // UI State
    private let fieldWidth: CGFloat = 320
    
    @State private var selectedDate = Date()
    
    var body: some View {
        ZStack {
            // Gradient background to match LoginView
            LinearGradient(
                colors: [Color.purple.opacity(0.5), Color.blue.opacity(0.6), Color.green.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // App Title
                Text("Create Account")
                    .font(.pixelTitle)
                    .padding(.bottom, 10)
                
                createAccountForm
                
                //MARK: - Navigation buttons
                
                //Sign up button
                PixelButton(
                    width: fieldWidth,
                    isLoading: viewModel.isLoading,  isEnabled: isFormValid,
                ) {
//                    Task { await $viewModel.signUp(email: form.email, password: form.password) }
                }
                label: {
                    Text("Sign Up")
                }
                
                
                
                // Secondary action -> Already have an account?
                PixelButton(
                    width: fieldWidth,
                    variant: .secondary,
                    isEnabled: true,
                ) {
                    withAnimation {
                        viewModel.currentScreen = .login
                    }
                }
                label: {
                    Text("Sign In")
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
    
    private var createAccountForm: some View {
        VStack(spacing: 16) {
            // Full name
            PixelTextField(title: "Full name", text: $form.name)
            
            // Username
            PixelTextField(title: "Username", text: $form.username)
            
            // Email
            PixelTextField(title: "Email", text: $form.email)
            
            // Password
            PixelTextField(title: "Password", text: $form.password, isSecure: true)
            
            // Date of birth
            DatePicker(
                "Date of Birth:",
                selection: $form.birthDate,
                in: ...Date(),
                displayedComponents: .date,
            )   .font(.pixelBody)
            
            // Country
            HStack {
                Text("Your Country:")
                Spacer()
                HStack(spacing: 8) {
                    
                    Text(flag(from: form.countryCode))
                    
                    Text(
                        Locale.current.localizedString(
                            forRegionCode: form.countryCode
                        ) ?? form.countryCode
                    )
                }
            }.font(.pixelBody)
            
            // Timezone
            HStack {
                Text("Your Timezone:")
                Spacer()
                Text(form.timezoneIdentifier)
            }.font(.pixelBody)
        }
        .transition(.opacity.combined(with: .move(edge: .trailing)))
    }
    
    // MARK: - Validation
    private var isFormValid: Bool {
        let username = !form.username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        let name = !form.name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        
        let emailOK = form.email.contains("@") && form.email.contains(".")
        let passOK = form.password.count >= 6
        return emailOK && passOK && username && name}
}

#Preview {
    SignUpView(viewModel: AuthViewModel())
}
