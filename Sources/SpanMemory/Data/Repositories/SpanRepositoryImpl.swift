// MARK: - Data/Repositories/SpanRepositoryImpl.swift

import Foundation

/// @author Dambert Muñoz
/// Implementation of SpanRepositoryProtocol using safe memory access patterns
public final class SpanRepositoryImpl: SpanRepositoryProtocol, Sendable {

    // MARK: - Init

    public init() {}

    // MARK: - SpanRepositoryProtocol

    public func processWithSpan<T: Sendable, R: Sendable>(
        data: [T],
        transform: @Sendable (T) -> R
    ) async throws -> MemoryAccessResult<R> {
        let startTime = DispatchTime.now().uptimeNanoseconds

        // Safe iteration with bounds checking
        var results: [R] = []
        results.reserveCapacity(data.count)

        for index in data.indices {
            let element = data[index]
            results.append(transform(element))
        }

        let endTime = DispatchTime.now().uptimeNanoseconds
        let elapsed = endTime - startTime

        return MemoryAccessResult(
            values: results,
            accessTimeNanos: elapsed,
            boundsChecked: true
        )
    }

    public func computeSum<T: Numeric & Sendable>(data: [T]) async throws -> T {
        // Safe sum with bounds-checked access
        var total: T = .zero

        for index in data.indices {
            total += data[index]
        }

        return total
    }

    public func extractRange<T: Sendable>(
        data: [T],
        range: Range<Int>
    ) async throws -> [T] {
        // Validate bounds before access
        guard range.lowerBound >= 0,
              range.upperBound <= data.count else {
            throw SpanError.outOfBounds(
                requested: range,
                available: 0..<data.count
            )
        }

        return Array(data[range])
    }

    public func getStatistics<T>(data: [T]) async -> SpanStatistics {
        let elementSize = MemoryLayout<T>.stride
        let totalSize = data.count * elementSize

        return SpanStatistics(
            elementsAccessed: data.count,
            boundsChecks: 1,
            memoryFootprint: totalSize,
            isValid: true
        )
    }
}

// MARK: - SpanError

/// @author Dambert Muñoz
/// Errors that can occur during Span operations
public enum SpanError: Error, Sendable, Equatable {
    case outOfBounds(requested: Range<Int>, available: Range<Int>)
    case invalidMemoryRegion
    case lifetimeViolation
}

extension SpanError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .outOfBounds(let requested, let available):
            return "Bounds check failed: requested \(requested), available \(available)"
        case .invalidMemoryRegion:
            return "The memory region is no longer valid"
        case .lifetimeViolation:
            return "Span lifetime has been violated - memory may have been deallocated"
        }
    }
}
