//
//  AddTrackSheet.swift
//  SoundWave
//
//  Created by Alumno on 15/07/26.
//

//
//  AddTrackSheet.swift
//  MoodTunes


import SwiftUI
import SwiftData

struct AddTrackSheet: View {

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Environment(AuthService.self) private var authService

    @State private var titulo: String = ""
    @State private var artista: String = ""
    @State private var album: String = ""
    @State private var mood: CategoriaAnimo = .estudiar
    @State private var enlaceURL: String = ""
    @State private var notaAlumno: String = ""

    @State private var mostrandoErrorURL: Bool = false

    private var formularioValido: Bool {
        !titulo.trimmingCharacters(in: .whitespaces).isEmpty &&
        !artista.trimmingCharacters(in: .whitespaces).isEmpty &&
        !enlaceURL.trimmingCharacters(in: .whitespaces).isEmpty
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

                Section("¿Por qué la agregaste? 📝") {
                    TextEditor(text: $notaAlumno)
                        .frame(minHeight: 80)
                }
            }
            .navigationTitle("Nueva canción")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Guardar") { guardar() }
                        .disabled(!formularioValido)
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

        let nuevaCancion = Cancion(
            usuarioID: authService.usuarioActual?.id ?? "",
            titulo: titulo,
            artista: artista,
            album: album,
            mood: mood.rawValue,
            enlaceURL: enlaceURL,
            nota: notaAlumno
        )

        modelContext.insert(nuevaCancion)
        dismiss()
    }
}

#Preview {
    let authService = AuthService()

        return AddTrackSheet()
            .environment(authService)
            .modelContainer(for: Cancion.self, inMemory: true)
}
