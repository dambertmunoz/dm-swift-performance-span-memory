// MARK: - DI/SpanContainer.swift

import Foundation

/// @author Dambert Muñoz
/// Dependency injection container for SpanMemory module
@MainActor
public final class SpanContainer: Sendable {

    // MARK: - Singleton

    public static let shared = SpanContainer()

    private init() {}

    // MARK: - Factory Methods

    /// Creates a configured SpanUseCase
    public nonisolated func makeUseCase() -> SpanUseCaseProtocol {
        let repository = makeRepository()
        return SpanUseCase(repository: repository)
    }

    /// Creates the repository implementation
    public nonisolated func makeRepository() -> SpanRepositoryProtocol {
        SpanRepositoryImpl()
    }

    /// Creates a ViewModel for Span operations
    public func makeViewModel() -> SpanViewModel {
        SpanViewModel(useCase: makeUseCase())
    }
}
