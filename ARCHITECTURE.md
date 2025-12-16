# Architecture Guide

## Overview

This document outlines the architecture and design patterns used in the AGURA Ticketing iOS app. The app follows MVVM (Model-View-ViewModel) architecture with DRY and KISS principles.

## Architecture Pattern: MVVM

### Model
- Location: `AguraTicketing/Models/`
- Purpose: Data structures representing business entities
- Characteristics: Pure Swift structs conforming to Codable

### View
- Location: `AguraTicketing/Views/`
- Purpose: SwiftUI views for UI presentation
- Characteristics: Declarative UI, observes ViewModels

### ViewModel
- Location: `AguraTicketing/ViewModels/`
- Purpose: Business logic and state management
- Characteristics: Inherits from BaseViewModel, uses Combine

## Design Principles

### DRY (Don't Repeat Yourself)
- BaseViewModel: Common ViewModel functionality
- CombineExtensions: Reusable Combine patterns
- ViewHelpers: Common UI components

### KISS (Keep It Simple, Stupid)
- Simple, focused classes
- Clear naming conventions
- Straightforward data flow

## Project Structure

```
AguraTicketing/
├── App/              # App entry point
├── Models/           # Data models
├── ViewModels/       # Business logic
├── Views/            # UI views
├── Services/         # API services
├── Components/       # Reusable UI components
├── Utilities/        # Helper utilities
└── Config/           # Configuration
```

## Key Patterns

### Dependency Injection
- Services use singleton pattern
- ViewModels receive services via initializer
- Environment objects for app-wide state

### Reactive Programming
- ViewModels use Combine publishers
- Automatic state updates via @Published
- Proper cancellation management

### Error Handling
- Centralized error types
- Global error handler
- User-friendly error messages

## Code Organization

### ViewModels
All ViewModels inherit from BaseViewModel for common functionality.

### Views
Views use reusable components from Components/ and Utilities/ViewHelpers.

### Services
Services handle API communication and business logic.

## Best Practices

1. Memory Management: Use [weak self] in closures
2. Error Handling: Always handle errors in Combine chains
3. Code Reusability: Extract common patterns to utilities
4. Documentation: Document public APIs

## Adding New Features

1. Create Model in Models/
2. Add API endpoint in Config/APIConfiguration.swift
3. Create Service in Services/
4. Create ViewModel in ViewModels/
5. Create View in Views/

For detailed examples, refer to existing code in the repository.
