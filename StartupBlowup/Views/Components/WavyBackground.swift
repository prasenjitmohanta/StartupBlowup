import SwiftUI

struct WavyBackground: View {
    let color: Color
    @State private var phase: CGFloat = 0

    var body: some View {
        Canvas { context, size in
            // Draw multiple wavy lines
            for i in 0..<6 {
                let offset = CGFloat(i) * 120 + 50
                var path = Path()
                path.move(to: CGPoint(x: -20, y: offset))

                for x in stride(from: -20, to: size.width + 20, by: 5) {
                    let y = offset + sin((x / 60) + phase + CGFloat(i) * 1.2) * 25
                    path.addLine(to: CGPoint(x: x, y: y))
                }

                context.stroke(
                    path,
                    with: .color(color.opacity(0.3)),
                    lineWidth: 2.5
                )
            }
        }
        .onAppear {
            withAnimation(.linear(duration: 4).repeatForever(autoreverses: false)) {
                phase = .pi * 2
            }
        }
    }
}

#Preview {
    WavyBackground(color: .pink)
        .frame(height: 400)
        .background(Color.pink.opacity(0.2))
}
