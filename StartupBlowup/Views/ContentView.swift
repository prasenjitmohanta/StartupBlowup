import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = FailureViewModel()
    @State private var showFavorites = false

    var body: some View {
        NavigationStack {
            ZStack {
                if viewModel.hasRevealed {
                    FailureRevealView(viewModel: viewModel)
                        .transition(.opacity)
                } else {
                    BubbleHomeView(viewModel: viewModel)
                        .transition(.opacity)
                }

                // Favorites button (top right on home screen)
                if !viewModel.hasRevealed {
                    VStack {
                        HStack {
                            Spacer()
                            Button {
                                SoundManager.shared.playTapFeedback()
                                showFavorites = true
                            } label: {
                                Image(systemName: "bookmark.fill")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(.black.opacity(0.6))
                                    .frame(width: 40, height: 40)
                                    .background(
                                        Circle()
                                            .fill(.ultraThinMaterial)
                                            .shadow(color: .black.opacity(0.1), radius: 3, y: 2)
                                    )
                            }
                            .padding(.trailing, 24)
                            .padding(.top, 16)
                        }
                        Spacer()
                    }
                }
            }
            .animation(.easeInOut(duration: 0.4), value: viewModel.hasRevealed)
            .fullScreenCover(isPresented: $viewModel.showCaseStudy) {
                CaseStudyView(failure: viewModel.currentFailure)
            }
            .sheet(isPresented: $showFavorites) {
                FavoritesView()
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: FavoriteFailure.self, inMemory: true)
}
