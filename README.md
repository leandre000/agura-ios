# AGURA Ticketing iOS App

A native iOS ticketing application built with Swift and SwiftUI for the AGURA platform.

## 📱 Features

- ✅ **Authentication**: Email, Phone, and Google OAuth integration
- ✅ **Event Discovery**: Browse, search, and discover events
- ✅ **Interactive Seat Selection**: Visual seat maps with touch selection
- ✅ **Multi-Payment Gateway**: Mobile Money, Cards, and Bank transfers
- ✅ **Food & Beverage Ordering**: Order food and drinks for events
- ✅ **Ticket Management**: View tickets with QR codes
- ✅ **Profile Management**: User profile and settings
- ✅ **Notifications**: Push notifications for events and tickets
- ✅ **Maps Integration**: Venue locations and directions

## 🛠 Tech Stack

- **Language**: Swift 5.9+
- **UI Framework**: SwiftUI
- **Architecture**: MVVM (Model-View-ViewModel)
- **Networking**: URLSession + Combine
- **State Management**: Combine + @StateObject/@ObservedObject
- **Dependencies**: Swift Package Manager
- **Maps**: MapKit
- **QR Codes**: CoreImage + Vision

## 📋 Requirements

- iOS 15.0+
- Xcode 15.0+
- Swift 5.9+

## 🚀 Getting Started

### Prerequisites

1. Install Xcode from the App Store
2. Ensure you have CocoaPods or Swift Package Manager ready

### Installation

1. Clone the repository:
```bash
git clone https://github.com/leandre000/agura-ios.git
cd agura-ios
```

2. Open the project in Xcode:
```bash
open AguraTicketing.xcodeproj
```

3. Build and run the project (⌘R)

## 🌐 API Configuration

The app connects to the AGURA backend API. Configure the API URL in:
- `AguraTicketing/Config/APIConfiguration.swift`

Default API URL: `https://agura-ticketing-backend.onrender.com`

## 📁 Project Structure

```
AguraTicketing/
├── App/
│   ├── AguraTicketingApp.swift          # App entry point
│   └── ContentView.swift                # Root view
├── Models/                              # Data models
│   ├── Event.swift
│   ├── Ticket.swift
│   ├── User.swift
│   └── ...
├── Views/                               # SwiftUI views
│   ├── Authentication/
│   ├── Home/
│   ├── Events/
│   ├── Tickets/
│   └── Profile/
├── ViewModels/                          # View models (MVVM)
├── Services/                            # Business logic
│   ├── APIService.swift
│   ├── AuthService.swift
│   └── ...
├── Utilities/                           # Helpers and utilities
├── Resources/                           # Assets, fonts, etc.
└── Config/                              # Configuration files
```

## 🔒 Security Features

- JWT token authentication
- Secure keychain storage
- Token refresh mechanism
- Input validation and sanitization
- Secure payment processing

## 📊 API Integration

### Authentication Endpoints
- `POST /api/auth/login` - User login
- `POST /api/auth/register` - User registration
- `POST /api/auth/google` - Google OAuth
- `POST /api/auth/phone/verify` - Phone verification

### Events Endpoints
- `GET /api/events?mobile_optimized=true` - Get all events
- `GET /api/events/{id}/mobile` - Get event details
- `GET /api/events/nearby` - Find nearby events
- `GET /api/events/search/mobile` - Search events

### Tickets Endpoints
- `POST /api/tickets/purchase/mobile` - Purchase tickets
- `GET /api/tickets/upcoming/mobile` - Get upcoming tickets
- `GET /api/tickets/{id}/qr-code/mobile` - Get QR code
- `POST /api/tickets/validate/entry` - Validate ticket entry

## 🎯 User Journey

1. **Onboarding** → Welcome screens and app introduction
2. **Authentication** → Login/Register with email, phone, or Google
3. **Event Discovery** → Browse and search events
4. **Event Details** → View event information and select seats
5. **Ticket Purchase** → Choose payment method and complete purchase
6. **Ticket Management** → View tickets with QR codes
7. **Food Ordering** → Order food and beverages for events
8. **Profile** → Manage user profile and settings

## 🚀 Deployment

### Build for App Store

1. Update version and build number in Xcode
2. Archive the project (Product → Archive)
3. Upload to App Store Connect

### Build for TestFlight

1. Archive the project
2. Distribute to TestFlight
3. Add internal/external testers

## 📝 License

MIT License

## 👥 Contributors

- Leandre Shema

## 📞 Support

For support and questions:
- Email: support@agura.com
- Documentation: Available in the app under Help & Support

---

_Built with ❤️ for the African continent_

**Version**: 1.0.0  
**Last Updated**: January 2025  
**Status**: Production Ready ✅

