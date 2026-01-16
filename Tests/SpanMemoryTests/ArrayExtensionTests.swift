// MARK: - Tests/SpanMemoryTests/ArrayExtensionTests.swift

import Testing
@testable import SpanMemory

/// @author Dambert Muñoz
/// Tests for Array safe access extensions
@Suite("Array Safe Access Tests")
struct ArrayExtensionTests {

    // MARK: - SafeMemoryAccessible Tests

    @Test("Element at valid index returns value")
    func testElementAtValidIndex() throws {
        let array = [10, 20, 30, 40, 50]
        let element = try array.element(at: 2)
        #expect(element == 30)
    }

    @Test("Element at negative index throws")
    func testElementAtNegativeIndex() {
        let array = [1, 2, 3]
        #expect(throws: SpanError.self) {
            try array.element(at: -1)
        }
    }

    @Test("Element at out of bounds throws")
    func testElementAtOutOfBounds() {
        let array = [1, 2, 3]
        #expect(throws: SpanError.self) {
            try array.element(at: 10)
        }
    }

    // MARK: - ContiguousMemoryProvider Tests

    @Test("Element stride is computed correctly")
    func testElementStride() {
        let intArray: [Int] = [1, 2, 3]
        #expect(intArray.elementStride == MemoryLayout<Int>.stride)

        let byteArray: [UInt8] = [1, 2, 3]
        #expect(byteArray.elementStride == MemoryLayout<UInt8>.stride)
    }

    @Test("Memory footprint is computed correctly")
    func testMemoryFootprint() {
        let array = [1, 2, 3, 4, 5]
        let expected = 5 * MemoryLayout<Int>.stride
        #expect(array.memoryFootprint == expected)
    }

    @Test("Arrays are contiguous")
    func testIsContiguous() {
        let array = [1, 2, 3]
        #expect(array.isContiguous == true)
    }

    // MARK: - Safe Slice Tests

    @Test("Safe slice returns correct elements")
    func testSafeSlice() throws {
        let array = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
        let slice = try array.safeSlice(3..<7)
        #expect(slice == [3, 4, 5, 6])
    }

    @Test("Safe slice throws on invalid range")
    func testSafeSliceInvalid() {
        let array = [1, 2, 3]
        #expect(throws: SpanError.self) {
            try array.safeSlice(0..<10)
        }
    }

    // MARK: - Safe Map Tests

    @Test("Safe map transforms all elements")
    func testSafeMap() {
        let array = [1, 2, 3, 4, 5]
        let result = array.safeMap { $0 * 10 }
        #expect(result == [10, 20, 30, 40, 50])
    }

    @Test("Safe map with string conversion")
    func testSafeMapStringConversion() {
        let array = [1, 2, 3]
        let result = array.safeMap { "Value: \($0)" }
        #expect(result == ["Value: 1", "Value: 2", "Value: 3"])
    }
}
