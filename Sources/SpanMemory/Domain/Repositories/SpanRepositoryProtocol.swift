// MARK: - Domain/Repositories/SpanRepositoryProtocol.swift

/// @author Dambert Muñoz
/// Repository protocol for Span memory operations
public protocol SpanRepositoryProtocol: Sendable {

    /// Processes elements using safe Span access
    /// - Parameters:
    ///   - data: The source array
    ///   - transform: Transformation to apply to each element
    /// - Returns: Result containing transformed values and timing
    func processWithSpan<T: Sendable, R: Sendable>(
        data: [T],
        transform: @Sendable (T) -> R
    ) async throws -> MemoryAccessResult<R>

    /// Computes sum of numeric elements using Span
    /// - Parameter data: Array of numeric values
    /// - Returns: Sum of all elements
    func computeSum<T: Numeric & Sendable>(data: [T]) async throws -> T

    /// Extracts a subrange from data using Span
    /// - Parameters:
    ///   - data: Source array
    ///   - range: Range to extract
    /// - Returns: Extracted elements
    func extractRange<T: Sendable>(
        data: [T],
        range: Range<Int>
    ) async throws -> [T]

    /// Gets statistics about a memory region
    /// - Parameter data: Source array
    /// - Returns: Statistics about the span
    func getStatistics<T>(data: [T]) async -> SpanStatistics
}
