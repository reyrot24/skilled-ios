import SwiftUI
import Supabase
import Combine

enum AuthScreen {
    case login
    case signup
}

@MainActor
class AuthViewModel: ObservableObject {
    @Published var session: Session?
    var isAuthenticated: Bool {
        session != nil
    }
    @Published var snackbar: SnackbarData?
    @Published var currentScreen: AuthScreen = .login
    @Published var isLoading = false
    @Published var profile: User?
    
    // Controlla se esiste una sessione salvata all'avvio dell'app
    func getInitialSession() async {
        do {
            let currentSession = try await supabase.auth.session
            if currentSession.isExpired {
                do {
                    let refreshed = try await supabase.auth.refreshSession()
                    self.session = refreshed
                    await getUserProfile(userId: refreshed.user.id.uuidString)
                } catch {
                    self.session = nil
                    self.profile = nil
                }
            } else {
                self.session = currentSession
                await getUserProfile(userId: currentSession.user.id.uuidString)
            }
        } catch {
            self.session = nil
            self.profile = nil
          
        }
    }
    
    // Sign in Function
    func signIn(email: String, password: String) async {
        do {
            let session = try await supabase.auth.signIn(
                email: email,
                password: password
            )
            self.session = session
            await getUserProfile(userId: session.user.id.uuidString)
        } catch {
            print("LOGIN ERROR:", error)        }
    }
    
    // Get user profile after auth
    func getUserProfile(userId: String) async {
        do {
            let profile: User = try await supabase
                .from("profiles")
                .select()
                .eq("id", value: userId)
                .single()
                .execute()
                .value
            self.profile = profile
        } catch {
            print("QUERY ERROR:", error)
        }
    }
    
    // Logout e cancellazione sessione locale
    func signOut() async {
        do {
            try await supabase.auth.signOut()
            self.session = nil
          
        } catch {
            print("Logout fallito: \(error.localizedDescription)")
        }
    }
}

