import SwiftUI

struct HomeView: View {
    @State private var selectedTab = 0
    @State private var showMenu = false
    @State private var isLoggedIn = true
    @State private var showCamera = false
    @State private var showPhotoTakenAlert = false
    @State private var showPrescriptionImage = false
    @State private var showFullScreenImage = false
    @State private var showQuestions = true
    @State private var showOnboarding = false
    @State private var totalPoints = 123

    var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        return hour < 12 ? "¡Buenos días!" : "¡Buenas tardes!"
    }

    var body: some View {
        Group {
            if isLoggedIn {
                if showQuestions {
                    InitialQuestionsView(showOnboarding: $showOnboarding)
                        .onChange(of: showOnboarding) { newValue in
                            if newValue {
                                showQuestions = false
                            }
                        }
                } else if showOnboarding {
                    OnboardingView(showOnboarding: $showOnboarding)
                } else {
                    mainAppView()
                }
            } else {
                LoginView()
                    .transition(.opacity)
                    .navigationBarBackButtonHidden(true)
            }
        }
    }

    @ViewBuilder
    private func mainAppView() -> some View {
        ZStack(alignment: .leading) {
            VStack(spacing: 0) {
                // Botón de menú superior izquierdo
                HStack {
                    Button(action: {
                        withAnimation(.easeInOut) {
                            showMenu.toggle()
                        }
                    }) {
                        Image(systemName: "line.3.horizontal")
                            .font(.title2)
                            .padding(12)
                            .background(Color.white)
                            .clipShape(Circle())
                            .shadow(radius: 2)
                    }
                    .padding(.leading)

                    Spacer()
                }
                .padding(.top, 40)
                .padding(.bottom, 8)
                .background(Color.white.opacity(0.95))
                .zIndex(3)

                TabView(selection: $selectedTab) {
                    mainContentView()
                        .tabItem {
                            Label("Inicio", systemImage: "bag.fill")
                        }
                        .tag(0)

                    ForYouView()
                        .tabItem {
                            Label("Para ti", systemImage: "sparkles")
                        }
                        .tag(1)

                    YourLifeView()
                        .tabItem {
                            Label("Para tu vida", systemImage: "heart.circle.fill")
                        }
                        .tag(2)

                    NatureView()
                        .tabItem {
                            Label("Naturaleza", systemImage: "leaf.fill")
                        }
                        .tag(3)

                    EducationView()
                        .tabItem {
                            Label("Educativo", systemImage: "person.3.sequence.fill")
                        }
                        .tag(4)
                }
                .offset(x: showMenu ? UIScreen.main.bounds.width * 0.75 : 0)
                .disabled(showMenu)
            }

            MenuView(showMenu: $showMenu) {
                withAnimation {
                    isLoggedIn = false
                    showPrescriptionImage = false
                    showFullScreenImage = false
                }
            }
            .frame(width: UIScreen.main.bounds.width * 0.75)
            .offset(x: showMenu ? 0 : -UIScreen.main.bounds.width * 0.75)
            .zIndex(1)

            if showFullScreenImage {
                ZStack {
                    Color.black.ignoresSafeArea()
                    VStack {
                        HStack {
                            Spacer()
                            Button(action: {
                                withAnimation {
                                    showFullScreenImage = false
                                }
                            }) {
                                Image(systemName: "xmark")
                                    .foregroundColor(.white)
                                    .font(.title)
                                    .padding()
                            }
                        }
                        Spacer()
                        Image("receta")
                            .resizable()
                            .scaledToFit()
                            .gesture(
                                TapGesture()
                                    .onEnded {
                                        withAnimation {
                                            showFullScreenImage = false
                                        }
                                    }
                            )
                        Spacer()
                    }
                }
                .transition(.opacity)
                .zIndex(2)
            }
        }
        .navigationBarBackButtonHidden(true)
    }

    @ViewBuilder
    private func mainContentView() -> some View {
        ScrollView {
            VStack(spacing: 30) {
                HStack {
                    Text(greeting)
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.leading)
                    Spacer()
                    Image("capyabaraLauncher")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                        .padding(.trailing)
                }
                .padding(.top, 20)

                HStack {
                    Text("Total de puntos: \(totalPoints) puntos")
                        .font(.headline)
                        .foregroundColor(.blue)
                        .padding(.horizontal)
                    Spacer()
                }

                RecommendationCard(
                    imageName: "cajaBimbo",
                    title: "Pan Blanco Bimbo",
                    message: "¿Sabías que este producto es 100% libre de sabores y colores artificiales y el empaque lo puedes reciclar?."
                )

                RecommendationCard(
                    imageName: "logoCarrera",
                    title: "Carrera",
                    message: "Esta carrera es parte de otros de los más de 267 proyectos que benefician a personas y comunidades en lugares donde operamos"
                )
            }
            .padding()
        }
    }
}

// MARK: - RecommendationCard
struct RecommendationCard: View {
    let imageName: String
    let title: String
    let message: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 200)
                .clipped()
                .cornerRadius(15)

            Text(title)
                .font(.headline)
                .foregroundColor(.primary)

            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: .gray.opacity(0.2), radius: 10, x: 0, y: 5)
    }
}

// MARK: - MenuView
struct MenuView: View {
    @Binding var showMenu: Bool
    var logoutAction: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Spacer().frame(height: 60)

            HStack {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.blue)

                VStack(alignment: .leading) {
                    Text("Bienvenido").font(.headline)
                    Text("Usuario").font(.subheadline).foregroundColor(.gray)
                }

                Spacer()

                Button(action: {
                    withAnimation(.spring()) {
                        showMenu = false
                    }
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundColor(.gray)
                }
            }
            .padding()

            Divider().padding(.horizontal)

            ScrollView {
                VStack(alignment: .leading, spacing: 15) {
                    MenuButton(icon: "person.fill", text: "Perfil", color: .blue) {
                        showMenu = false
                    }

                    MenuButton(icon: "gearshape.fill", text: "Configuración", color: .gray) {
                        showMenu = false
                    }

                    MenuButton(icon: "info.circle.fill", text: "Acerca de", color: .green) {
                        showMenu = false
                    }

                    MenuButton(icon: "questionmark.circle.fill", text: "Ayuda", color: .orange) {
                        showMenu = false
                    }

                    Divider().padding(.vertical, 10)

                    MenuButton(icon: "arrow.backward.square.fill", text: "Cerrar sesión", color: .red) {
                        showMenu = false
                        logoutAction()
                    }
                }
                .padding(.horizontal)
            }

            Spacer()

            VStack {
                Divider()
                Text("Versión 1.0.0")
                    .font(.caption)
                    .foregroundColor(.gray)
                    .padding(.top, 5)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
        .edgesIgnoringSafeArea(.all)
    }
}

// MARK: - MenuButton
struct MenuButton: View {
    let icon: String
    let text: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 15) {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundColor(color)
                    .frame(width: 30)

                Text(text)
                    .font(.body)
                    .foregroundColor(.primary)

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 15)
            .background(Color.white)
            .cornerRadius(10)
        }
    }
}

#Preview {
    HomeView()
}
