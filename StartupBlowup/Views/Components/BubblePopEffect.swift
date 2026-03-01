import SwiftUI
import SpriteKit

class BubblePopScene: SKScene {
    var onAnimationComplete: (() -> Void)?

    override func didMove(to view: SKView) {
        backgroundColor = .clear
        self.view?.allowsTransparency = true

        createBurstEffect()
    }

    func createBurstEffect() {
        let centerX = size.width / 2
        let centerY = size.height / 2

        // Main pink particle burst
        let pinkBurst = createEmitter(
            color: UIColor(red: 0.96, green: 0.68, blue: 0.74, alpha: 1.0),
            particleCount: 40,
            speed: 300,
            lifetime: 1.0,
            scale: 0.3,
            scaleRange: 0.15
        )
        pinkBurst.position = CGPoint(x: centerX, y: centerY)
        addChild(pinkBurst)

        // Secondary lighter particles
        let lightBurst = createEmitter(
            color: UIColor(red: 0.98, green: 0.82, blue: 0.86, alpha: 1.0),
            particleCount: 25,
            speed: 200,
            lifetime: 0.8,
            scale: 0.2,
            scaleRange: 0.1
        )
        lightBurst.position = CGPoint(x: centerX, y: centerY)
        addChild(lightBurst)

        // Sparkle particles
        let sparkleBurst = createEmitter(
            color: UIColor.white,
            particleCount: 15,
            speed: 400,
            lifetime: 0.6,
            scale: 0.1,
            scaleRange: 0.05
        )
        sparkleBurst.position = CGPoint(x: centerX, y: centerY)
        addChild(sparkleBurst)

        // Ring shockwave
        let ring = SKShapeNode(circleOfRadius: 10)
        ring.strokeColor = UIColor(red: 0.96, green: 0.72, blue: 0.76, alpha: 0.8)
        ring.lineWidth = 3
        ring.fillColor = .clear
        ring.position = CGPoint(x: centerX, y: centerY)
        addChild(ring)

        let expandAction = SKAction.scale(to: 15, duration: 0.4)
        let fadeAction = SKAction.fadeOut(withDuration: 0.4)
        let group = SKAction.group([expandAction, fadeAction])
        ring.run(group) {
            ring.removeFromParent()
        }

        // Auto-complete after animation
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) { [weak self] in
            self?.onAnimationComplete?()
        }
    }

    func createEmitter(
        color: UIColor,
        particleCount: Int,
        speed: CGFloat,
        lifetime: CGFloat,
        scale: CGFloat,
        scaleRange: CGFloat
    ) -> SKEmitterNode {
        let emitter = SKEmitterNode()

        // Create a circular texture
        let size = CGSize(width: 20, height: 20)
        let renderer = UIGraphicsImageRenderer(size: size)
        let image = renderer.image { context in
            color.setFill()
            context.cgContext.fillEllipse(in: CGRect(origin: .zero, size: size))
        }
        emitter.particleTexture = SKTexture(image: image)

        emitter.particleBirthRate = CGFloat(particleCount) / 0.1
        emitter.numParticlesToEmit = particleCount
        emitter.particleLifetime = lifetime
        emitter.particleLifetimeRange = lifetime * 0.3

        emitter.particleSpeed = speed
        emitter.particleSpeedRange = speed * 0.5
        emitter.emissionAngleRange = .pi * 2

        emitter.particleScale = scale
        emitter.particleScaleRange = scaleRange
        emitter.particleScaleSpeed = -scale / lifetime

        emitter.particleAlpha = 1.0
        emitter.particleAlphaSpeed = -1.0 / lifetime

        emitter.particleColor = color
        emitter.particleColorBlendFactor = 1.0

        emitter.particleRotation = 0
        emitter.particleRotationRange = .pi * 2

        // Gravity — particles fall slightly
        emitter.yAcceleration = -150

        return emitter
    }
}

struct BubblePopEffect: View {
    let isActive: Bool
    var onComplete: (() -> Void)?

    var body: some View {
        if isActive {
            SpriteView(scene: makeScene(), options: [.allowsTransparency])
                .frame(width: 400, height: 400)
                .allowsHitTesting(false)
        }
    }

    func makeScene() -> BubblePopScene {
        let scene = BubblePopScene(size: CGSize(width: 400, height: 400))
        scene.scaleMode = .resizeFill
        scene.backgroundColor = .clear
        scene.onAnimationComplete = onComplete
        return scene
    }
}

#Preview {
    ZStack {
        Color.gray
        BubblePopEffect(isActive: true)
    }
}
