
import AppKit
import AVFoundation

class VideoPlayer {

    private let player: AVQueuePlayer
    private var looper: AVPlayerLooper?

    init(videoURL: URL) {

        let item = AVPlayerItem(url: videoURL)

        let queuePlayer = AVQueuePlayer()
        self.player = queuePlayer

        self.looper = AVPlayerLooper(
            player: queuePlayer,
            templateItem: item
        )

        queuePlayer.isMuted = true
    }

    func play() {
        player.play()
    }

    func pause() {
        player.pause()
    }

    func getPlayer() -> AVPlayer {
        return player
    }
}
