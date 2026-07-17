import Foundation
import SwiftData

enum PlaylistController {

    static func obtenerCancionesUsuario(
        usuarioID: String,
        context: ModelContext
    ) -> [Cancion] {

        let descriptor = FetchDescriptor<Cancion>(
            predicate: #Predicate { cancion in
                cancion.usuarioID == usuarioID
            },
            sortBy: [
                SortDescriptor(\.titulo)
            ]
        )

        return (try? context.fetch(descriptor)) ?? []
    }


    static func agruparPorMood(_ canciones: [Cancion]) -> [(mood: String, tracks: [Cancion])] {
        CategoriaAnimo.allCases.compactMap { categoria in
            let tracks = canciones.filter { $0.mood == categoria.rawValue }
            return tracks.isEmpty ? nil : (categoria.rawValue, tracks)
        }
    }


    static func esURLValida(_ texto: String) -> Bool {
        let patron = #"^https?:\/\/[\w\-]+(\.[\w\-]+)+[\/#?]?.*$"#

        guard let regex = try? NSRegularExpression(
            pattern: patron,
            options: .caseInsensitive
        ) else {
            return false
        }

        let rango = NSRange(
            texto.startIndex..<texto.endIndex,
            in: texto
        )

        return regex.firstMatch(
            in: texto,
            options: [],
            range: rango
        ) != nil
    }


    static func actualizarCancion(
        _ cancion: Cancion,
        titulo: String,
        artista: String,
        album: String,
        mood: String,
        enlaceURL: String,
        nota: String,
        context: ModelContext
    ) throws {

        cancion.titulo = titulo
        cancion.artista = artista
        cancion.album = album
        cancion.mood = mood
        cancion.enlaceURL = enlaceURL
        cancion.nota = nota

        try context.save()
    }


    static func formularioValido(
        titulo: String,
        artista: String,
        enlaceURL: String
    ) -> Bool {

        !titulo.trimmingCharacters(in: .whitespaces).isEmpty &&
        !artista.trimmingCharacters(in: .whitespaces).isEmpty &&
        !enlaceURL.trimmingCharacters(in: .whitespaces).isEmpty
    }
}
