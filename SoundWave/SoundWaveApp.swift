import SwiftUI
import FirebaseCore
import SwiftData

@main
struct SoundWaveApp: App {

    @State private var authService: AuthService

    init() {
        FirebaseApp.configure()
        _authService = State(initialValue: AuthService())
    }

    var body: some Scene {
        WindowGroup {
            Group {
                if authService.usuarioActual != nil {
                    PlaylistListView()
                } else {
                    LoginView()
                }
            }
            .environment(authService)
        }
        .modelContainer(for: Cancion.self)
    }
}
