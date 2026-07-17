//
//  RegistroView.swift
//  SoundWave
//
//  Created by Alumno on 15/07/26.
//


import SwiftUI

struct RegistroView: View {

    @Environment(AuthService.self) private var authService

    @State private var correo: String = ""
    @State private var password: String = ""
    @State private var generoFavorito: String = generosMusicalesDisponibles.first ?? ""

    @State private var mostrandoError: Bool = false
    @State private var mensajeError: String = ""

    static let generosMusicalesDisponibles = [
        "Pop", "Rock", "Reggaetón", "Hip-Hop", "Electrónica", "Jazz", "Clásica", "Indie"
    ]
    private var generos: [String] { Self.generosMusicalesDisponibles }

    var body: some View {
        NavigationStack {
            Form {
                Section("Cuenta") {
                    TextField("Correo electrónico", text: $correo)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    SecureField("Contraseña", text: $password)
                }

                Section("Tu sonido favorito 🎧") {
                    Picker("Género musical favorito", selection: $generoFavorito) {
                        ForEach(generos, id: \.self) { genero in
                            Text(genero).tag(genero)
                        }
                    }
                    .pickerStyle(.navigationLink)

                    Text("Usaremos esto para personalizar tu entorno de melómano al iniciar sesión.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }

                Section {
                    Button {
                        registrar()
                    } label: {
                        Label("Crear cuenta", systemImage: "person.badge.plus")
                            .frame(maxWidth: .infinity)
                    }
                    .disabled(correo.isEmpty || password.isEmpty)
                }
            }
            .navigationTitle("Regístrate")
            .alert("No se pudo registrar", isPresented: $mostrandoError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(mensajeError)
            }
        }
    }

    private func registrar() {
        authService.registrarUsuario(email: correo, password: password, generoFavorito: generoFavorito) { error in
            if let error {
                mensajeError = error.localizedDescription
                mostrandoError = true
            }
        }
    }
}

#Preview {
    RegistroView()
        .environment(AuthService())
}
