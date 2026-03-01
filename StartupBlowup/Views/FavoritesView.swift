import SwiftUI
import SwiftData

struct FavoritesView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query(sort: \FavoriteFailure.savedAt, order: .reverse) private var favorites: [FavoriteFailure]

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.96, green: 0.94, blue: 0.90)
                    .ignoresSafeArea()

                if favorites.isEmpty {
                    // Empty state
                    VStack(spacing: 16) {
                        Text("🔖")
                            .font(.system(size: 60))
                        Text("No favorites yet")
                            .font(.system(size: 22, weight: .bold, design: .rounded))
                            .foregroundColor(.black)
                        Text("Tap the bookmark icon on any\ncase study to save it here")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                            .foregroundColor(.black.opacity(0.5))
                            .multilineTextAlignment(.center)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(favorites) { favorite in
                                favoriteCard(favorite)
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                        .padding(.bottom, 30)
                    }
                }
            }
            .navigationTitle("Saved Stories")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.black.opacity(0.3))
                    }
                }
            }
        }
    }

    func favoriteCard(_ favorite: FavoriteFailure) -> some View {
        // Find the full failure data
        let fullFailure = FailureData.failures.first { $0.companyName == favorite.companyName }

        return VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("💥")
                    .font(.system(size: 24))
                Text(favorite.companyName)
                    .font(.system(size: 20, weight: .heavy, design: .rounded))
                    .foregroundColor(.black)
                Spacer()
                Button {
                    SoundManager.shared.playTapFeedback()
                    withAnimation(.spring(response: 0.3)) {
                        modelContext.delete(favorite)
                    }
                } label: {
                    Image(systemName: "bookmark.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.orange)
                }
            }

            Text(favorite.reason)
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundColor(.black.opacity(0.7))
                .lineLimit(2)

            if let failure = fullFailure {
                Text(failure.advice)
                    .font(.system(size: 13, weight: .regular, design: .rounded))
                    .foregroundColor(.black.opacity(0.5))
                    .lineLimit(3)
            }

            HStack {
                Text(favorite.savedAt, style: .date)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundColor(.black.opacity(0.3))
                Spacer()
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.white)
                .shadow(color: .black.opacity(0.06), radius: 8, y: 4)
        )
    }
}

#Preview {
    FavoritesView()
        .modelContainer(for: FavoriteFailure.self, inMemory: true)
}
