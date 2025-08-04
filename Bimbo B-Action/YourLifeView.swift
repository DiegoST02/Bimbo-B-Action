import SwiftUI

struct YourLifeView: View {
    @State private var selectedCategory: String? = "Proyectos Bimbo"
    @State private var totalPoints: Int = 123
    @State private var showAlert = false
    @State private var alertMessage = ""
    @State private var selectedItemDescription: String? = nil

    let categories = ["Proyectos Bimbo", "Programas de voluntariado", "Recompensas"]

    var body: some View {
        VStack(spacing: 0) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(categories, id: \.self) { category in
                        Button(action: {
                            selectedCategory = category
                            selectedItemDescription = nil
                        }) {
                            Text(category)
                                .fontWeight(.medium)
                                .padding(.vertical, 10)
                                .padding(.horizontal, 20)
                                .background(selectedCategory == category ? Color.blue.opacity(0.7) : Color.gray.opacity(0.2))
                                .foregroundColor(.white)
                                .cornerRadius(15)
                        }
                    }
                }.padding()
            }

            Divider()

            ScrollView {
                VStack(spacing: 15) {
                    if let description = selectedItemDescription {
                        Text(description)
                            .font(.body)
                            .foregroundColor(.black)
                            .padding()
                            .background(Color.yellow.opacity(0.2))
                            .cornerRadius(10)
                            .padding(.horizontal)
                    }

                    if selectedCategory == "Proyectos Bimbo" {
                        let proyectos = [
                            ("Buen Vecino", "Fortalece lazos comunitarios cercanos a centros de trabajo, con proyectos educativos, ambientales y de bienestar."),
                            ("Fortalezza", "Apoya el emprendimiento femenino con mentoría, capacitación y redes de apoyo."),
                            ("Campeonas de Sueños", "Fomenta el deporte en niñas de Latinoamérica en alianza con el FC Barcelona."),
                            ("Futbolito Bimbo", "Torneo infantil gratuito que promueve valores, alimentación sana y actividad física."),
                            ("Cocina Inclusiva", "Capacita a personas con discapacidad en competencias culinarias para autoempleo."),
                            ("Inversión Social", "Destina el 1.5% de la utilidad neta a proyectos sociales en educación, salud y medio ambiente.")
                        ]
                        ForEach(proyectos, id: \.0) { (title, desc) in
                            Button(action: {
                                selectedItemDescription = desc
                            }) {
                                InfoRow(title: title, description: desc)
                            }
                        }

                    } else if selectedCategory == "Programas de voluntariado" {
                        let voluntariados = [
                            ("Reforestación urbana", "Plantación de árboles en zonas urbanas para mejorar el ambiente y fomentar espacios verdes."),
                            ("Donación de alimentos", "Distribución de alimentos en comunidades vulnerables."),
                            ("Charlas de nutrición en escuelas", "Educación en salud y alimentación a niños y jóvenes."),
                            ("Voluntariado en comedores comunitarios", "Apoyo en la preparación y entrega de alimentos."),
                            ("Limpieza de espacios públicos", "Acciones de mejora ambiental en comunidades."),
                            ("Mentoría a jóvenes emprendedores", "Apoyo formativo y guía para emprendedores locales.")
                        ]
                        ForEach(voluntariados, id: \.0) { (title, desc) in
                            Button(action: {
                                selectedItemDescription = desc
                            }) {
                                InfoRow(title: title, description: desc)
                            }
                        }

                    } else if selectedCategory == "Recompensas" {
                        let recompensas = [
                            ("Cupón saludable", "5% de descuento en productos integrales", "Apoyas la promoción de salud escolar."),
                            ("Mochila ecológica", nil, "Contribuyes a reducir plásticos en zonas rurales."),
                            ("Termo reutilizable", "10% de descuento", "Fomentas el uso de materiales sustentables."),
                            ("Kit de semillas", nil, "Apoyas huertos comunitarios urbanos."),
                            ("Entrada a evento saludable", "15% de descuento", "Impulsas actividades de bienestar social.")
                        ]
                        Text("Total de puntos: \(totalPoints)")
                            .font(.headline)
                            .foregroundColor(.blue)
                            .padding(.horizontal)

                        ForEach(recompensas.indices, id: \.self) { index in
                            let item = recompensas[index]
                            RewardRow(title: item.0, discount: item.1) {
                                alertMessage = "Has canjeado '\(item.0)'. ¡Gracias por apoyar! \(item.2)"
                                showAlert = true
                            }
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.top, 10)
            }
        }
        .navigationTitle("Para tu vida")
        .alert(isPresented: $showAlert) {
            Alert(title: Text("¡Canje exitoso!"), message: Text(alertMessage), dismissButton: .default(Text("Aceptar")))
        }
    }
}

struct InfoRow: View {
    let title: String
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.headline)
            Text(description)
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

struct RewardRow: View {
    let title: String
    let discount: String?
    var onRedeem: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.headline)
                if let discount = discount {
                    Text(discount)
                        .font(.subheadline)
                        .foregroundColor(.green)
                }
            }
            Spacer()
            Button(action: {
                onRedeem()
            }) {
                Text("Canjear")
                    .font(.subheadline)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 16)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

struct YourLifeView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            YourLifeView()
        }
    }
}
