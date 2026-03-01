import SwiftUI

struct BubbleView: View {
    let scale: CGFloat
    let isInflating: Bool

    @State private var shimmerOffset: CGFloat = -0.3

    var body: some View {
        ZStack {
            // Main bubble
            Circle()
                .fill(
                    RadialGradient(
                        gradient: Gradient(colors: [
                            Color(red: 0.98, green: 0.78, blue: 0.82),
                            Color(red: 0.96, green: 0.68, blue: 0.74),
                            Color(red: 0.92, green: 0.58, blue: 0.66),
                        ]),
                        center: .topLeading,
                        startRadius: 20,
                        endRadius: 200
                    )
                )
                .shadow(color: Color(red: 0.90, green: 0.55, blue: 0.62).opacity(0.4), radius: 30, x: 0, y: 15)

            // Shine highlights
            Circle()
                .fill(
                    RadialGradient(
                        gradient: Gradient(colors: [
                            Color.white.opacity(0.6),
                            Color.white.opacity(0.0)
                        ]),
                        center: UnitPoint(x: 0.3, y: 0.25),
                        startRadius: 5,
                        endRadius: 80
                    )
                )
                .scaleEffect(0.85)
                .offset(x: -30, y: -40)

            // Small shine dot
            Circle()
                .fill(Color.white.opacity(0.7))
                .frame(width: 20, height: 20)
                .offset(x: -50, y: -60)
                .blur(radius: 2)

            // Second small shine
            Circle()
                .fill(Color.white.opacity(0.5))
                .frame(width: 12, height: 12)
                .offset(x: -35, y: -75)
                .blur(radius: 1)

            // Text inside bubble
            VStack(spacing: 12) {
                Text("Why will your\nstartup blow up?")
                    .font(.system(size: 32, weight: .heavy, design: .rounded))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .shadow(color: Color.black.opacity(0.1), radius: 2, x: 0, y: 2)

                // Long press indicator
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color.white.opacity(0.8))
                        .frame(width: 8, height: 8)
                        .scaleEffect(isInflating ? 1.5 : 1.0)
                        .animation(.easeInOut(duration: 0.6).repeatForever(), value: isInflating)

                    Text("LONG\nPRESS")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.leading)
                }
                .padding(.top, 8)
            }
            .padding(40)
        }
        .scaleEffect(scale)
    }
}

#Preview {
    BubbleView(scale: 1.0, isInflating: false)
        .frame(width: 300, height: 300)
}
