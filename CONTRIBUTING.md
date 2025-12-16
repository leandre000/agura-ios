# 🤝 Contributing to AGURA Ticketing iOS

Thank you for your interest in contributing to AGURA Ticketing iOS! This guide will help you understand our codebase and contribute effectively.

## 📋 Table of Contents

- [Getting Started](#getting-started)
- [Code Style](#code-style)
- [Architecture Guidelines](#architecture-guidelines)
- [Pull Request Process](#pull-request-process)
- [Coding Standards](#coding-standards)

## 🚀 Getting Started

### Prerequisites

- Xcode 15.0 or later
- iOS 15.0+ deployment target
- Swift 5.9+
- Basic understanding of SwiftUI and Combine

### Setup

1. Clone the repository
2. Open `AguraTicketing.xcodeproj` in Xcode
3. Build and run the project
4. Review the [ARCHITECTURE.md](ARCHITECTURE.md) document

## 📐 Code Style

### Naming Conventions

- **Classes/Structs**: PascalCase (`EventDetailView`, `APIService`)
- **Variables/Functions**: camelCase (`fetchEvents`, `isLoading`)
- **Constants**: camelCase with descriptive names (`timeoutInterval`)
- **Enums**: PascalCase with camelCase cases (`APIEndpoint.login`)

### File Organization

```
AguraTicketing/
├── Models/          # Data structures
├── ViewModels/      # Business logic
├── Views/           # UI components
├── Services/        # API and business services
├── Components/      # Reusable UI components
├── Utilities/       # Helper functions and extensions
└── Config/          # Configuration files
```

### SwiftUI View Structure

```swift
struct MyView: View {
    // MARK: - Properties
    @StateObject private var viewModel = MyViewModel()
    @State private var localState = false
    
    // MARK: - Body
    var body: some View {
        // View implementation
    }
    
    // MARK: - Private Methods
    private func helperMethod() {
        // Implementation
    }
}
```

## 🏗️ Architecture Guidelines

### MVVM Pattern

Always follow the MVVM pattern:

- **View**: Only UI, no business logic
- **ViewModel**: Business logic, state management
- **Model**: Data structures only

### Using BaseViewModel

All ViewModels should inherit from `BaseViewModel`:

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

### Reusable Components

Before creating new UI components, check:
- `Components/` for existing components
- `Utilities/ViewHelpers.swift` for common patterns
- `Utilities/Theme.swift` for styling

### Error Handling

Always handle errors properly:

```swift
.errorAlert(
    errorMessage: $viewModel.errorMessage,
    onRetry: { viewModel.fetchData() }
)
```

## 📝 Coding Standards

### DRY Principle

- **Don't Repeat Yourself**: Extract common patterns to utilities
- Use `BaseViewModel` for ViewModels
- Use `ViewHelpers` for common UI patterns
- Create reusable components

### KISS Principle

- **Keep It Simple**: Write clear, straightforward code
- Avoid over-engineering
- Use descriptive names (code should be self-documenting)
- Keep functions focused on a single responsibility

### Memory Management

- Always use `[weak self]` in closures
- Store Combine subscriptions in `cancellables`
- Clean up in `deinit` if needed

```swift
service.fetchData()
    .sink(
        receiveCompletion: { [weak self] completion in
            // Handle completion
        },
        receiveValue: { [weak self] value in
            self?.data = value
        }
    )
    .store(in: &cancellables)
```

### Documentation

- Document public APIs
- Add comments for complex logic
- Use clear, descriptive names (prefer self-documenting code)

```swift
/// Fetches events from the API
/// - Parameter query: Optional search query
func fetchEvents(query: String? = nil) {
    // Implementation
}
```

## 🔄 Pull Request Process

### Before Submitting

1. **Review Architecture**: Ensure your code follows MVVM
2. **Check DRY**: No code duplication
3. **Test Thoroughly**: Test all affected features
4. **Update Documentation**: Update relevant docs if needed

### PR Checklist

- [ ] Code follows MVVM architecture
- [ ] Uses `BaseViewModel` for ViewModels
- [ ] Proper error handling
- [ ] Memory management (weak self, cancellables)
- [ ] Reuses existing utilities/components
- [ ] Clear, descriptive naming
- [ ] No code duplication
- [ ] Proper documentation
- [ ] Tested on device/simulator

### Commit Messages

Use conventional commit format:

```
type: brief description

Detailed explanation if needed
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `refactor`: Code refactoring
- `docs`: Documentation changes
- `style`: Code style changes
- `test`: Test additions/changes

Examples:
```
feat: add event search functionality

refactor: extract common loading state to BaseViewModel

fix: resolve memory leak in TicketDetailView
```

## 🧪 Testing Guidelines

### Manual Testing

- Test on multiple iOS versions (15.0+)
- Test on different device sizes
- Test error scenarios (no network, API errors)
- Test authentication flow

### Code Review Focus

- Architecture compliance
- Error handling
- Memory management
- Code reusability
- Performance considerations

## 📚 Resources

- [ARCHITECTURE.md](ARCHITECTURE.md) - Detailed architecture guide
- [README.md](README.md) - Project overview
- SwiftUI Documentation
- Combine Framework Documentation

## ❓ Questions?

If you have questions:
1. Check existing code for examples
2. Review [ARCHITECTURE.md](ARCHITECTURE.md)
3. Open an issue for discussion

## 🙏 Thank You!

Your contributions help make AGURA Ticketing better for event organizers and attendees across Africa. We appreciate your time and effort!

