import AVFoundation
import UIKit

class SoundManager {
    static let shared = SoundManager()

    private var audioPlayer: AVAudioPlayer?

    private init() {
        // Configure audio session for playback
        try? AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default)
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    // MARK: - Bubble Sounds

    /// Play bubble inflate sound (rising tone)
    func playInflateSound() {
        AudioServicesPlaySystemSound(1103) // Tink
    }

    /// Play bubble pop sound (sharp burst)
    func playPopSound() {
        AudioServicesPlaySystemSound(1104) // Pop sound
        // Add extra haptic punch
        let generator = UIImpactFeedbackGenerator(style: .heavy)
        generator.impactOccurred(intensity: 1.0)
    }

    /// Play whoosh transition sound
    func playWhooshSound() {
        AudioServicesPlaySystemSound(1001) // Swoosh
    }

    /// Play success/reveal sound
    func playRevealSound() {
        AudioServicesPlaySystemSound(1025) // Alert tone
    }

    /// Play bookmark sound
    func playBookmarkSound() {
        AudioServicesPlaySystemSound(1057) // Subtle tap
    }

    /// Play button tap feedback
    func playTapFeedback() {
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
    }

    /// Play notification scheduled confirmation
    func playNotificationConfirm() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
    }
}
