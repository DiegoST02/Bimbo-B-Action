import SwiftUI
import MapKit

struct NatureView: View {
    @State private var selectedCategory: String? = "0 desperdicio de agua"
    @State private var selectedPlace: RecyclingCenter? = nil
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 20.6860, longitude: -103.4450),
        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
    )

    let categories = ["0 desperdicio de agua", "Energía eficiente", "0 desperdicios de empaques"]

    var body: some View {
        VStack(spacing: 0) {
            // Selector de categorías
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(categories, id: \.self) { category in
                        Button(action: {
                            selectedCategory = category
                            selectedPlace = nil
                        }) {
                            Text(category)
                                .fontWeight(.medium)
                                .padding(.vertical, 10)
                                .padding(.horizontal, 20)
                                .background(selectedCategory == category ? Color.green.opacity(0.7) : Color.gray.opacity(0.2))
                                .foregroundColor(.white)
                                .cornerRadius(15)
                        }
                    }
                }
                .padding()
            }

            Divider()

            ScrollView {
                VStack(spacing: 15) {
                    if selectedCategory == "0 desperdicio de agua" || selectedCategory == "Energía eficiente" {
                        ForEach(newsForSelectedCategory, id: \.self) { item in
                            NewsCard(title: item.title, description: item.description)
                        }
                    } else if selectedCategory == "0 desperdicios de empaques" {
                        VStack {
                            Map(coordinateRegion: $region, annotationItems: recyclingCenters) { center in
                                MapAnnotation(coordinate: center.coordinate) {
                                    Button(action: {
                                        selectedPlace = center
                                    }) {
                                        Image(systemName: "leaf.circle.fill")
                                            .font(.title)
                                            .foregroundColor(.green)
                                    }
                                }
                            }
                            .frame(height: 500)
                            .cornerRadius(12)
                            .padding(.horizontal)

                            if let selectedPlace = selectedPlace {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(selectedPlace.name)
                                        .font(.headline)
                                    Text("Dirección: \(selectedPlace.address)")
                                    Text("Teléfono: \(selectedPlace.phone)")
                                    Text("Horario: \(selectedPlace.hours)")
                                }
                                .padding()
                                .background(Color.white)
                                .cornerRadius(12)
                                .shadow(radius: 4)
                                .padding(.horizontal)
                            }
                        }
                    }
                }
                .padding(.top, 10)
            }
        }
        .navigationTitle("Naturaleza")
    }

    var newsForSelectedCategory: [NewsItem] {
        switch selectedCategory {
        case "0 desperdicio de agua":
            return [
                NewsItem(title: "Reuso total del agua tratada", description: "Grupo Bimbo reutiliza el 100% del agua tratada en servicios fuera de procesos desde 2024."),
                NewsItem(title: "Reducción del consumo de agua", description: "Se logró reducir un 7% el consumo de agua por tonelada producida respecto a la línea base 2019."),
                NewsItem(title: "Captación pluvial en escuelas", description: "Instalaron sistemas de captación de lluvia en 44 escuelas con el programa Escuelas de Lluvia."),
                NewsItem(title: "Circularidad en Barcel Lerma", description: "Recuperación del agua del freído de papa y reutilización al 100% en lavado del producto."),
                NewsItem(title: "Donación y reforestación", description: "Donaron 210 m³ de agua tratada y desarrollaron proyectos de reforestación para acuíferos.")
            ]
        case "Energía eficiente":
            return [
                NewsItem(title: "GB Connected Sustentabilidad", description: "Equiparon 264 centros de venta y 28 panaderías con sensores IIoT para monitoreo energético."),
                NewsItem(title: "Infraestructura para movilidad eléctrica", description: "Instalaron estaciones de carga en 16 centros para vehículos eléctricos."),
                NewsItem(title: "97% de energía renovable", description: "Grupo Bimbo alcanzó 97% de operación con energía renovable globalmente en 2024."),
                NewsItem(title: "Proyectos de almacenamiento energético", description: "Instalaron 18 sistemas de baterías de ion-litio para eficiencia energética."),
                NewsItem(title: "Construcción sustentable", description: "Usaron concreto ecológico y tecnologías eficientes en nuevas instalaciones.")
            ]
        default:
            return []
        }
    }

    let recyclingCenters: [RecyclingCenter] = [
        RecyclingCenter(
            name: "Centro de Reciclaje Walmart Zapopan",
            coordinate: CLLocationCoordinate2D(latitude: 20.7045, longitude: -103.4558),
            address: "Av. Patria 123, Zapopan, Jalisco",
            phone: "33 1234 5678",
            hours: "9:00 AM - 6:00 PM"
        ),
        RecyclingCenter(
            name: "Centro Verde La Estancia",
            coordinate: CLLocationCoordinate2D(latitude: 20.6891, longitude: -103.4347),
            address: "Calle Reforma 456, Zapopan, Jalisco",
            phone: "33 8765 4321",
            hours: "8:30 AM - 5:30 PM"
        ),
        RecyclingCenter(
            name: "Recicladora Plaza Galerías",
            coordinate: CLLocationCoordinate2D(latitude: 20.6887, longitude: -103.4412),
            address: "Av. Rafael Sanzio 345, Zapopan",
            phone: "33 2222 3333",
            hours: "10:00 AM - 7:00 PM"
        ),
        RecyclingCenter(
            name: "Ecopunto Universidad",
            coordinate: CLLocationCoordinate2D(latitude: 20.6711, longitude: -103.4195),
            address: "Av. Universidad 105, Zapopan",
            phone: "33 8888 9999",
            hours: "9:00 AM - 5:00 PM"
        ),
        RecyclingCenter(
            name: "Centro de Recolección Andares",
            coordinate: CLLocationCoordinate2D(latitude: 20.7113, longitude: -103.4157),
            address: "Blvd. Puerta de Hierro 567, Zapopan",
            phone: "33 5555 7777",
            hours: "11:00 AM - 6:00 PM"
        )
    ]
}

// MARK: - Reutilizables

struct NewsItem: Hashable {
    let title: String
    let description: String
}

struct RecyclingCenter: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
    let address: String
    let phone: String
    let hours: String
}

struct NewsCard: View {
    let title: String
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.headline)
            Text(description)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
        .padding(.horizontal)
    }
}

#Preview {
    NavigationView {
        NatureView()
    }
}
