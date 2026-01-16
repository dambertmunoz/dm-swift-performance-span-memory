// MARK: - Domain/UseCases/SpanUseCase.swift

/// @author Dambert Muñoz
/// Implementation of Span use cases
public final class SpanUseCase: SpanUseCaseProtocol, Sendable {

    // MARK: - Dependencies

    private let repository: SpanRepositoryProtocol

    // MARK: - Init

    public init(repository: SpanRepositoryProtocol) {
        self.repository = repository
    }

    // MARK: - SpanUseCaseProtocol

    public func sumElements(_ data: [Int]) async throws -> Int {
        try await repository.computeSum(data: data)
    }

    public func transformElements<T: Sendable, R: Sendable>(
        _ data: [T],
        transform: @Sendable (T) -> R
    ) async throws -> MemoryAccessResult<R> {
        try await repository.processWithSpan(data: data, transform: transform)
    }

    public func extractSubrange<T: Sendable>(
        from data: [T],
        range: Range<Int>
    ) async throws -> [T] {
        try await repository.extractRange(data: data, range: range)
    }

    public func analyzeMemoryRegion<T>(data: [T]) async -> SpanStatistics {
        await repository.getStatistics(data: data)
    }
}
