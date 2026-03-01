import SwiftUI

struct FailureRevealView: View {
    @ObservedObject var viewModel: FailureViewModel
    @State private var textOpacity: Double = 0
    @State private var buttonsOpacity: Double = 0
    @State private var characterOffset: CGFloat = 100

    var body: some View {
        ZStack {
            // Colored background
            viewModel.currentFailure.backgroundColor
                .ignoresSafeArea()

            // Wavy lines
            WavyBackground(color: viewModel.currentFailure.accentColor)
                .ignoresSafeArea()

            VStack {
                // Top bar
                HStack {
                    // Logo
                    VStack(alignment: .leading, spacing: 2) {
                        Text("BLOW")
                            .font(.system(size: 18, weight: .black, design: .rounded))
                        Text("UP")
                            .font(.system(size: 18, weight: .black, design: .rounded))
                    }
                    .foregroundColor(.black)

                    Spacer()

                    // Social buttons
                    HStack(spacing: 12) {
                        socialButton(systemName: "square.and.arrow.up")
                    }

                    Spacer()

                    // Tell Your Story
                    Button(action: {}) {
                        Text("TELL YOUR STORY")
                            .font(.system(size: 11, weight: .bold, design: .rounded))
                            .foregroundColor(.black)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 4)
                                    .fill(Color.white)
                                    .shadow(color: .black.opacity(0.1), radius: 3, y: 2)
                            )
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 8)

                Spacer()

                // Main reason text
                Text(viewModel.currentFailure.reason)
                    .font(.system(size: 36, weight: .heavy, design: .rounded))
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                    .opacity(textOpacity)

                Spacer()

                // Buttons
                VStack(spacing: 16) {
                    // Read the real case button
                    Button {
                        viewModel.showCaseStudy = true
                    } label: {
                        Text("READ THE REAL CASE")
                            .font(.system(size: 16, weight: .heavy, design: .rounded))
                            .foregroundColor(.black)
                            .frame(maxWidth: 280)
                            .padding(.vertical, 16)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color(red: 0.78, green: 0.90, blue: 0.35))
                                    .shadow(color: .black.opacity(0.15), radius: 5, y: 3)
                            )
                    }

                    // Another reason
                    Button {
                        viewModel.resetBubble()
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                            viewModel.nextReason()
                            // Reset animation states
                            textOpacity = 0
                            buttonsOpacity = 0
                            characterOffset = 100
                        }
                    } label: {
                        Text("ANOTHER REASON >>")
                            .font(.system(size: 14, weight: .bold, design: .rounded))
                            .foregroundColor(.black)
                            .underline()
                    }
                }
                .opacity(buttonsOpacity)
                .padding(.bottom, 16)

                // Footer CTA
                HStack(spacing: 4) {
                    Text("A fun app by")
                        .font(.system(size: 12, design: .rounded))
                        .foregroundColor(.black.opacity(0.5))
                    Text("HollyfknWood")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundColor(.black.opacity(0.7))
                }
                .padding(.bottom, 20)
            }

            // Character illustration (emoji-based)
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Text("😱")
                        .font(.system(size: 100))
                        .offset(x: 10, y: characterOffset)
                        .opacity(buttonsOpacity)
                }
            }
            .padding(.trailing, 10)
            .padding(.bottom, 80)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.6).delay(0.1)) {
                textOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.5).delay(0.4)) {
                buttonsOpacity = 1.0
            }
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7).delay(0.3)) {
                characterOffset = 0
            }
        }
    }

    func socialButton(systemName: String) -> some View {
        Button {
            shareContent()
        } label: {
            Image(systemName: systemName)
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(.white)
                .frame(width: 38, height: 38)
                .background(
                    Circle()
                        .fill(Color.blue)
                        .shadow(color: .black.opacity(0.15), radius: 3, y: 2)
                )
        }
    }

    func shareContent() {
        let text = "\"\(viewModel.currentFailure.reason)\" — Learn from \(viewModel.currentFailure.companyName)'s failure! 💥 #StartupBlowup"
        let activityVC = UIActivityViewController(activityItems: [text], applicationActivities: nil)

        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let rootVC = windowScene.windows.first?.rootViewController {
            rootVC.present(activityVC, animated: true)
        }
    }
}

#Preview {
    FailureRevealView(viewModel: {
        let vm = FailureViewModel()
        vm.hasRevealed = true
        return vm
    }())
}
