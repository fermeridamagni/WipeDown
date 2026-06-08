# WipeDown

WipeDown is a minimalist, monochromatic macOS application that allows you to safely lock your keyboard for physical cleaning without accidentally triggering key presses or commands.

Created by **fermeridamagni** (part of Magni Development).

## Features

- **Keyboard Lock:** Intercepts and suppresses keystrokes using system-level Event Taps.
- **Minimalist UI:** High-end, monochromatic design featuring frosted glass elements.
- **Simple Onboarding:** Easy two-step onboarding flow for granting the necessary Accessibility permissions on macOS.

## Project Structure

This repository is structured as a monorepo containing:

- `apps/desktop`: The native macOS application built with SwiftUI.
- `apps/web`: The marketing website built with Astro, Bun, TypeScript, and Tailwind CSS.

## Building from Source

To build and run WipeDown locally, follow these steps:

### Prerequisites

- **macOS** 14.0 or later
- **Xcode** 15.0 or later (for the desktop app)
- **Bun** (for the web app)

### Desktop App (macOS)

1. Open the project in Xcode:
   ```bash
   open apps/desktop/WipeDown.xcodeproj
   ```
2. Ensure you have the appropriate signing certificates configured in Xcode.
3. Select the "WipeDown" target and your Mac as the destination.
4. Press `Cmd + R` or click the **Run** button to build and launch the application.

*Note: On first launch, you will need to grant WipeDown Accessibility permissions in **System Settings > Privacy & Security > Accessibility** for the keyboard lock feature to function properly. The app will guide you through this process.*

### Web App (Marketing Site)

1. Navigate to the web app directory:
   ```bash
   cd apps/web
   ```
2. Install dependencies using Bun:
   ```bash
   bun install
   ```
3. Run the development server:
   ```bash
   bun run dev
   ```

## Contributing

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for more details on how to get started and our coding standards.

## Security

Please refer to our [Security Policy](SECURITY.md) for reporting vulnerabilities.

## Contact

For general inquiries, reach out to **[hello@magni.dev](mailto:hello@magni.dev)**.

---
© Magni Development
