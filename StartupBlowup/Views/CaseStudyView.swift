import SwiftUI
import SwiftData

struct CaseStudyView: View {
    let failure: StartupFailure
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) private var modelContext
    @Query private var favorites: [FavoriteFailure]

    private var isFavorited: Bool {
        favorites.contains { $0.companyName == failure.companyName }
    }

    var body: some View {
        ZStack {
            // Background
            failure.backgroundColor.opacity(0.15)
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    // Header
                    ZStack {
                        failure.backgroundColor
                            .frame(height: 280)

                        WavyBackground(color: failure.accentColor)
                            .frame(height: 280)

                        VStack(spacing: 16) {
                            Text("💥")
                                .font(.system(size: 60))

                            Text(failure.companyName)
                                .font(.system(size: 42, weight: .heavy, design: .rounded))
                                .foregroundColor(.black)

                            Text(failure.reason)
                                .font(.system(size: 16, weight: .medium, design: .rounded))
                                .foregroundColor(.black.opacity(0.7))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 30)
                        }
                    }

                    // Content sections
                    VStack(alignment: .leading, spacing: 32) {

                        // The Story
                        sectionView(
                            icon: "📖",
                            title: "THE STORY",
                            content: failure.story,
                            accentColor: failure.accentColor
                        )

                        Divider()
                            .padding(.horizontal, 24)

                        // What could make it better
                        sectionView(
                            icon: "💡",
                            title: "WHAT COULD MAKE IT BETTER?",
                            content: failure.improvement,
                            accentColor: failure.accentColor
                        )

                        Divider()
                            .padding(.horizontal, 24)

                        // Overall Advice
                        sectionView(
                            icon: "🎯",
                            title: "OVERALL ADVICE",
                            content: failure.advice,
                            accentColor: failure.accentColor
                        )

                        // Share section
                        VStack(spacing: 16) {
                            Text("Share this lesson")
                                .font(.system(size: 18, weight: .bold, design: .rounded))
                                .foregroundColor(.black)

                            ShareLink(
                                item: "\"\(failure.reason)\" — Learn from \(failure.companyName)'s failure! 💥 #StartupBlowup"
                            ) {
                                HStack {
                                    Image(systemName: "square.and.arrow.up")
                                    Text("Share")
                                }
                                .font(.system(size: 16, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 14)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(failure.accentColor)
                                )
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 8)

                        // Bottom spacer
                        Color.clear.frame(height: 40)
                    }
                    .padding(.top, 32)
                }
            }
            .ignoresSafeArea(edges: .top)

            // Top bar overlay
            VStack {
                HStack {
                    // Back button
                    Button {
                        dismiss()
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 16, weight: .bold))
                            Text("Back")
                                .font(.system(size: 16, weight: .semibold, design: .rounded))
                        }
                        .foregroundColor(.black)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            Capsule()
                                .fill(.ultraThinMaterial)
                                .shadow(color: .black.opacity(0.1), radius: 5, y: 2)
                        )
                    }

                    Spacer()

                    // Bookmark button
                    Button {
                        toggleFavorite()
                    } label: {
                        Image(systemName: isFavorited ? "bookmark.fill" : "bookmark")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(isFavorited ? .orange : .black)
                            .frame(width: 40, height: 40)
                            .background(
                                Circle()
                                    .fill(.ultraThinMaterial)
                                    .shadow(color: .black.opacity(0.1), radius: 5, y: 2)
                            )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 50)

                Spacer()
            }
        }
        .navigationBarHidden(true)
    }

    func sectionView(icon: String, title: String, content: String, accentColor: Color) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                Text(icon)
                    .font(.system(size: 24))

                Text(title)
                    .font(.system(size: 18, weight: .heavy, design: .rounded))
                    .foregroundColor(.black)
            }

            Text(content)
                .font(.system(size: 16, weight: .regular, design: .rounded))
                .foregroundColor(.black.opacity(0.8))
                .lineSpacing(6)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.horizontal, 24)
    }

    func toggleFavorite() {
        SoundManager.shared.playBookmarkSound()

        if isFavorited {
            // Remove
            if let existing = favorites.first(where: { $0.companyName == failure.companyName }) {
                withAnimation(.spring(response: 0.3)) {
                    modelContext.delete(existing)
                }
            }
        } else {
            // Add
            let favorite = FavoriteFailure(companyName: failure.companyName, reason: failure.reason)
            withAnimation(.spring(response: 0.3)) {
                modelContext.insert(favorite)
            }
        }
    }
}

#Preview {
    CaseStudyView(failure: FailureData.failures[0])
        .modelContainer(for: FavoriteFailure.self, inMemory: true)
}
