import SwiftUI
import SwiftData

struct EditTrackSheet: View {

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    let cancion: Cancion

    @State private var titulo: String
    @State private var artista: String
    @State private var album: String
    @State private var mood: CategoriaAnimo
    @State private var enlaceURL: String
    @State private var notaAlumno: String
    @State private var mostrandoErrorURL: Bool = false

    init(cancion: Cancion) {
        self.cancion = cancion
        _titulo     = State(initialValue: cancion.titulo)
        _artista    = State(initialValue: cancion.artista)
        _album      = State(initialValue: cancion.album)
        _mood       = State(initialValue: CategoriaAnimo(rawValue: cancion.mood) ?? .estudiar)
        _enlaceURL  = State(initialValue: cancion.enlaceURL)
        _notaAlumno = State(initialValue: cancion.nota)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Datos de la canción") {
                    TextField("Título", text: $titulo)
                    TextField("Artista", text: $artista)
                    TextField("Álbum (opcional)", text: $album)
                }

                Section("Estado de ánimo") {
                    Picker("Mood", selection: $mood) {
                        ForEach(CategoriaAnimo.allCases) { categoria in
                            Text(categoria.rawValue).tag(categoria)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Enlace") {
                    TextField("https://...", text: $enlaceURL)
                        .keyboardType(.URL)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    if mostrandoErrorURL {
                        Text("El enlace no tiene un formato de URL válido.")
                            .font(.footnote)
                            .foregroundStyle(.red)
                    }
                }

                Section("¿Por qué la agregaste? ") {
                    TextEditor(text: $notaAlumno)
                        .frame(minHeight: 80)
                }
            }
            .navigationTitle("Editar canción")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") { guardar() }
                        .disabled(
                            !PlaylistController.formularioValido(
                                titulo: titulo,
                                artista: artista,
                                enlaceURL: enlaceURL
                            )
                        )
                }
            }
        }
    }

    private func guardar() {
        guard PlaylistController.esURLValida(enlaceURL) else {
            mostrandoErrorURL = true
            return
        }
        mostrandoErrorURL = false

        do {
            try PlaylistController.actualizarCancion(
                cancion,
                titulo: titulo,
                artista: artista,
                album: album,
                mood: mood.rawValue,
                enlaceURL: enlaceURL,
                nota: notaAlumno,
                context: modelContext
            )
        } catch {
            print("Error al actualizar: \(error)")
        }

        dismiss()
    }
}

#Preview {
    EditTrackSheet(
        cancion: Cancion(
            usuarioID: "preview-uid",
            titulo: "Blinding Lights",
            artista: "The Weeknd",
            album: "After Hours",
            mood: "Fiesta",
            enlaceURL: "https://open.spotify.com/track/0VjIjW4GlUZAMYd2vXMi3b",
            nota: "La pongo antes de salir."
        )
    )
    .modelContainer(for: Cancion.self, inMemory: true)
}
