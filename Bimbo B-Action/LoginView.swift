import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var isAuthenticated = false
    
    var body: some View {
        Group {
            if isAuthenticated {
                HomeView()
            } else {
                loginContent
            }
        }
    }
    
    private var loginContent: some View {
        ZStack {
            Color(.white)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Parte superior
                VStack(spacing: 8) {
                    Spacer().frame(height: 20)
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 250)
                }
                .frame(maxWidth: .infinity)
                
                // Parte media
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Text("Iniciar sesión")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.black)
                        Spacer()
                        Image("pan")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 50)
                    }
                    
                    // Correo
                    Text("Correo")
                        .foregroundColor(.black)
                    TextField("Correo", text: $email)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(30)
                        .foregroundColor(.black)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                    
                    // Contraseña con ojito
                    Text("Contraseña")
                        .foregroundColor(.black)
                    ZStack(alignment: .trailing) {
                        Group {
                            if showPassword {
                                TextField("Contraseña", text: $password)
                            } else {
                                SecureField("Contraseña", text: $password)
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(30)
                        .foregroundColor(.black)
                        
                        Button(action: {
                            showPassword.toggle()
                        }) {
                            Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                                .foregroundColor(.black)
                                .padding(.trailing, 16)
                        }
                    }
                    
                    // Botón ingresar con validación
                    Button(action: validateLogin) {
                        Text("Ingresar")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .overlay(
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(Color.black, lineWidth: 2)
                            )
                            .foregroundColor(.black)
                    }
                    .padding(.top, 12)
                    
                    // Olvidé contraseña
                    NavigationLink(destination: RestorePasswordView()) {
                        Text("¿Olvidaste tu contraseña?")
                            .foregroundColor(.black)
                            .underline()
                    }
                }
                .padding()
                .background(Color(hex: "#f1ede9")) // Azul claro
                .cornerRadius(30)
                .padding(.horizontal)
            }
        }
        .alert(isPresented: $showAlert) {
            Alert(title: Text("Error"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
        }
    }
    
    private func validateLogin() {
        if email.isEmpty || password.isEmpty {
            alertMessage = "Por favor completa todos los campos."
            showAlert = true
        } else if !isValidEmail(email) {
            alertMessage = "Introduce un correo válido."
            showAlert = true
        } else {
            withAnimation {
                isAuthenticated = true
            }
        }
    }
    
    // Validación simple de email
    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return NSPredicate(format: "SELF MATCHES %@", emailRegEx).evaluate(with: email)
    }
}

extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >> 8) & 0xFF) / 255
        let b = Double(rgb & 0xFF) / 255
        self.init(red: r, green: g, blue: b)
    }
}

#Preview {
    LoginView()
}
