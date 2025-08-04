import SwiftUI

struct OnboardingView: View {
    @State private var currentPage = 0
    @Binding var showOnboarding: Bool
    
    // Total de slides (ajusta este número si añades o quitas slides)
    private let totalSlides = 3
    
    var body: some View {
        VStack {
            TabView(selection: $currentPage) {
                // Slide 1: Para ti
                OnboardingSlide(
                    imageName: "person.fill",
                    title: "Para ti",
                    description: "Conoce nuestro esfuerzo por ofrecer productos que contribuyan a una alimentación balanceada y accesible para todos",
                    color: Color(hex: "#D16F1F"),
                    isLastSlide: false,
                    currentPage: $currentPage,
                    showOnboarding: $showOnboarding,
                    totalSlides: totalSlides
                )
                .tag(0)
                
                // Slide 2: Para la vida
                OnboardingSlide(
                    imageName: "heart.fill",
                    title: "Para la vida",
                    description: "Eventos e información útil para integrar la convivencia en comunidad.",
                    color: Color(hex: "#7F2A4B"),
                    isLastSlide: false,
                    currentPage: $currentPage,
                    showOnboarding: $showOnboarding,
                    totalSlides: totalSlides
                )
                .tag(1)
                
                // Slide 3: Naturaleza (última slide)
                OnboardingSlide(
                    imageName: "tree.fill",
                    title: "Naturaleza",
                    description: "Descubre las acciones que realizamos y como puedes aportar en el cuidado del ambiente.",
                    color: Color(hex: "#004B2F"),
                    isLastSlide: true,
                    currentPage: $currentPage,
                    showOnboarding: $showOnboarding,
                    totalSlides: totalSlides
                )
                .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .indexViewStyle(.page(backgroundDisplayMode: .always))
        }
    }
}

struct OnboardingSlide: View {
    let imageName: String
    let title: String
    let description: String
    let color: Color
    let isLastSlide: Bool
    @Binding var currentPage: Int
    @Binding var showOnboarding: Bool
    let totalSlides: Int
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            // Icono grande
            Image(systemName: imageName)
                .font(.system(size: 80))
                .foregroundColor(color)
                .padding()
                .background(
                    Circle()
                        .fill(color.opacity(0.2))
                        .frame(width: 150, height: 150)
                )
            
            // Título
            Text(title)
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(color)
            
            // Descripción
            Text(description)
                .font(.body)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
                .foregroundColor(.secondary)
            
            // Indicador de progreso
            Text("\(currentPage + 1)/\(totalSlides)")
                .font(.caption)
                .foregroundColor(.gray)
            
            Spacer()
            
            // Botón principal
            Button(action: {
                if isLastSlide {
                    withAnimation {
                        showOnboarding = false
                    }
                } else {
                    withAnimation {
                        currentPage += 1
                    }
                }
            }) {
                Text(isLastSlide ? "Terminar" : "Siguiente")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(color)
                    .cornerRadius(10)
                    .padding(.horizontal, 40)
            }
            
            // Botón para saltar (no visible en la última slide)
            if !isLastSlide {
                Button(action: {
                    withAnimation {
                        showOnboarding = false
                    }
                }) {
                    Text("Saltar")
                        .font(.subheadline)
                        .foregroundColor(color)
                }
            }
            
            Spacer().frame(height: 20)
        }
    }
}

struct OnboardingView_Previews: PreviewProvider {
    static var previews: some View {
        OnboardingView(showOnboarding: .constant(true))
    }
}
