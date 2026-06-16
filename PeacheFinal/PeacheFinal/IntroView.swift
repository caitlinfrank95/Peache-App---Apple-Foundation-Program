import SwiftUI
import AVKit
import AVFoundation

struct PlayerView: UIViewRepresentable {
    let player: AVPlayer
    
    func makeUIView(context: Context) -> UIView {
        let view = PlayerUIView(player: player)
        return view
    }
    
    func updateUIView(_ uiView: UIView, context: Context) {}
}

class PlayerUIView: UIView {
    private let playerLayer = AVPlayerLayer()
    
    init(player: AVPlayer) {
        super.init(frame: .zero)
        playerLayer.player = player
        playerLayer.videoGravity = .resizeAspectFill
        layer.addSublayer(playerLayer)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        playerLayer.frame = bounds
    }
}

struct IntroView: View {
    @State private var player: AVPlayer = {
        if let url = Bundle.main.url(forResource: "peach 2", withExtension: "mov") {
                return AVPlayer(url: url)
        }
        return AVPlayer()
    }()
    @State private var videoOpacity = 1.0
    @State private var showVideo = true
    
    var body: some View {
        ZStack {
            // ContentView always underneath
            ContentView()
            
            // Video on top fading out
            if showVideo {
                PlayerView(player: player)
                    .ignoresSafeArea(.all)
                    .opacity(videoOpacity)
            }
        }
        .ignoresSafeArea(.all)
        .onAppear {
            player.play()
            
            // Fallback after 10 seconds
            DispatchQueue.main.asyncAfter(deadline: .now() + 10.0) {
                if showVideo {
                    withAnimation(.easeInOut(duration: 1.0)) {
                        videoOpacity = 0.0
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                        showVideo = false
                    }
                }
            }
            
            NotificationCenter.default.addObserver(
                forName: .AVPlayerItemDidPlayToEndTime,
                object: player.currentItem,
                queue: .main
            ) { _ in
                withAnimation(.easeInOut(duration: 1.0)) {
                    videoOpacity = 0.0
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    showVideo = false
                }
            }
        }
    }
}

#Preview {
    IntroView()
}
