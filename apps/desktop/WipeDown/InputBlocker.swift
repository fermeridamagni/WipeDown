import Foundation
import Cocoa
import ApplicationServices

class InputBlocker: ObservableObject {
    @Published var isTrusted: Bool = false
    @Published var isActive: Bool = false
    
    private var eventTap: CFMachPort?
    private var runLoopSource: CFRunLoopSource?
    
    init() {
        checkPermissions()
    }
    
    func checkPermissions() {
        let trusted = AXIsProcessTrusted()
        DispatchQueue.main.async {
            self.isTrusted = trusted
            if !trusted && self.isActive {
                self.stop()
            }
        }
    }
    
    func requestAccessibilityPermission() {
        let options = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
        let trusted = AXIsProcessTrustedWithOptions(options)
        DispatchQueue.main.async {
            self.isTrusted = trusted
        }
    }
    
    func toggle() {
        if isActive {
            stop()
        } else {
            start()
        }
    }
    
    private func start() {
        guard isTrusted else { return }
        
        // 14 is NX_SYSDEFINED which handles media keys (brightness, volume, etc)
        let eventMask = (1 << CGEventType.keyDown.rawValue) |
                        (1 << CGEventType.keyUp.rawValue) |
                        (1 << CGEventType.flagsChanged.rawValue) |
                        (1 << 14)
        
        eventTap = CGEvent.tapCreate(
            tap: .cgSessionEventTap,
            place: .headInsertEventTap,
            options: .defaultTap,
            eventsOfInterest: CGEventMask(eventMask),
            callback: { (proxy, type, event, refcon) -> Unmanaged<CGEvent>? in
                // We drop the keyboard event by returning nil
                return nil
            },
            userInfo: nil
        )
        
        guard let tap = eventTap else {
            print("Failed to create event tap. Ensure accessibility permissions are fully granted.")
            return
        }
        
        runLoopSource = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, tap, 0)
        CFRunLoopAddSource(CFRunLoopGetCurrent(), runLoopSource, .commonModes)
        CGEvent.tapEnable(tap: tap, enable: true)
        
        DispatchQueue.main.async {
            self.isActive = true
        }
    }
    
    private func stop() {
        if let tap = eventTap {
            CGEvent.tapEnable(tap: tap, enable: false)
            if let source = runLoopSource {
                CFRunLoopRemoveSource(CFRunLoopGetCurrent(), source, .commonModes)
            }
        }
        eventTap = nil
        runLoopSource = nil
        
        DispatchQueue.main.async {
            self.isActive = false
        }
    }
}
