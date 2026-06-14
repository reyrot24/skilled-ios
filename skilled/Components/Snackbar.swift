import SwiftUI

struct SnackbarData {
    var message: String
    var code: SnackbarCodes
}

enum SnackbarCodes {
    case success
    case invalidCredentials
    case validation_failed
    case serverError
}

struct SnackbarView: View {
    let message: String
    let code: SnackbarCodes
    
    var color: Color {
        switch code {
        case .success:
            return .green
            
        case .invalidCredentials:
            return .red
            
        case .validation_failed:
            return .orange
            
        case .serverError:
            return .gray
        }
    }
    
    var body: some View {
        Text(message)
            .font(.subheadline)
            .foregroundStyle(.white)
            .padding()
            .background(color.opacity(0.9))
            .glassEffect()
            .clipShape(Capsule())
            .shadow(radius: 10)
            .transition(.move(edge: .bottom).combined(with: .opacity))
    }
}
