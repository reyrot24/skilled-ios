//
//  SettingsView.swift
//  example
//
//  Created by Rotaru Vasile Andrei on 22/05/2026.
//

import SwiftUI

struct Settings: View {
    @EnvironmentObject var viewModel: AuthViewModel
    var body: some View {
        VStack {
            Text("Benvenuto nelle impostazioni")
                .font(.largeTitle) // Esempio di modificatore di testo [5]
            
            Button("Scollegati") {
                Task { await viewModel.signOut() }
            }
            .padding()
        }
    }
}
