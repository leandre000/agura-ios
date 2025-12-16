# AGURA Ticketing iOS

Native iOS application for event ticketing built with Swift and SwiftUI.

## Features

- User authentication and registration
- Event browsing and search
- Ticket purchase and management
- QR code ticket validation
- User profile management

## Requirements

- iOS 15.0+
- Xcode 15.0+
- Swift 5.9+

## Getting Started

### Prerequisites

- macOS with Xcode 15.0+ installed
- iOS 15.0+ deployment target
- Swift 5.9+
- Ruby 2.7+ (for Fastlane)
- Bundler gem installed: `gem install bundler`

### Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/leandre000/agura-ios.git
   cd agura-ios
   ```

2. **Install dependencies**
   ```bash
   bundle install
   ```

3. **Open in Xcode**
   ```bash
   open AguraTicketing.xcodeproj
   ```
   Or build directly:
   ```bash
   ./scripts/macos-build.sh
   ```

### Building with Fastlane

Fastlane provides automated build, archive, and distribution workflows:

**Build for Simulator:**
```bash
fastlane build_simulator
```

**Archive for App Store:**
```bash
fastlane archive
```

**Build and Upload to TestFlight:**
```bash
fastlane testflight
```

**Export for Ad Hoc Distribution:**
```bash
fastlane adhoc
```

**Run Tests:**
```bash
fastlane test
```

**Clean Build Artifacts:**
```bash
fastlane clean
```

**Build and Run on Simulator:**
```bash
fastlane simulator
```

### Configuration

Before using Fastlane for distribution, update `fastlane/Appfile` with your:
- Apple Developer Team ID
- App Store Connect credentials (or use App Store Connect API key)

For TestFlight and App Store distribution, you'll need:
1. Apple Developer account
2. App registered in App Store Connect
3. Provisioning profiles configured

### Build on macOS (Simulator)

```bash
chmod +x scripts/macos-build.sh
./scripts/macos-build.sh
```

This builds the `AguraTicketing` scheme in Release for `iphonesimulator` and writes artifacts to `DerivedData/Build`.

## Project Structure

```
AguraTicketing/
├── App/              # App entry point
├── Models/           # Data models
├── Views/            # SwiftUI views
├── ViewModels/       # Business logic
├── Services/         # API services
├── Components/       # Reusable UI components
├── Utilities/        # Helper utilities
└── Config/           # Configuration
```

## Architecture

The app follows MVVM (Model-View-ViewModel) architecture pattern with Combine for reactive programming.

## License

MIT License

## Testing

See `UI_QA_CHECKLIST.md` for comprehensive UI/UX testing checklist covering:
- Splash screen and onboarding flow
- Authentication and user flows
- Event browsing and ticket purchase
- Error handling and edge cases

## Build Scripts

- `scripts/macos-build.sh` - Quick Release build for iOS Simulator
- Fastlane lanes - Automated build, test, and distribution workflows

## Support

For support, please contact iamshemaleandre@gmail.com.
