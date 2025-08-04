import SwiftUI

struct ForYouView: View {
    struct Product: Identifiable {
        let id = UUID()
        let name: String
        let description: String
        let imageName: String
    }

    struct Subcategory: Identifiable {
        let id = UUID()
        let name: String
        let imageName: String
        let products: [Product]
    }

    @State private var selectedSection: String? = nil
    @State private var selectedSubcategory: Subcategory? = nil
    @State private var selectedProduct: Product? = nil

    // Subcategorías para cada sección
    let essentialSubcategories: [Subcategory] = [
        Subcategory(name: "Pan", imageName: "pan", products: [
            Product(name: "Pan Blanco Bimbo", description: "Este producto junto con el 100% de los Esenciales del día, no contienen colores y sabores artificiales", imageName: "blanco"),
            Product(name: "Pan Integral", description: "Este producto es parte de nuestra meta nutrición positiva, cumplimiento de umbrales para sodio, grasas saruradas, trans y azúcar añadido", imageName: "artesano")
        ]),
        Subcategory(name: "Bollería", imageName: "blanco", products: [
            Product(name: "Bollos Bimbo", description: "Este empaque parte de nuestro resultado de hacer todos nuestros empaques reciclables", imageName: "blanco")
        ]),
        Subcategory(name: "Pan Tostado", imageName: "blanco", products: [
            Product(name: "Pan Tostado Clásico", description: "Este producto es parte de nuestra meta nutrición positiva, cumplimiento de umbrales para sodio, grasas saruradas, trans y azúcar añadido.", imageName: "blanco")
        ]),
        Subcategory(name: "English Muffins", imageName: "blanco", products: [
            Product(name: "English Muffin Tradicional", description: "Este producto es parte de nuestra meta nutrición positiva, cumplimiento de umbrales para sodio, grasas saruradas, trans y azúcar añadido.", imageName: "integral")
        ]),
        Subcategory(name: "Bagels", imageName: "blanco", products: [
            Product(name: "Bagel Natural", description:"Este producto es parte de nuestra meta nutrición positiva, cumplimiento de umbrales para sodio, grasas saruradas, trans y azúcar añadido.", imageName: "blanco")
        ]),
        Subcategory(name: "Tortillas", imageName: "blanco", products: [
            Product(name: "Tortilla de Harina", description: "Este producto es parte de nuestra meta nutrición positiva, cumplimiento de umbrales para sodio, grasas saruradas, trans y azúcar añadido.", imageName: "blanco")
        ]),
        Subcategory(name: "Flatbread", imageName: "blanco", products: [
            Product(name: "Flatbread Integral", description: "Este producto es parte de nuestra meta nutrición positiva, cumplimiento de umbrales para sodio, grasas saruradas, trans y azúcar añadido.", imageName: "integral")
        ])
    ]

    let specialSubcategories: [Subcategory] = [
        Subcategory(name: "Pan Dulce", imageName: "blanco", products: [
            Product(name: "Concha", description: "Este empaque parte de nuestro resultado de hacer todos nuestros empaques reciclables", imageName: "blanco")
        ]),
        Subcategory(name: "Pastelitos", imageName: "blanco", products: [
            Product(name: "Gansito", description: "Este empaque parte de nuestro resultado de disminuir el consumo de plástico virgen", imageName: "integral"),
            Product(name: "Pingüinos", description: "Este empaque parte de nuestro resultado de disminuir el consumo de plástico virgen", imageName: "blanco")
        ]),
        Subcategory(name: "Galletas", imageName: "blanco", products: [
            Product(name: "Galletas Choco", description: "Este empaque parte de nuestro resultado de disminuir el consumo de plástico virgen", imageName: "artesano")
        ]),
        Subcategory(name: "Botanas Saladas", imageName: "blanco", products: [
            Product(name: "Totis", description: "Este empaque parte de nuestro resultado de disminuir el consumo de plástico virgen", imageName: "blanco")
        ])
    ]

    let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var currentSubcategories: [Subcategory] {
        if selectedSection == "Esencial del día" {
            return essentialSubcategories
        } else if selectedSection == "Momentos especiales" {
            return specialSubcategories
        }
        return []
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                if let product = selectedProduct {
                    VStack(spacing: 20) {
                        Image(product.imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 150)

                        Text(product.name)
                            .font(.largeTitle.bold())

                        Text(product.description)
                            .font(.body)
                            .multilineTextAlignment(.center)
                            .padding()

                        Button("Volver a productos") {
                            withAnimation(.easeInOut) {
                                selectedProduct = nil
                            }
                        }
                        .padding(.top)
                    }
                    .transition(.opacity)
                } else if let subcategory = selectedSubcategory {
                    VStack(alignment: .leading) {
                        Text("Productos en \(subcategory.name)")
                            .font(.title2.bold())
                            .padding(.bottom, 10)

                        ScrollView {
                            LazyVStack(spacing: 15) {
                                ForEach(subcategory.products) { product in
                                    HStack(spacing: 15) {
                                        Image(product.imageName)
                                            .resizable()
                                            .frame(width: 80, height: 80)
                                            .clipShape(RoundedRectangle(cornerRadius: 10))

                                        VStack(alignment: .leading) {
                                            Text(product.name)
                                                .font(.headline)
                                            Text(product.description)
                                                .font(.subheadline)
                                                .foregroundColor(.secondary)
                                        }

                                        Spacer()
                                    }
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .clipShape(RoundedRectangle(cornerRadius: 15))
                                    .onTapGesture {
                                        withAnimation(.easeInOut) {
                                            selectedProduct = product
                                        }
                                    }
                                }
                            }
                        }

                        Button("Volver a subcategorías") {
                            withAnimation(.easeInOut) {
                                selectedSubcategory = nil
                            }
                        }
                        .padding(.top)
                    }
                    .padding()
                    .transition(.slide)
                } else if let section = selectedSection {
                    VStack(alignment: .leading) {
                        Text("Categorías - \(section)")
                            .font(.title2.bold())
                            .padding(.bottom, 10)

                        ScrollView {
                            LazyVGrid(columns: columns, spacing: 25) {
                                ForEach(currentSubcategories) { sub in
                                    VStack {
                                        Image(sub.imageName)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(height: 120)
                                            .background(Color.gray.opacity(0.1))
                                            .clipShape(RoundedRectangle(cornerRadius: 15))
                                        Text(sub.name)
                                            .font(.headline)
                                            .padding(.top, 5)
                                    }
                                    .frame(maxWidth: .infinity, minHeight: 170)
                                    .padding()
                                    .background(Color.white)
                                    .cornerRadius(20)
                                    .shadow(radius: 4)
                                    .onTapGesture {
                                        withAnimation(.easeInOut) {
                                            selectedSubcategory = sub
                                        }
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }

                        Button("Volver al inicio") {
                            withAnimation(.easeInOut) {
                                selectedSection = nil
                            }
                        }
                        .padding(.top)
                    }
                    .padding(.top)
                    .transition(.slide)
                } else {
                    Text("Para ti")
                        .font(.largeTitle.bold())
                        .padding(.top, 30)

                    ScrollView {
                        VStack(spacing: 30) {
                            Button {
                                withAnimation(.easeInOut) {
                                    selectedSection = "Esencial del día"
                                }
                            } label: {
                                VStack(spacing: 10) {
                                    Image(systemName: "sun.max.fill")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: 150)
                                        .padding(.top, 30)

                                    Text("Esencial del día")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .padding(.bottom, 30)
                                }
                                .frame(maxWidth: .infinity)
                                .background(Color.yellow.opacity(0.3))
                                .clipShape(RoundedRectangle(cornerRadius: 25))
                                .shadow(radius: 6)
                                .padding(.horizontal)
                            }

                            Button {
                                withAnimation(.easeInOut) {
                                    selectedSection = "Momentos especiales"
                                }
                            } label: {
                                VStack(spacing: 10) {
                                    Image(systemName: "sparkles")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: 150)
                                        .padding(.top, 30)

                                    Text("Momentos especiales")
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .padding(.bottom, 30)
                                }
                                .frame(maxWidth: .infinity)
                                .background(Color.pink.opacity(0.3))
                                .clipShape(RoundedRectangle(cornerRadius: 25))
                                .shadow(radius: 6)
                                .padding(.horizontal)
                            }
                        }
                        .padding(.top)
                    }
                    .transition(.opacity)
                }

                Spacer()
            }
            .padding(.top)
        }
    }
}

#Preview {
    ForYouView()
}
