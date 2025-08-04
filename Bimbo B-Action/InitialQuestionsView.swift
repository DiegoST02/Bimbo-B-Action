import SwiftUI

struct InitialQuestionsView: View {
    @Binding var showOnboarding: Bool
    
    // Opciones para las preguntas
    let bimboProducts = [
        "Pan Blanco Bimbo",
        "Pan Integral Bimbo",
        "Donas Bimbo",
        "Mantecadas Bimbo",
        "Nito Bimbo",
        "Roles de Canela Bimbo",
        "Pay de Queso Bimbo",
        "Gansito Bimbo",
        "Submarinos Bimbo",
        "Choco Roles Bimbo"
    ]
    
    let activities = [
        "Jugar fútbol",
        "Correr",
        "Leer",
        "Ver películas",
        "Cocinar"
    ]
    
    let companions = [
        "Familia",
        "Amigos",
        "Pareja",
        "Solo/a",
        "Compañeros de trabajo"
    ]
    
    // Estados para las selecciones
    @State private var selectedProduct: String = ""
    @State private var selectedActivity: String = ""
    @State private var selectedCompanion: String = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 30) {
            Text("Cuéntanos sobre ti")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 40)
            
            // Pregunta 1
            VStack(alignment: .leading, spacing: 8) {
                Text("1. ¿Hay algún producto Bimbo que siempre tengas en casa?")
                    .font(.headline)
                
                Picker("Selecciona un producto", selection: $selectedProduct) {
                    ForEach(bimboProducts, id: \.self) { product in
                        Text(product).tag(product)
                    }
                }
                .pickerStyle(MenuPickerStyle())
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            }
            
            // Pregunta 2
            VStack(alignment: .leading, spacing: 8) {
                Text("2. ¿Cuál es la actividad que disfrutas realizar?")
                    .font(.headline)
                
                Picker("Selecciona una actividad", selection: $selectedActivity) {
                    ForEach(activities, id: \.self) { activity in
                        Text(activity).tag(activity)
                    }
                }
                .pickerStyle(MenuPickerStyle())
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            }
            
            // Pregunta 3
            VStack(alignment: .leading, spacing: 8) {
                Text("3. ¿Con quién disfrutas más compartir una comida?")
                    .font(.headline)
                
                Picker("Selecciona una opción", selection: $selectedCompanion) {
                    ForEach(companions, id: \.self) { companion in
                        Text(companion).tag(companion)
                    }
                }
                .pickerStyle(MenuPickerStyle())
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            }
            
            Spacer()
            
            Button(action: {
                // Guardar las respuestas (aquí puedes implementar tu lógica para guardar)
                saveAnswers()
                // Continuar al onboarding
                withAnimation {
                    showOnboarding = true
                }
            }) {
                Text("Continuar")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(areAllQuestionsAnswered() ? Color.blue : Color.gray)
                    .cornerRadius(10)
            }
            .disabled(!areAllQuestionsAnswered())
            .padding(.bottom, 40)
        }
        .padding(.horizontal)
        .transition(.opacity)
    }
    
    private func areAllQuestionsAnswered() -> Bool {
        return !selectedProduct.isEmpty && !selectedActivity.isEmpty && !selectedCompanion.isEmpty
    }
    
    private func saveAnswers() {
        // Aquí puedes implementar la lógica para guardar las respuestas
        // Por ejemplo, usando UserDefaults o enviándolas a un servidor
        UserDefaults.standard.set(selectedProduct, forKey: "userSelectedProduct")
        UserDefaults.standard.set(selectedActivity, forKey: "userSelectedActivity")
        UserDefaults.standard.set(selectedCompanion, forKey: "userSelectedCompanion")
        
        print("Respuestas guardadas:")
        print("Producto: \(selectedProduct)")
        print("Actividad: \(selectedActivity)")
        print("Compañía: \(selectedCompanion)")
    }
}

struct QuestionsView_Previews: PreviewProvider {
    static var previews: some View {
        InitialQuestionsView(showOnboarding: .constant(false))
    }
}
