# 🏗️ AGURA Ticketing iOS - Architecture Guide

## Overview

This document outlines the architecture, design patterns, and coding principles used in the AGURA Ticketing iOS app. The app follows **MVVM (Model-View-ViewModel)** architecture with **DRY (Don't Repeat Yourself)** and **KISS (Keep It Simple, Stupid)** principles.

## Architecture Pattern: MVVM

### Model
- **Location**: `AguraTicketing/Models/`
- **Purpose**: Data structures representing business entities
- **Examples**: `User.swift`, `Event.swift`, `Ticket.swift`
- **Characteristics**:
  - Pure Swift structs conforming to `Codable`
  - No business logic, only data representation
  - Computed properties for formatting (e.g., `formattedStartDate`)

### View
- **Location**: `AguraTicketing/Views/`
- **Purpose**: SwiftUI views for UI presentation
- **Examples**: `HomeView.swift`, `EventsView.swift`, `TicketsView.swift`
- **Characteristics**:
  - Declarative UI using SwiftUI
  - Observes ViewModels via `@StateObject` or `@ObservedObject`
  - No business logic, only UI composition
  - Uses reusable components from `Components/`

### ViewModel
- **Location**: `AguraTicketing/ViewModels/`
- **Purpose**: Business logic and state management
- **Examples**: `AuthenticationViewModel.swift`, `EventsViewModel.swift`
- **Characteristics**:
  - Inherits from `BaseViewModel` for common functionality
  - Uses Combine for reactive programming
  - Publishes state via `@Published` properties
  - Handles API calls through Services

## Design Principles

### DRY (Don't Repeat Yourself)

#### Base Classes and Protocols
- **`BaseViewModel`**: Common ViewModel functionality
  - Loading state management
  - Error message handling
  - Cancellables management
  - Common subscription patterns

#### Reusable Utilities
- **`CombineExtensions`**: Common Combine patterns
  - Standard error handling
  - Subscription helpers
  - Loading state management

- **`ViewHelpers`**: Common UI patterns
  - `LoadingStateView`: Consistent loading indicators
  - `EmptyStateView`: Reusable empty state UI
  - `errorAlert`: Standard error alert modifier
  - `loadingOverlay`: Loading overlay modifier

#### Service Layer
- **`APIService`**: Centralized networking
- **`AuthService`**: Authentication logic
- **`EventService`**: Event-related API calls
- **`TicketService`**: Ticket-related API calls
- **`KeychainService`**: Secure storage

### KISS (Keep It Simple, Stupid)

#### Simple, Focused Classes
- Each class has a single responsibility
- Services are focused on their domain
- ViewModels are lightweight and focused

#### Clear Naming
- Descriptive function and variable names
- Self-documenting code
- Minimal comments (code explains itself)

#### Straightforward Data Flow
```
View → ViewModel → Service → API → Response → ViewModel → View
```

## Project Structure

```
AguraTicketing/
├── App/                          # App entry point
│   ├── AguraTicketingApp.swift   # Main app struct
│   └── ContentView.swift         # Root view
│
├── Models/                       # Data models
│   ├── User.swift
│   ├── Event.swift
│   ├── Ticket.swift
│   └── ...
│
├── ViewModels/                   # Business logic
│   ├── AuthenticationViewModel.swift
│   ├── EventsViewModel.swift
│   └── TicketsViewModel.swift
│
├── Views/                        # UI views
│   ├── Authentication/
│   ├── Home/
│   ├── Events/
│   ├── Tickets/
│   └── Profile/
│
├── Services/                     # API and business services
│   ├── APIService.swift
│   ├── AuthService.swift
│   ├── EventService.swift
│   └── TicketService.swift
│
├── Components/                   # Reusable UI components
│   ├── CustomButton.swift
│   ├── CustomTextField.swift
│   └── CardView.swift
│
├── Utilities/                    # Helper utilities
│   ├── BaseViewModel.swift      # Base ViewModel class
│   ├── CombineExtensions.swift  # Combine helpers
│   ├── ViewHelpers.swift        # View modifiers
│   ├── Theme.swift              # Design system
│   ├── ErrorHandler.swift       # Error management
│   └── NetworkMonitor.swift     # Network status
│
└── Config/                       # Configuration
    └── APIConfiguration.swift   # API endpoints
```

## Key Patterns

### 1. Dependency Injection
- Services use singleton pattern (`static let shared`)
- ViewModels receive services via initializer or property
- Environment objects for app-wide state (`AuthenticationViewModel`)

### 2. Reactive Programming (Combine)
- ViewModels use Combine publishers for async operations
- Automatic state updates via `@Published` properties
- Proper cancellation via `Set<AnyCancellable>`

### 3. Error Handling
- Centralized error types (`APIError`)
- Global error handler (`ErrorHandler`)
- User-friendly error messages
- Retry mechanisms for network errors

### 4. State Management
- `@Published` properties for reactive updates
- `@StateObject` for view-owned ViewModels
- `@EnvironmentObject` for shared state
- `@State` for local view state

## Code Organization Guidelines

### ViewModels
```swift
class MyViewModel: BaseViewModel {
    @Published var data: [Item] = []
    
    private let service = MyService.shared
    
    func fetchData() {
        service.fetchItems()
            .subscribe(
                viewModel: self,
                onSuccess: { [weak self] items in
                    self?.data = items
                },
                cancellables: &cancellables
            )
    }
}
```

### Views
```swift
struct MyView: View {
    @StateObject private var viewModel = MyViewModel()
    
    var body: some View {
        if viewModel.isLoading {
            LoadingStateView()
        } else if viewModel.data.isEmpty {
            EmptyStateView(...)
        } else {
            // Content
        }
    }
    .errorAlert(
        errorMessage: $viewModel.errorMessage,
        onRetry: { viewModel.fetchData() }
    )
}
```

### Services
```swift
class MyService {
    static let shared = MyService()
    private let apiService = APIService.shared
    
    func fetchItems() -> AnyPublisher<[Item], APIError> {
        return apiService.request<[Item]>(endpoint: .items)
    }
}
```

## Best Practices

### 1. Memory Management
- Use `[weak self]` in closures to prevent retain cycles
- Store Combine subscriptions in `cancellables`
- Clean up subscriptions in `deinit`

### 2. Error Handling
- Always handle errors in Combine chains
- Provide user-friendly error messages
- Include retry options where appropriate

### 3. Code Reusability
- Extract common patterns to utilities
- Use base classes for shared functionality
- Create reusable components

### 4. Documentation
- Document public APIs
- Use clear, descriptive names
- Add comments for complex logic

### 5. Testing Considerations
- ViewModels are testable (no UI dependencies)
- Services can be mocked
- Models are pure data structures

## Adding New Features

### Step 1: Create Model
```swift
// Models/NewItem.swift
struct NewItem: Codable, Identifiable {
    let id: String
    let name: String
}
```

### Step 2: Add API Endpoint
```swift
// Config/APIConfiguration.swift
enum APIEndpoint {
    case newItems
    // ...
    var path: String {
        case .newItems:
            return "/new-items"
    }
}
```

### Step 3: Create Service
```swift
// Services/NewItemService.swift
class NewItemService {
    static let shared = NewItemService()
    private let apiService = APIService.shared
    
    func fetchItems() -> AnyPublisher<[NewItem], APIError> {
        return apiService.request<[NewItem]>(endpoint: .newItems)
    }
}
```

### Step 4: Create ViewModel
```swift
// ViewModels/NewItemViewModel.swift
class NewItemViewModel: BaseViewModel {
    @Published var items: [NewItem] = []
    private let service = NewItemService.shared
    
    func fetchItems() {
        service.fetchItems()
            .subscribe(
                viewModel: self,
                onSuccess: { [weak self] items in
                    self?.items = items
                },
                cancellables: &cancellables
            )
    }
}
```

### Step 5: Create View
```swift
// Views/NewItems/NewItemsView.swift
struct NewItemsView: View {
    @StateObject private var viewModel = NewItemViewModel()
    
    var body: some View {
        // UI implementation
    }
}
```

## Maintenance Guidelines

### For New Developers

1. **Start with Models**: Understand the data structures first
2. **Follow the Flow**: View → ViewModel → Service → API
3. **Use Base Classes**: Inherit from `BaseViewModel` for ViewModels
4. **Reuse Components**: Check `Components/` and `Utilities/` before creating new
5. **Follow Patterns**: Match existing code style and patterns

### Code Review Checklist

- [ ] Follows MVVM architecture
- [ ] Uses `BaseViewModel` for ViewModels
- [ ] Proper error handling
- [ ] Memory management (weak self, cancellables)
- [ ] Reuses existing utilities/components
- [ ] Clear, descriptive naming
- [ ] No code duplication
- [ ] Proper documentation

## Conclusion

This architecture ensures:
- ✅ **Maintainability**: Clear structure and patterns
- ✅ **Scalability**: Easy to add new features
- ✅ **Testability**: Separated concerns
- ✅ **Readability**: Self-documenting code
- ✅ **DRY**: Minimal code duplication
- ✅ **KISS**: Simple, focused components

For questions or clarifications, refer to existing code examples or contact the development team.

