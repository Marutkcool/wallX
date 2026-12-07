
import SwiftUI
import AppKit

struct ControlPanelView: View {

    let onAddVideo: () -> Void
    @State private var showingAbout = false

    var body: some View {

        ZStack {

            VStack(spacing: 20) {

                Text("wallX")
                    .font(.system(size: 32, weight: .bold))

                Text("Your personal video wallpaper manager")
                    .foregroundColor(.secondary)

                Divider()

                VStack(spacing: 12) {

                    Image(systemName: "play.rectangle.fill")
                        .font(.system(size: 45))
                        .foregroundColor(.blue)

                    Text("Your Wallpaper Library")
                        .font(.headline)

                    Text("Add a video to get started.")
                        .foregroundColor(.secondary)

                    Button(action: onAddVideo) {
                        Label("Add Wallpaper", systemImage: "plus")
                    }
                    .buttonStyle(.borderedProminent)
                }

                Spacer()

                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showingAbout = true
                    }
                } label: {
                    Label("About wallX", systemImage: "info.circle")
                }
                .buttonStyle(.plain)

                Text("wallX • macOS")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(25)

            if showingAbout {

                Color.black.opacity(0.08)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            showingAbout = false
                        }
                    }

                AboutWallXView {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showingAbout = false
                    }
                }
                .background(.regularMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .shadow(radius: 15)
                .padding(20)
                .transition(.opacity.combined(with: .scale))
            }
        }
        .frame(minWidth: 420, minHeight: 360)
        .animation(.easeInOut(duration: 0.2), value: showingAbout)
    }
}

struct AboutWallXView: View {

    let onClose: () -> Void

    var body: some View {

        VStack(spacing: 16) {

            Image(nsImage: NSApplication.shared.applicationIconImage)
                .resizable()
                .frame(width: 88, height: 88)

            Text("wallX")
                .font(.system(size: 28, weight: .bold))

            Text("Video Wallpaper Manager")
                .foregroundColor(.secondary)

            Text("Version 1.0")
                .font(.caption)
                .foregroundColor(.secondary)

            Divider()

            Text("Created by Marut Kumar")
                .font(.headline)

            Text("An independent macOS project built with Swift.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)

            Text("© 2026 Marut Kumar. All rights reserved.")
                .font(.caption)
                .foregroundColor(.secondary)

            Button("Done", action: onClose)
                .buttonStyle(.borderedProminent)
        }
        .padding(25)
        .frame(width: 340)
    }
}

class ControlPanel {

    private var window: NSWindow?

    func show(onAddVideo: @escaping () -> Void) {

        if let window = window {

    if window.isMiniaturized {
        window.deminiaturize(nil)
    }

    window.makeKeyAndOrderFront(nil)
    NSApp.activate(ignoringOtherApps: true)

    return
}

        let hostingView = NSHostingController(
            rootView: ControlPanelView(onAddVideo: onAddVideo)
        )

        let panel = NSWindow(
            contentViewController: hostingView
        )

        panel.title = "wallX Control Panel"

        panel.styleMask = [
            .titled,
            .closable,
            .miniaturizable,
            .resizable
        ]

        panel.setContentSize(NSSize(width: 460, height: 400))
        panel.center()
        panel.isReleasedWhenClosed = false
        panel.makeKeyAndOrderFront(nil)

        window = panel
    }
}
