# Swift Span: Safe Memory Access

[![Swift](https://img.shields.io/badge/Swift-6.0+-F05138.svg?style=flat&logo=swift)](https://swift.org)
[![iOS](https://img.shields.io/badge/iOS-18.0+-007AFF.svg?style=flat&logo=apple)](https://developer.apple.com/ios/)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20macOS-lightgrey.svg)](https://developer.apple.com)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Author](https://img.shields.io/badge/Author-Dambert%20Muñoz-blue.svg)](https://github.com/dambertmunoz)

> **Dambert Muñoz** | Senior iOS Swift Developer | 12+ years of experience

## Overview

Swift 6.2 introduced `Span`, a powerful new type that provides **safe, zero-copy access to contiguous memory**. Unlike unsafe buffer pointers, Span maintains memory safety through compile-time lifetime checks with no runtime overhead.

This library demonstrates safe memory access patterns inspired by `Span`, providing a foundation for high-performance code that doesn't sacrifice safety for speed.

## The Problem with Unsafe Pointers

Before Span, accessing raw memory required unsafe APIs:

```swift
// Old approach: Unsafe and error-prone
myArray.withUnsafeBufferPointer { bufPtr in
    for i in 0..<bufPtr.count {
        print(bufPtr[i])  // No bounds checking at compile time
    }
}
```

This pattern has several issues:
- Closure-based API limits composability
- No compile-time safety guarantees
- Easy to create use-after-free bugs
- Difficult to evolve with typed throws or concurrency

## The Span Solution

Span provides safe, non-owning access to contiguous memory:

```swift
// New approach: Safe and composable
let span: Span<Int> = myArray.span
for i in 0..<span.count {
    print(span[i])  // Bounds checked, lifetime enforced
}
```

## Features

- **Safe Memory Access** - Bounds checking prevents buffer overflows
- **Zero-Copy Views** - No memory allocation for accessing data
- **Lifetime Safety** - Compiler enforces that data outlives the span
- **MVVM + Clean Architecture** - Production-ready code structure
- **Comprehensive Tests** - Full test coverage with Swift Testing
- **Dependency Injection** - Testable, modular design

## Requirements

| Requirement | Version |
|-------------|---------|
| iOS | 18.0+ |
| macOS | 15.0+ |
| Swift | 6.0+ |
| Xcode | 16.0+ |

## Installation

### Swift Package Manager

Add to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/dambertmunoz/dm-swift-performance-span-memory", from: "1.0.0")
]
```

Or in Xcode: File → Add Package Dependencies → Paste URL

## Quick Start

### Basic Usage

```swift
import SpanMemory

// Create the use case
let container = SpanContainer.shared
let useCase = container.makeUseCase()

// Safe sum computation
let sum = try await useCase.sumElements([1, 2, 3, 4, 5])
print(sum)  // 15

// Safe range extraction with bounds checking
let slice = try await useCase.extractSubrange(from: Array(0..<100), range: 10..<20)
print(slice)  // [10, 11, 12, 13, 14, 15, 16, 17, 18, 19]
```

### Safe Transformations

```swift
let result = try await useCase.transformElements([1, 2, 3]) { $0 * 2 }
print(result.values)           // [2, 4, 6]
print(result.accessTimeNanos)  // Performance timing
print(result.boundsChecked)    // true
```

### Memory Statistics

```swift
let stats = await useCase.analyzeMemoryRegion(data: Array(1...1000))
print(stats.elementsAccessed)  // 1000
print(stats.memoryFootprint)   // 8000 bytes (on 64-bit)
print(stats.isValid)           // true
```

### Error Handling

```swift
do {
    // Attempting to access out of bounds
    let slice = try await useCase.extractSubrange(
        from: Array(0..<10),
        range: 5..<20  // Invalid: exceeds array bounds
    )
} catch SpanError.outOfBounds(let requested, let available) {
    print("Bounds check failed!")
    print("Requested: \(requested)")   // 5..<20
    print("Available: \(available)")   // 0..<10
}
```

## Architecture

This library follows **MVVM + Clean Architecture**:

```
Sources/SpanMemory/
├── Domain/           # Business logic
│   ├── Entities/     # MemoryRegion, SpanStatistics
│   ├── UseCases/     # SpanUseCase
│   └── Repositories/ # SpanRepositoryProtocol
├── Data/             # Implementation
│   └── Repositories/ # SpanRepositoryImpl
├── Presentation/     # UI layer
│   ├── ViewModels/   # SpanViewModel
│   └── Views/        # SpanDemoView
├── DI/               # Dependency injection
│   └── SpanContainer
└── Core/             # Shared utilities
    ├── Extensions/   # Array+SafeAccess
    └── Protocols/    # SafeMemoryAccessible
```

## SwiftUI Integration

```swift
import SwiftUI
import SpanMemory

struct ContentView: View {
    @State private var viewModel = SpanContainer.shared.makeViewModel()

    var body: some View {
        SpanDemoView(viewModel: viewModel)
    }
}
```

## Why Span Matters

### Performance Benefits

| Approach | Memory Allocation | Bounds Checking | Lifetime Safety |
|----------|-------------------|-----------------|-----------------|
| Array copy | New allocation | Runtime | N/A |
| UnsafeBufferPointer | None | None | Manual |
| **Span** | **None** | **Compile-time** | **Automatic** |

### Real-World Use Cases

1. **High-Performance Parsing** - Parse binary data without copying
2. **Image Processing** - Process pixel buffers safely
3. **Audio DSP** - Real-time audio processing with zero-copy
4. **Network Protocols** - Parse packets directly from buffers
5. **C++ Interop** - Bridge `std::span` to Swift safely

## Testing

Run the test suite:

```bash
swift test
```

The library includes comprehensive tests for:
- Sum computation edge cases
- Transform operations
- Bounds checking
- Memory statistics
- Error handling

## Resources

- [WWDC 2025: What's New in Swift](https://developer.apple.com/videos/play/wwdc2025/245/)
- [SE-0447: Span: Safe Access to Contiguous Storage](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0447-span-access-to-contiguous-storage.md)
- [Swift 6.2 Release Notes](https://www.swift.org/blog/swift-6.2-released/)

## Author

**Dambert Muñoz**

- Senior iOS Swift Developer | 12+ years
- Email: dmsantillana2705@gmail.com
- [LinkedIn](https://linkedin.com/in/dambert-m-4b772397)
- [GitHub](https://github.com/dambertmunoz)

## License

MIT License © 2025 Dambert Muñoz

See [LICENSE](LICENSE) for details.

---

**Like this project? Give it a star!**

Happy coding!
