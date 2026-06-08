import SwiftUI

class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }
}

@main
struct WipeDownApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var inputBlocker = InputBlocker()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(inputBlocker)
                // Minimalist UI: hide title bar and make window full size
                .onAppear {
                    if let window = NSApplication.shared.windows.first {
                        window.titleVisibility = .hidden
                        window.titlebarAppearsTransparent = true
                        window.styleMask.insert(.fullSizeContentView)
                        window.isOpaque = false
                        window.backgroundColor = .clear
                    }
                }
        }
        // Also remove the window background to let the image truly take over
        .windowStyle(.hiddenTitleBar)
    }
}
