
import SwiftUI

struct RestorePasswordView: View {
    @State private var email = ""
    @State private var showAlert = false
    @State private var alertMessage = ""

    var body: some View {
        NavigationView {
            ZStack {
                Color(.white)
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    Spacer()

                    // Título e imagen centrados
                    VStack(alignment: .center, spacing: 8) {
                        Text("Restablecer contraseña")
                            .font(.custom("Limelight-Regular", size: 28))
                            .foregroundColor(.black)
                            .multilineTextAlignment(.center)
                            .padding(.bottom, 8)
                        Image("capybaraLauncher")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 200)
                    }
                    .padding(.bottom, 24)

                    // Formulario
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Introduce el correo con el que te registraste")
                            .foregroundColor(.black)
                            .padding(.horizontal, 4)

                        TextField("Correo electrónico", text: $email)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(30)
                            .foregroundColor(.black)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)

                        Button(action: {
                            handleRestorePassword()
                        }) {
                            Text("Restablecer")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .overlay(
                                    RoundedRectangle(cornerRadius: 30)
                                        .stroke(Color.white, lineWidth: 2)
                                )
                                .foregroundColor(.white)
                        }
                        .padding(.top, 8)
                    }
                    .padding()
                    .background(Color(hex: "#9DD3F5"))
                    .cornerRadius(30)
                    .padding(.horizontal)

                    Spacer()
                }
            }
            .alert(isPresented: $showAlert) {
                Alert(title: Text("Atención"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
            }
            .navigationBarBackButtonHidden()
        }
    }

    func handleRestorePassword() {
        if email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            alertMessage = "Por favor, introduce tu correo electrónico."
            showAlert = true
        } else if !isValidEmail(email) {
            alertMessage = "El formato del correo no es válido."
            showAlert = true
        } else {
            alertMessage = "Se ha enviado un correo de recuperación a \(email)."
            showAlert = true
        }
    }

    func isValidEmail(_ email: String) -> Bool {
        let emailRegex = #"^\S+@\S+\.\S+$"#
        return email.range(of: emailRegex, options: .regularExpression) != nil
    }
}

// #Preview
#Preview {
    RestorePasswordView()
}

