// MARK: - Tests/SpanMemoryTests/SpanUseCaseTests.swift

import Testing
@testable import SpanMemory

/// @author Dambert Muñoz
/// Tests for SpanUseCase
@Suite("SpanUseCase Tests")
struct SpanUseCaseTests {

    // MARK: - Setup

    private func makeSUT() -> SpanUseCaseProtocol {
        let repository = SpanRepositoryImpl()
        return SpanUseCase(repository: repository)
    }

    // MARK: - Sum Tests

    @Test("Sum computes correctly for empty array")
    func testSumEmpty() async throws {
        let sut = makeSUT()
        let result = try await sut.sumElements([])
        #expect(result == 0)
    }

    @Test("Sum computes correctly for single element")
    func testSumSingle() async throws {
        let sut = makeSUT()
        let result = try await sut.sumElements([42])
        #expect(result == 42)
    }

    @Test("Sum computes correctly for multiple elements")
    func testSumMultiple() async throws {
        let sut = makeSUT()
        let result = try await sut.sumElements([1, 2, 3, 4, 5])
        #expect(result == 15)
    }

    @Test("Sum handles large arrays")
    func testSumLarge() async throws {
        let sut = makeSUT()
        let data = Array(1...10000)
        let result = try await sut.sumElements(data)
        let expected = (10000 * 10001) / 2
        #expect(result == expected)
    }

    // MARK: - Transform Tests

    @Test("Transform applies function to all elements")
    func testTransform() async throws {
        let sut = makeSUT()
        let result = try await sut.transformElements([1, 2, 3]) { $0 * 2 }
        #expect(result.values == [2, 4, 6])
        #expect(result.boundsChecked == true)
    }

    @Test("Transform records timing")
    func testTransformTiming() async throws {
        let sut = makeSUT()
        let result = try await sut.transformElements(Array(1...1000)) { $0 }
        #expect(result.accessTimeNanos > 0)
    }

    // MARK: - Subrange Tests

    @Test("Extract subrange returns correct elements")
    func testExtractSubrange() async throws {
        let sut = makeSUT()
        let data = Array(0..<100)
        let result = try await sut.extractSubrange(from: data, range: 10..<20)
        #expect(result == Array(10..<20))
    }

    @Test("Extract subrange throws on out of bounds")
    func testExtractOutOfBounds() async throws {
        let sut = makeSUT()
        let data = Array(0..<10)

        await #expect(throws: SpanError.self) {
            try await sut.extractSubrange(from: data, range: 5..<20)
        }
    }

    @Test("Extract empty range returns empty array")
    func testExtractEmpty() async throws {
        let sut = makeSUT()
        let result = try await sut.extractSubrange(from: [1, 2, 3], range: 1..<1)
        #expect(result.isEmpty)
    }

    // MARK: - Statistics Tests

    @Test("Statistics returns correct element count")
    func testStatisticsCount() async {
        let sut = makeSUT()
        let stats = await sut.analyzeMemoryRegion(data: Array(1...100))
        #expect(stats.elementsAccessed == 100)
        #expect(stats.isValid == true)
    }

    @Test("Statistics computes memory footprint")
    func testStatisticsMemory() async {
        let sut = makeSUT()
        let data = Array(1...10)
        let stats = await sut.analyzeMemoryRegion(data: data)
        let expectedSize = 10 * MemoryLayout<Int>.stride
        #expect(stats.memoryFootprint == expectedSize)
    }
}
