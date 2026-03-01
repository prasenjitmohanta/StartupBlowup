import SwiftUI

class FailureViewModel: ObservableObject {
    @Published var currentFailure: StartupFailure
    @Published var hasRevealed = false
    @Published var showCaseStudy = false
    @Published var bubbleScale: CGFloat = 1.0
    @Published var isInflating = false
    @Published var hasPopped = false

    private var usedIndices: Set<Int> = []
    private let failures = FailureData.failures

    init() {
        let index = Int.random(in: 0..<FailureData.failures.count)
        currentFailure = FailureData.failures[index]
        usedIndices.insert(index)
    }

    func nextReason() {
        // Reset state
        withAnimation(.easeOut(duration: 0.3)) {
            hasRevealed = false
            hasPopped = false
            bubbleScale = 1.0
        }

        // If all used, reset
        if usedIndices.count >= failures.count {
            usedIndices.removeAll()
        }

        // Find unused index
        var index: Int
        repeat {
            index = Int.random(in: 0..<failures.count)
        } while usedIndices.contains(index)

        usedIndices.insert(index)

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            self.currentFailure = self.failures[index]
        }
    }

    func startInflating() {
        isInflating = true
        SoundManager.shared.playInflateSound()
        withAnimation(.easeInOut(duration: 1.5)) {
            bubbleScale = 1.4
        }
    }

    func popBubble() {
        guard isInflating else { return }
        isInflating = false

        // Sound + Haptic feedback
        SoundManager.shared.playPopSound()

        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) {
            bubbleScale = 0.0
            hasPopped = true
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            SoundManager.shared.playRevealSound()
            withAnimation(.easeInOut(duration: 0.5)) {
                self.hasRevealed = true
            }
        }
    }

    func cancelInflation() {
        isInflating = false
        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
            bubbleScale = 1.0
        }
    }

    func resetBubble() {
        hasRevealed = false
        hasPopped = false
        isInflating = false
        SoundManager.shared.playWhooshSound()
        withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
            bubbleScale = 1.0
        }
    }
}
