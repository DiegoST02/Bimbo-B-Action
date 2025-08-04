import SwiftUI
struct BimboLoadView: View {
    @State private var isActive = false
    @State private var opacity = 0.0
    var body: some View {
        if isActive {
            RegisterView() //
        } else {
            VStack(spacing: 10) {
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 500, height: 500)
            }
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeIn(duration: 1.0)) {
                    opacity = 1.0
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    withAnimation {
                        isActive = true
                    }
                }
            }
        }
    }
}
#Preview {
    BimboLoadView()
}
