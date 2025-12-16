# Contributing Guidelines

## Getting Started

### Prerequisites
- Xcode 15.0 or later
- iOS 15.0+ deployment target
- Swift 5.9+
- Basic understanding of SwiftUI and Combine

### Setup
1. Clone the repository
2. Open `AguraTicketing.xcodeproj` in Xcode
3. Build and run the project
4. Review the ARCHITECTURE.md document

## Code Style

### Naming Conventions
- Classes/Structs: PascalCase
- Variables/Functions: camelCase
- Constants: camelCase with descriptive names
- Enums: PascalCase with camelCase cases

### File Organization
Follow the existing project structure in ARCHITECTURE.md.

## Architecture Guidelines

### MVVM Pattern
Always follow the MVVM pattern:
- View: Only UI, no business logic
- ViewModel: Business logic, state management
- Model: Data structures only

### Using BaseViewModel
All ViewModels should inherit from BaseViewModel.

### Reusable Components
Before creating new UI components, check existing Components/ and Utilities/ViewHelpers.swift.

### Error Handling
Always handle errors properly using the errorAlert modifier.

## Coding Standards

### DRY Principle
- Don't Repeat Yourself: Extract common patterns to utilities
- Use BaseViewModel for ViewModels
- Use ViewHelpers for common UI patterns

### KISS Principle
- Keep It Simple: Write clear, straightforward code
- Use descriptive names
- Keep functions focused on a single responsibility

### Memory Management
- Always use [weak self] in closures
- Store Combine subscriptions in cancellables
- Clean up in deinit if needed

## Pull Request Process

### Before Submitting
1. Review Architecture: Ensure code follows MVVM
2. Check DRY: No code duplication
3. Test Thoroughly: Test all affected features
4. Update Documentation: Update relevant docs if needed

### PR Checklist
- Code follows MVVM architecture
- Uses BaseViewModel for ViewModels
- Proper error handling
- Memory management (weak self, cancellables)
- Reuses existing utilities/components
- Clear, descriptive naming
- No code duplication

### Commit Messages
Use conventional commit format:
- feat: New feature
- fix: Bug fix
- refactor: Code refactoring
- docs: Documentation changes

## Testing Guidelines

### Manual Testing
- Test on multiple iOS versions (15.0+)
- Test on different device sizes
- Test error scenarios
- Test authentication flow

## Resources

- ARCHITECTURE.md - Detailed architecture guide
- README.md - Project overview
