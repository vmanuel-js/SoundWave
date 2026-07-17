//
//  LoginView.swift
//  SoundWave
//
//  Created by Alumno on 15/07/26.
//
//
//  LoginView.swift
//  MoodTunes
//

import SwiftUI

struct LoginView: View {

    @Environment(AuthService.self) private var authService

    @State private var correo: String = ""
    @State private var password: String = ""

    @State private var estaValidando: Bool = false
    @State private var mostrandoError: Bool = false
    @State private var mensajeError: String = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                VStack(spacing: 8) {
                    Image(systemName: "music.note.list")
                        .font(.system(size: 56))
                        .foregroundStyle(.tint)
                    Text("MoodTunes")
                        .font(.largeTitle.bold())
                    Text("Tu playlist, según tu vibra")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                VStack(spacing: 12) {
                    TextField("Correo electrónico", text: $correo)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)

                    SecureField("Contraseña", text: $password)
                        .textFieldStyle(.roundedBorder)
                }
                .padding(.horizontal)

                Button {
                    ingresar()
                } label: {
                    if estaValidando {
                        ProgressView()
                            .frame(maxWidth: .infinity)
                    } else {
                        Text("Ingresar")
                            .frame(maxWidth: .infinity)
                    }
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)
                .disabled(correo.isEmpty || password.isEmpty || estaValidando)

                NavigationLink("¿No tienes cuenta? Regístrate") {
                    RegistroView()
                }
                .font(.footnote)

                Spacer()
                Spacer()
            }
            .alert("No se pudo iniciar sesión", isPresented: $mostrandoError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(mensajeError)
            }
        }
    }

    private func ingresar() {
        estaValidando = true
        authService.iniciarSesion(email: correo, password: password) { error in
            estaValidando = false
            if let error {
                mensajeError = error.localizedDescription
                mostrandoError = true
            }
        }
    }
}

#Preview {
    LoginView()
        .environment(AuthService())
}
