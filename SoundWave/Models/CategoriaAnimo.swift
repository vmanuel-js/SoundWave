//
//  CategoriaAnimo.swift
//  SoundWave
//
//  Created by Alumno on 15/07/26.
//

//
//  CategoriaAnimo.swift
//  MoodTunes
//

import Foundation

enum CategoriaAnimo: String, CaseIterable, Identifiable, Codable {
    case paraEntrenar = "Para entrenar"
    case estudiar = "Estudiar"
    case fiesta = "Fiesta"
    case chill = "Chill"

    var id: String { rawValue }
}
