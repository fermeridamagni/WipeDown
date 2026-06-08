import SwiftUI

struct ContentView: View {
    @EnvironmentObject var inputBlocker: InputBlocker
    @AppStorage("hasSeenIntro") private var hasSeenIntro: Bool = false
    
    var body: some View {
        ZStack {
            // Background Image
            Image("WipeDownBackground")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .edgesIgnoringSafeArea(.all)
            
            // Background Dimming when active
            Color.black
                .opacity(inputBlocker.isActive ? 0.3 : 0.0)
                .edgesIgnoringSafeArea(.all)
                .animation(.easeInOut(duration: 0.5), value: inputBlocker.isActive)
            
            // Overlay and Content
            VStack {
                if !hasSeenIntro {
                    // Step 1: Introduction
                    VStack(spacing: 24) {
                        Image(systemName: "sparkles")
                            .font(.system(size: 64))
                            .foregroundColor(.white.opacity(0.9))
                        
                        Text("Welcome to WipeDown")
                            .font(.system(size: 26, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Text("The easiest way to safely clean your keyboard without accidentally typing or triggering shortcuts.")
                            .multilineTextAlignment(.center)
                            .font(.system(size: 15))
                            .foregroundColor(.white.opacity(0.7))
                            .padding(.horizontal, 40)
                            .lineSpacing(4)
                        
                        Button(action: {
                            withAnimation {
                                hasSeenIntro = true
                            }
                        }) {
                            Text("Get Started")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.black)
                                .padding(.horizontal, 28)
                                .padding(.vertical, 14)
                                .background(Color.white)
                                .cornerRadius(10)
                        }
                        .buttonStyle(.plain)
                        .padding(.top, 10)
                    }
                    .padding(50)
                    .background(Material.ultraThin)
                    .cornerRadius(24)
                    .frame(maxWidth: 500)
                    .shadow(color: .black.opacity(0.6), radius: 25, x: 0, y: 15)
                    .transition(.opacity.combined(with: .scale))
                } else if !inputBlocker.isTrusted {
                    // Step 2: Onboarding for Accessibility Permissions
                    VStack(spacing: 24) {
                        Image(systemName: "hand.raised.fill")
                            .font(.system(size: 64))
                            .foregroundColor(.white.opacity(0.9))
                        
                        Text("Accessibility Access Required")
                            .font(.system(size: 26, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                        
                        Text("WipeDown needs accessibility permissions to intercept and block your keyboard input while cleaning. Your trackpad will remain active.")
                            .multilineTextAlignment(.center)
                            .font(.system(size: 15))
                            .foregroundColor(.white.opacity(0.7))
                            .padding(.horizontal, 40)
                            .lineSpacing(4)
                        
                        Button(action: {
                            inputBlocker.requestAccessibilityPermission()
                        }) {
                            Text("Open System Settings")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.black)
                                .padding(.horizontal, 28)
                                .padding(.vertical, 14)
                                .background(Color.white)
                                .cornerRadius(10)
                        }
                        .buttonStyle(.plain)
                        .padding(.top, 10)
                    }
                    .padding(50)
                    .background(Material.ultraThin)
                    .cornerRadius(24)
                    .frame(maxWidth: 500)
                    .shadow(color: .black.opacity(0.6), radius: 25, x: 0, y: 15)
                    .transition(.opacity.combined(with: .scale))
                } else {
                    // Main Interface
                    VStack(spacing: 36) {
                        Text(inputBlocker.isActive ? "CLEANING MODE ACTIVE" : "WIPEDOWN")
                            .font(.system(size: 32, weight: .bold, design: .monospaced))
                            .foregroundColor(.white)
                            .tracking(8)
                            .animation(.none, value: inputBlocker.isActive) // Avoid weird text animation
                        
                        Text(inputBlocker.isActive ? "Keyboard input is blocked. Use your trackpad to stop." : "Ready to clean your keyboard.")
                            .font(.system(size: 16, weight: .regular))
                            .foregroundColor(.white.opacity(0.7))
                        
                        Button(action: {
                            inputBlocker.toggle()
                        }) {
                            Text(inputBlocker.isActive ? "STOP CLEANING" : "START CLEANING")
                                .font(.system(size: 18, weight: .bold, design: .monospaced))
                                .foregroundColor(inputBlocker.isActive ? .white : .black)
                                .padding(.horizontal, 36)
                                .padding(.vertical, 18)
                                .background(inputBlocker.isActive ? Color.white.opacity(0.1) : Color.white)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.white.opacity(0.5), lineWidth: inputBlocker.isActive ? 2 : 0)
                                )
                        }
                        .buttonStyle(.plain)
                        .scaleEffect(inputBlocker.isActive ? 1.05 : 1.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: inputBlocker.isActive)
                    }
                    .padding(60)
                    .background(Material.ultraThin)
                    .cornerRadius(28)
                    .shadow(color: .black.opacity(0.7), radius: 40, x: 0, y: 20)
                    .transition(.opacity.combined(with: .scale))
                }
            }
            .animation(.easeInOut, value: hasSeenIntro)
            .animation(.easeInOut, value: inputBlocker.isTrusted)
        }
        .frame(minWidth: 800, minHeight: 500)
        .onReceive(Timer.publish(every: 1.0, on: .main, in: .common).autoconnect()) { _ in
            if !inputBlocker.isTrusted {
                inputBlocker.checkPermissions()
            }
        }
    }
}
