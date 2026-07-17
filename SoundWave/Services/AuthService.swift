import Foundation
import FirebaseAuth
import Observation

@Observable
class AuthService {

    var usuarioActual: Usuario?

    init() {
        if let user = Auth.auth().currentUser {
            usuarioActual = Usuario(
                id: user.uid,
                correo: user.email ?? "",
                generoFavorito: ""
            )
        }
    }

    func iniciarSesion(
        email: String,
        password: String,
        completion: @escaping (Error?) -> Void
    ) {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let uid = result?.user.uid {
                self.usuarioActual = Usuario(
                    id: uid,
                    correo: email,
                    generoFavorito: ""
                )
            }
            completion(error)
        }
    }

    func registrarUsuario(
        email: String,
        password: String,
        generoFavorito: String,
        completion: @escaping (Error?) -> Void
    ) {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let uid = result?.user.uid {
                self.usuarioActual = Usuario(
                    id: uid,
                    correo: email,
                    generoFavorito: generoFavorito
                )
            }
            completion(error)
        }
    }

    func cerrarSesion() {
        try? Auth.auth().signOut()
        usuarioActual = nil
    }
}
