import SwiftUI

struct OnboardingView: View {
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    @State private var currentPage = 0

    let pages: [OnboardingPage] = [
        OnboardingPage(
            emoji: "🫧",
            title: "Welcome to\nBlow Up",
            subtitle: "The fun way to learn\nwhy startups fail",
            color: Color(red: 0.96, green: 0.72, blue: 0.76)
        ),
        OnboardingPage(
            emoji: "👆",
            title: "Long Press\nto Pop",
            subtitle: "Hold the bubble until it pops\nand discover a failure reason",
            color: Color(red: 0.68, green: 0.85, blue: 0.95)
        ),
        OnboardingPage(
            emoji: "📖",
            title: "Learn from\nReal Failures",
            subtitle: "Read 20 real case studies\nand never make the same mistakes",
            color: Color(red: 0.75, green: 0.92, blue: 0.78)
        ),
    ]

    var body: some View {
        ZStack {
            // Animated background color
            pages[currentPage].color
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.5), value: currentPage)

            WavyBackground(color: pages[currentPage].color.opacity(0.6))
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                // Large emoji
                Text(pages[currentPage].emoji)
                    .font(.system(size: 120))
                    .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
                    .transition(.scale.combined(with: .opacity))
                    .id(currentPage) // Force re-render for transitions

                Spacer()
                    .frame(height: 40)

                // Title
                Text(pages[currentPage].title)
                    .font(.system(size: 38, weight: .heavy, design: .rounded))
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
                    .transition(.slide)
                    .id("title_\(currentPage)")

                Spacer()
                    .frame(height: 16)

                // Subtitle
                Text(pages[currentPage].subtitle)
                    .font(.system(size: 18, weight: .medium, design: .rounded))
                    .foregroundColor(.black.opacity(0.6))
                    .multilineTextAlignment(.center)
                    .transition(.opacity)
                    .id("sub_\(currentPage)")

                Spacer()

                // Page indicator dots
                HStack(spacing: 10) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        Circle()
                            .fill(index == currentPage ? Color.black : Color.black.opacity(0.2))
                            .frame(width: index == currentPage ? 12 : 8,
                                   height: index == currentPage ? 12 : 8)
                            .animation(.spring(response: 0.3), value: currentPage)
                    }
                }
                .padding(.bottom, 30)

                // Button
                Button {
                    SoundManager.shared.playTapFeedback()
                    if currentPage < pages.count - 1 {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                            currentPage += 1
                        }
                    } else {
                        // Done — ask for notification permission & go to app
                        NotificationManager.shared.requestPermission { granted in
                            if granted {
                                NotificationManager.shared.scheduleDailyNotification()
                            }
                            withAnimation(.easeInOut(duration: 0.5)) {
                                hasSeenOnboarding = true
                            }
                        }
                    }
                } label: {
                    Text(currentPage < pages.count - 1 ? "NEXT" : "LET'S GO! 🚀")
                        .font(.system(size: 18, weight: .heavy, design: .rounded))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.black)
                                .shadow(color: .black.opacity(0.2), radius: 10, y: 5)
                        )
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 20)

                // Skip
                if currentPage < pages.count - 1 {
                    Button {
                        withAnimation {
                            hasSeenOnboarding = true
                        }
                    } label: {
                        Text("Skip")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(.black.opacity(0.4))
                    }
                    .padding(.bottom, 30)
                } else {
                    Color.clear.frame(height: 50)
                }
            }
        }
    }
}

struct OnboardingPage {
    let emoji: String
    let title: String
    let subtitle: String
    let color: Color
}

#Preview {
    OnboardingView()
}
