
import AppKit
import AVFoundation
import AVKit

class WallpaperWindow {

    private var window: NSWindow?
    private var playerView: AVPlayerView?

    func createWindow(player: AVPlayer) {

        let screen = NSScreen.main ?? NSScreen.screens[0]
        let frame = screen.frame

        let wallpaperWindow = NSWindow(
            contentRect: frame,
            styleMask: .borderless,
            backing: .buffered,
            defer: false
        )

        wallpaperWindow.level = NSWindow.Level(
            rawValue: Int(CGWindowLevelForKey(.desktopWindow))
        )

        wallpaperWindow.isOpaque = false
        wallpaperWindow.backgroundColor = .black
        wallpaperWindow.ignoresMouseEvents = true
        wallpaperWindow.collectionBehavior = [.canJoinAllSpaces, .stationary]

        let videoView = AVPlayerView(frame: frame)
        videoView.player = player
        videoView.videoGravity = .resizeAspectFill

        wallpaperWindow.contentView = videoView
        wallpaperWindow.orderBack(nil)

        window = wallpaperWindow
        playerView = videoView

        player.play()
    }
}
