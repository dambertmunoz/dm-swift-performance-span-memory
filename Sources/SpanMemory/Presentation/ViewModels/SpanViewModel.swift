// MARK: - Presentation/ViewModels/SpanViewModel.swift

import Foundation

/// @author Dambert Muñoz
/// ViewModel for Span memory operations
@MainActor
@Observable
public final class SpanViewModel {

    // MARK: - State

    public private(set) var statistics: SpanStatistics?
    public private(set) var lastResult: String = ""
    public private(set) var isProcessing: Bool = false
    public private(set) var error: Error?

    // MARK: - Dependencies

    private let useCase: SpanUseCaseProtocol

    // MARK: - Init

    public init(useCase: SpanUseCaseProtocol) {
        self.useCase = useCase
    }

    // MARK: - Actions

    /// Demonstrates safe sum computation
    public func computeSum(data: [Int]) async {
        isProcessing = true
        error = nil

        do {
            let sum = try await useCase.sumElements(data)
            lastResult = "Sum: \(sum)"
            statistics = await useCase.analyzeMemoryRegion(data: data)
        } catch {
            self.error = error
            lastResult = "Error: \(error.localizedDescription)"
        }

        isProcessing = false
    }

    /// Demonstrates safe transformation
    public func transformData<T: Sendable, R: Sendable>(
        data: [T],
        transform: @Sendable @escaping (T) -> R
    ) async {
        isProcessing = true
        error = nil

        do {
            let result = try await useCase.transformElements(data, transform: transform)
            lastResult = "Transformed \(result.values.count) elements in \(result.accessTimeNanos)ns"
            statistics = await useCase.analyzeMemoryRegion(data: data)
        } catch {
            self.error = error
            lastResult = "Error: \(error.localizedDescription)"
        }

        isProcessing = false
    }

    /// Demonstrates safe range extraction
    public func extractRange(from data: [Int], range: Range<Int>) async {
        isProcessing = true
        error = nil

        do {
            let extracted = try await useCase.extractSubrange(from: data, range: range)
            lastResult = "Extracted \(extracted.count) elements: \(extracted)"
        } catch {
            self.error = error
            lastResult = "Error: \(error.localizedDescription)"
        }

        isProcessing = false
    }

    /// Clears current state
    public func reset() {
        statistics = nil
        lastResult = ""
        error = nil
    }
}
