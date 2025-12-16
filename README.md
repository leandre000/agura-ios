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

1. Clone the repository
2. Open `AguraTicketing.xcodeproj` in Xcode
3. Build and run the project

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

## Support

For support, please contact iamshemaleandre@gmail.com.
