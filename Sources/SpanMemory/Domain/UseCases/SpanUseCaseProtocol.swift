// MARK: - Domain/UseCases/SpanUseCaseProtocol.swift

/// @author Dambert Muñoz
/// Use case protocol for Span operations
public protocol SpanUseCaseProtocol: Sendable {

    /// Safely sums all elements in an array using Span
    func sumElements(_ data: [Int]) async throws -> Int

    /// Transforms elements with bounds-safe access
    func transformElements<T: Sendable, R: Sendable>(
        _ data: [T],
        transform: @Sendable (T) -> R
    ) async throws -> MemoryAccessResult<R>

    /// Extracts a subrange safely
    func extractSubrange<T: Sendable>(
        from data: [T],
        range: Range<Int>
    ) async throws -> [T]

    /// Analyzes memory region statistics
    func analyzeMemoryRegion<T>(data: [T]) async -> SpanStatistics
}
