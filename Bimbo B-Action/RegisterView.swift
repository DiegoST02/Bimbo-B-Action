import SwiftUI

struct RegisterView: View {
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var shouldNavigate = false
    @State private var selectedCountry = ""
   
    let americanCountries = [
        "Argentina", "Bolivia", "Brasil", "Canadá", "Chile", "Colombia",
        "Costa Rica", "Cuba", "Ecuador", "El Salvador", "Estados Unidos",
        "Guatemala", "Haití", "Honduras", "Jamaica", "México", "Nicaragua",
        "Panamá", "Paraguay", "Perú", "República Dominicana", "Uruguay",
        "Venezuela"
    ]

    var body: some View {
        NavigationView {
            ZStack {
                Color(.white)
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    // Parte superior
                    VStack(spacing: 0) {
                        Spacer().frame(height: 20)
                        Image("logo")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 250)
                    }
                    .frame(maxWidth: .infinity)

                    // Formulario de registro
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Registrar")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.black)
                            Spacer()
                            Image("pan")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 50)
                        }

                        Group {
                            Text("Nombre")
                                .foregroundColor(.black)
                            TextField("Nombre completo", text: $name)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(30)
                                .foregroundColor(.black)
                           
                            Text("País")
                                .foregroundColor(.black)
                            Picker("Selecciona tu país", selection: $selectedCountry) {
                                ForEach(americanCountries, id: \.self) { country in
                                    Text(country).tag(country)
                                }
                            }
                            .pickerStyle(MenuPickerStyle())
                            .padding()
                            .background(Color.white)
                            .cornerRadius(30)
                            .foregroundColor(.black)

                            Text("Correo")
                                .foregroundColor(.black)
                            TextField("Correo", text: $email)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(30)
                                .foregroundColor(.black)
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)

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
                        }

                        // Botón registrar
                        Button(action: {
                            if name.isEmpty || email.isEmpty || password.isEmpty || selectedCountry.isEmpty {
                                alertMessage = "Por favor completa todos los campos."
                                showAlert = true
                            } else if !isValidEmail(email) {
                                alertMessage = "Introduce un correo válido."
                                showAlert = true
                            } else {
                                alertMessage = "Registro exitoso."
                                showAlert = true
                                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                    shouldNavigate = true
                                }
                            }
                        }) {
                            Text("Registrar")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .overlay(
                                    RoundedRectangle(cornerRadius: 30)
                                        .stroke(Color.black, lineWidth: 2)
                                )
                                .foregroundColor(.black)
                        }
                        .padding(.top, 12)

                        // Navegación oculta
                        NavigationLink(destination: HomeView(), isActive: $shouldNavigate) {
                            EmptyView()
                        }

                        HStack {
                            Text("¿Ya tienes una cuenta?")
                                .foregroundColor(.black)
                            NavigationLink(destination: LoginView()) {
                                Text("Inicia sesión")
                                    .foregroundColor(.black).underline()
                            }
                        }
                        .padding(.top, 8)
                    }
                    .padding()
                    .background(Color(hex: "#f1ede9"))
                    .cornerRadius(30)
                    .padding(.horizontal)
                }
            }
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("Registro"),
                    message: Text(alertMessage),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }

    // Validación simple de correo
    func isValidEmail(_ email: String) -> Bool {
        let regex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: email)
    }
}

#Preview {
    RegisterView()
}
