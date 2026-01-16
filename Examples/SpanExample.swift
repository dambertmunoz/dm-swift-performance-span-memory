// MARK: - Examples/SpanExample.swift

/// @author Dambert Muñoz
/// Example usage of SpanMemory library

import Foundation
import SpanMemory

// MARK: - Basic Examples

/// Demonstrates safe sum computation
func exampleSum() async throws {
    let useCase = SpanContainer.shared.makeUseCase()

    // Sum a range of numbers
    let data = Array(1...1000)
    let sum = try await useCase.sumElements(data)
    print("Sum of 1...1000 = \(sum)")

    // Expected: 500500
}

/// Demonstrates safe transformation
func exampleTransform() async throws {
    let useCase = SpanContainer.shared.makeUseCase()

    // Double each element
    let result = try await useCase.transformElements([1, 2, 3, 4, 5]) { $0 * 2 }
    print("Transformed: \(result.values)")
    print("Access time: \(result.accessTimeNanos) nanoseconds")

    // Expected: [2, 4, 6, 8, 10]
}

/// Demonstrates safe range extraction
func exampleExtract() async throws {
    let useCase = SpanContainer.shared.makeUseCase()

    // Extract a subrange
    let data = Array(0..<100)
    let slice = try await useCase.extractSubrange(from: data, range: 25..<35)
    print("Extracted slice: \(slice)")

    // Expected: [25, 26, 27, 28, 29, 30, 31, 32, 33, 34]
}

/// Demonstrates bounds checking
func exampleBoundsCheck() async {
    let useCase = SpanContainer.shared.makeUseCase()

    do {
        // This will throw an error
        let data = Array(0..<10)
        _ = try await useCase.extractSubrange(from: data, range: 5..<20)
    } catch SpanError.outOfBounds(let requested, let available) {
        print("Caught bounds error!")
        print("Requested: \(requested)")
        print("Available: \(available)")
    } catch {
        print("Unexpected error: \(error)")
    }
}

/// Demonstrates memory statistics
func exampleStatistics() async {
    let useCase = SpanContainer.shared.makeUseCase()

    let data = Array(1...1000)
    let stats = await useCase.analyzeMemoryRegion(data: data)

    print("Memory Statistics:")
    print("  Elements: \(stats.elementsAccessed)")
    print("  Memory: \(stats.memoryFootprint) bytes")
    print("  Valid: \(stats.isValid)")
}

// MARK: - Array Extension Examples

/// Demonstrates safe Array extensions
func exampleArrayExtensions() throws {
    let array = [10, 20, 30, 40, 50]

    // Safe element access
    let element = try array.element(at: 2)
    print("Element at index 2: \(element)")  // 30

    // Safe slice
    let slice = try array.safeSlice(1..<4)
    print("Slice [1..<4]: \(slice)")  // [20, 30, 40]

    // Safe map
    let doubled = array.safeMap { $0 * 2 }
    print("Doubled: \(doubled)")  // [20, 40, 60, 80, 100]

    // Memory info
    print("Memory footprint: \(array.memoryFootprint) bytes")
    print("Is contiguous: \(array.isContiguous)")
}

// MARK: - Performance Comparison

/// Compares safe vs traditional access patterns
func examplePerformanceComparison() async throws {
    let useCase = SpanContainer.shared.makeUseCase()
    let data = Array(1...100_000)

    // Safe span-style access
    let result = try await useCase.transformElements(data) { $0 * 2 }
    print("Safe transform of 100,000 elements: \(result.accessTimeNanos) ns")

    // Traditional reduce
    let start = DispatchTime.now().uptimeNanoseconds
    let traditionalSum = data.reduce(0, +)
    let end = DispatchTime.now().uptimeNanoseconds
    print("Traditional reduce: \(end - start) ns, sum = \(traditionalSum)")
}

// MARK: - Run All Examples

@main
struct SpanExampleApp {
    static func main() async throws {
        print("=== SpanMemory Examples ===\n")

        print("1. Sum Example:")
        try await exampleSum()
        print()

        print("2. Transform Example:")
        try await exampleTransform()
        print()

        print("3. Extract Example:")
        try await exampleExtract()
        print()

        print("4. Bounds Check Example:")
        await exampleBoundsCheck()
        print()

        print("5. Statistics Example:")
        await exampleStatistics()
        print()

        print("6. Array Extensions Example:")
        try exampleArrayExtensions()
        print()

        print("7. Performance Comparison:")
        try await examplePerformanceComparison()
        print()

        print("=== Examples Complete ===")
    }
}
