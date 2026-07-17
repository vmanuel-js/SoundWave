import SwiftUI
import SwiftData

struct PlaylistListView: View {

    @Environment(\.modelContext) private var modelContext
    @Environment(AuthService.self) private var authService

    @State private var canciones: [Cancion] = []
    @State private var mostrandoFormulario: Bool = false
    @State private var mostrandoConfirmacionLogout: Bool = false

    private var cancionesPorMood: [(mood: String, tracks: [Cancion])] {
        PlaylistController.agruparPorMood(canciones)
    }

    var body: some View {
        NavigationStack {
            List {
                if canciones.isEmpty {
                    ContentUnavailableView(
                        "Tu playlist está vacía",
                        systemImage: "music.note",
                        description: Text("Agrega tu primera canción con el botón +")
                    )
                } else {
                    ForEach(cancionesPorMood, id: \.mood) { grupo in
                        Section(grupo.mood) {
                            ForEach(grupo.tracks) { cancion in
                                NavigationLink(value: cancion) {
                                    filaCancion(cancion)
                                }
                                .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                    Button(role: .destructive) {
                                        eliminar(cancion)
                                    } label: {
                                        Label("Quitar", systemImage: "trash")
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Mi MoodTunes")
            .navigationDestination(for: Cancion.self) { cancion in
                TrackDetailView(cancion: cancion)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        mostrandoFormulario = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        mostrandoConfirmacionLogout = true
                    } label: {
                        Image(systemName: "music.note.list")
                    }
                }
            }
            .sheet(isPresented: $mostrandoFormulario, onDismiss: {
                cargarCanciones()
            }) {
                AddTrackSheet()
                    .environment(authService)
            }
            .confirmationDialog(
                "¿Cerrar sesión?",
                isPresented: $mostrandoConfirmacionLogout,
                titleVisibility: .visible
            ) {
                Button("Cerrar sesión", role: .destructive) {
                    authService.cerrarSesion()
                }
                Button("Cancelar", role: .cancel) { }
            }
            .onAppear {
                cargarCanciones()
            }
        }
    }

    private func cargarCanciones() {
        guard let uid = authService.usuarioActual?.id else {
            canciones = []
            return
        }

        canciones = PlaylistController.obtenerCancionesUsuario(
            usuarioID: uid,
            context: modelContext
        )
    }

    @ViewBuilder
    private func filaCancion(_ cancion: Cancion) -> some View {
        HStack(spacing: 12) {
            Image(systemName: "music.note")
                .foregroundStyle(.tint)
            VStack(alignment: .leading) {
                Text(cancion.titulo)
                    .font(.headline)
                Text(cancion.artista)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private func eliminar(_ cancion: Cancion) {
        withAnimation {
            modelContext.delete(cancion)
            cargarCanciones()
        }
    }
}

#Preview {
    PlaylistListView()
        .environment(AuthService())
        .modelContainer(for: Cancion.self, inMemory: true)
}
