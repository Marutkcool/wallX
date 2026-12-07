
import AppKit
import AVFoundation
import SwiftUI

let app = NSApplication.shared
app.setActivationPolicy(.regular)

let wallpaper = WallpaperWindow()
let controlPanel = ControlPanel()

var videoPlayer: VideoPlayer?

func addWallpaper() {

    let panel = NSOpenPanel()

    panel.title = "Choose a Wallpaper Video"
    panel.allowedContentTypes = [.movie]
    panel.allowsMultipleSelection = false
    panel.canChooseDirectories = false

    panel.begin { response in

        guard response == .OK,
              let videoURL = panel.url else {
            return
        }

        UserDefaults.standard.set(
            videoURL.path,
            forKey: "lastWallpaperPath"
        )

        videoPlayer = VideoPlayer(videoURL: videoURL)

        wallpaper.createWindow(
            player: videoPlayer!.getPlayer()
        )
    }
}

class MacWallAppDelegate: NSObject, NSApplicationDelegate {

    func applicationShouldHandleReopen(
        _ sender: NSApplication,
        hasVisibleWindows flag: Bool
    ) -> Bool {

        controlPanel.show(onAddVideo: {
            addWallpaper()
        })

        NSApp.activate(ignoringOtherApps: true)

        return true
    }
}

let appDelegate = MacWallAppDelegate()
app.delegate = appDelegate

controlPanel.show(onAddVideo: {
    addWallpaper()
})

// Restore the last selected wallpaper
if let savedPath = UserDefaults.standard.string(
    forKey: "lastWallpaperPath"
),
FileManager.default.fileExists(atPath: savedPath) {

    let savedURL = URL(fileURLWithPath: savedPath)

    videoPlayer = VideoPlayer(videoURL: savedURL)

    wallpaper.createWindow(
        player: videoPlayer!.getPlayer()
    )
}

app.run()
