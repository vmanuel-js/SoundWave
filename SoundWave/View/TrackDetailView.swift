import SwiftUI

struct TrackDetailView: View {

    let cancion: Cancion

    @Environment(\.openURL) private var openURL
    @State private var mostrandoErrorEnlace: Bool = false
    @State private var mostrandoEdicion: Bool = false

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {

                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.thinMaterial)
                        .frame(width: 240, height: 240)
                    Image(systemName: "music.note")
                        .font(.system(size: 72))
                        .foregroundStyle(.tint)
                }
                .padding(.top, 16)

                VStack(spacing: 4) {
                    Text(cancion.titulo)
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)
                    Text(cancion.artista)
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    if !cancion.album.isEmpty {
                        Text(cancion.album)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }

                Label(cancion.mood, systemImage: "waveform")
                    .font(.subheadline.weight(.medium))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(.tint.opacity(0.15), in: Capsule())

                HStack(spacing: 32) {
                    Image(systemName: "backward.fill")
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 44))
                    Image(systemName: "forward.fill")
                }
                .foregroundStyle(.tint)
                .padding(.vertical, 8)

                Button {
                    abrirEnlace()
                } label: {
                    Label("Abrir en el navegador", systemImage: "safari")
                }
                .buttonStyle(.bordered)

                if !cancion.nota.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Label("Por qué la agregué", systemImage: "text.bubble")
                            .font(.headline)
                        Text(cancion.nota)
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16))
                }
            }
            .padding()
        }
        .navigationTitle("Detalle")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Editar") {
                    mostrandoEdicion = true
                }
            }
        }
        .sheet(isPresented: $mostrandoEdicion) {
            EditTrackSheet(cancion: cancion)
        }
        .alert("No se pudo abrir el enlace", isPresented: $mostrandoErrorEnlace) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("La URL guardada no pudo abrirse en el navegador del teléfono.")
        }
    }

    private func abrirEnlace() {
        guard let url = URL(string: cancion.enlaceURL) else {
            mostrandoErrorEnlace = true
            return
        }
        openURL(url) { exito in
            if !exito {
                mostrandoErrorEnlace = true
            }
        }
    }
}

#Preview {
    NavigationStack {
        TrackDetailView(
            cancion: Cancion(
                usuarioID: "preview-uid",
                titulo: "Blinding Lights",
                artista: "The Weeknd",
                album: "After Hours",
                mood: "Fiesta",
                enlaceURL: "https://open.spotify.com/track/0VjIjW4GlUZAMYd2vXMi3b",
                nota: "La pongo antes de salir, me sube la energía al toque."
            )
        )
    }
}
