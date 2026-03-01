import SwiftUI

struct BubbleHomeView: View {
    @ObservedObject var viewModel: FailureViewModel

    var body: some View {
        ZStack {
            // Background
            Color(red: 0.96, green: 0.94, blue: 0.90)
                .ignoresSafeArea()

            // Bubble
            BubbleView(
                scale: viewModel.bubbleScale,
                isInflating: viewModel.isInflating
            )
            .frame(width: 320, height: 320)
            .gesture(
                LongPressGesture(minimumDuration: 1.5)
                    .onChanged { _ in
                        viewModel.startInflating()
                    }
                    .onEnded { _ in
                        viewModel.popBubble()
                    }
            )
            .simultaneousGesture(
                DragGesture(minimumDistance: 0)
                    .onEnded { _ in
                        if viewModel.isInflating && !viewModel.hasPopped {
                            viewModel.cancelInflation()
                        }
                    }
            )

            // SpriteKit particle burst on pop
            if viewModel.hasPopped {
                BubblePopEffect(isActive: true)
                    .allowsHitTesting(false)
            }

            // Logo at top
            VStack {
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("BLOW")
                            .font(.system(size: 20, weight: .black, design: .rounded))
                        Text("UP")
                            .font(.system(size: 20, weight: .black, design: .rounded))
                    }
                    .foregroundColor(.black)
                    .padding(.leading, 24)
                    .padding(.top, 12)

                    Spacer()
                }
                Spacer()
            }
        }
    }
}

#Preview {
    BubbleHomeView(viewModel: FailureViewModel())
}
