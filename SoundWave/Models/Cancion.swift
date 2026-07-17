//
//  Cancion.swift
//  SoundWave
//
//  Created by Alumno on 15/07/26.
//
//
//  Cancion.swift
//  MoodTunes
//


import Foundation
import SwiftData

@Model
final class Cancion {
    var id: UUID
    var usuarioID: String
    var titulo: String
    var artista: String
    var album: String
    var mood: String
    var enlaceURL: String
    var nota: String

    init(
        id: UUID = UUID(),
        usuarioID: String,
        titulo: String,
        artista: String,
        album: String,
        mood: String,
        enlaceURL: String,
        nota: String = ""
    ) {
        self.id = id
        self.usuarioID = usuarioID
        self.titulo = titulo
        self.artista = artista
        self.album = album
        self.mood = mood
        self.enlaceURL = enlaceURL
        self.nota = nota
    }
}
