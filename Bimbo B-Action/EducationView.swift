import SwiftUI

struct SectionItem: Identifiable {
    let id = UUID()
    let title: String
    let content: String
    let thumbnailImageName: String
    let detailImageName: String
}

struct ShareSheet: UIViewControllerRepresentable {
    var items: [Any]
    var excludedActivityTypes: [UIActivity.ActivityType]? = nil

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: items, applicationActivities: nil)
        controller.excludedActivityTypes = excludedActivityTypes
        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

struct EducationView: View {
    @State private var expandedSection: UUID? = nil
    @State private var selectedImage: String? = nil
    @State private var showShareSheet = false
    @State private var shareText = ""

    let sections: [SectionItem] = [
        SectionItem(
            title: "Microbiota",
            content: "¡Encuentra los mejores tips para tu día a día!.",
            thumbnailImageName: "T",
            detailImageName: "ips"
        ),
        SectionItem(
            title: "Pan Francés",
            content: "¡Encuentra las mejores recetas para una comida deliciosa y saludable!.",
            thumbnailImageName: "r3",
            detailImageName: "rec"
        ),
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Header
                HStack {
                    Text("")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.blue)
                    Spacer()
            
                        
                }
                .padding(.horizontal)
                .padding(.top)

                // Carrusel
                VStack(alignment: .leading, spacing: 10) {
                    Text("Bienvenido a B-Nutrition")
                        .font(.headline)
                        .padding(.horizontal)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            ForEach(sections) { section in
                                VStack {
                                    Image(section.thumbnailImageName)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 150, height: 150)
                                        .cornerRadius(15)
                                        .clipped()
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 15)
                                                .stroke(selectedImage == section.thumbnailImageName ? Color.blue : Color.clear, lineWidth: 3)
                                        )
                                        .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)
                                        .onTapGesture {
                                            withAnimation(.spring()) {
                                                if selectedImage == section.thumbnailImageName {
                                                    selectedImage = nil
                                                    expandedSection = nil
                                                } else {
                                                    selectedImage = section.thumbnailImageName
                                                    expandedSection = section.id
                                                }
                                            }
                                        }

                                    Text(section.title)
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(selectedImage == section.thumbnailImageName ? .blue : .primary)
                                }
                                .frame(width: 160)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 10)
                    }
                }

                // Detalle expandido
                if let expandedId = expandedSection,
                   let section = sections.first(where: { $0.id == expandedId }) {
                    VStack(alignment: .leading, spacing: 15) {
                        HStack {
                            Text(section.title)
                                .font(.title2)
                                .bold()
                                .foregroundColor(.blue)

                            Spacer()

                            Button(action: {
                                withAnimation {
                                    expandedSection = nil
                                    selectedImage = nil
                                }
                            }) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.gray)
                                    .imageScale(.large)
                            }
                        }

                        Image(section.detailImageName)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 200)
                            .cornerRadius(12)
                            .shadow(radius: 5)

                        Text(section.content)
                            .font(.body)
                            .padding(.vertical, 5)

                        // Botón para compartir
                        Button(action: {
                            shareText = "\(section.title): \(section.content)"
                            showShareSheet = true
                        }) {
                            Label("Compartir en redes", systemImage: "square.and.arrow.up")
                                .font(.headline)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }

                        Divider()
                            .padding(.vertical)
                    }
                    .padding()
                    .background(Color(.systemBackground))
                    .cornerRadius(15)
                    .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
                    .padding(.horizontal)
                    .transition(.scale.combined(with: .opacity))
                } else {
                    VStack(spacing: 10) {
                        Image(systemName: "hand.tap.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.blue.opacity(0.5))
                        Text("Selecciona una imagen para ver detalles")
                            .font(.headline)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(40)
                }

                Spacer()
            }
            .padding(.bottom)
        }
        .navigationBarBackButtonHidden(true)
        .background(Color(.systemGroupedBackground).edgesIgnoringSafeArea(.all))
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(
                items: [shareText],
                excludedActivityTypes: [
                    .print,
                    .addToReadingList,
                    .assignToContact,
                    .saveToCameraRoll,
                    .markupAsPDF,
                    .openInIBooks
                ]
            )
        }
    }
}

#Preview {
    EducationView()
}
