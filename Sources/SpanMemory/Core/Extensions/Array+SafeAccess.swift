// MARK: - Core/Extensions/Array+SafeAccess.swift

/// @author Dambert Muñoz
/// Safe memory access extensions for Array

extension Array: SafeMemoryAccessible {

    public var isValid: Bool { true }

    public func element(at index: Int) throws -> Element {
        guard indices.contains(index) else {
            throw SpanError.outOfBounds(
                requested: index..<(index + 1),
                available: 0..<count
            )
        }
        return self[index]
    }
}

extension Array: ContiguousMemoryProvider {

    public var elementStride: Int {
        MemoryLayout<Element>.stride
    }

    public var memoryFootprint: Int {
        count * elementStride
    }

    public var isContiguous: Bool { true }
}

// MARK: - Safe Range Access

extension Array {

    /// @author Dambert Muñoz
    /// Safely extracts a subrange with bounds validation
    /// - Parameter range: The range to extract
    /// - Returns: Array containing elements in range
    /// - Throws: SpanError.outOfBounds if range is invalid
    public func safeSlice(_ range: Range<Int>) throws -> [Element] {
        guard range.lowerBound >= 0,
              range.upperBound <= count else {
            throw SpanError.outOfBounds(
                requested: range,
                available: 0..<count
            )
        }
        return Array(self[range])
    }

    /// @author Dambert Muñoz
    /// Performs a safe transformation on all elements
    /// - Parameter transform: Transformation closure
    /// - Returns: Transformed array
    public func safeMap<T>(_ transform: (Element) throws -> T) rethrows -> [T] {
        var result: [T] = []
        result.reserveCapacity(count)

        for index in indices {
            try result.append(transform(self[index]))
        }

        return result
    }
}
