// MARK: - Domain/Entities/MemoryRegion.swift

/// @author Dambert Muñoz
/// Represents a contiguous memory region with metadata
public struct MemoryRegion: Sendable, Equatable {

    // MARK: - Properties

    /// The starting address offset
    public let startOffset: Int

    /// The number of elements in the region
    public let count: Int

    /// Size in bytes of each element
    public let elementSize: Int

    /// Total size in bytes
    public var totalBytes: Int {
        count * elementSize
    }

    // MARK: - Init

    public init(startOffset: Int, count: Int, elementSize: Int) {
        self.startOffset = startOffset
        self.count = count
        self.elementSize = elementSize
    }
}

// MARK: - MemoryAccessResult

/// @author Dambert Muñoz
/// Result of a memory access operation
public struct MemoryAccessResult<T: Sendable>: Sendable {

    /// The accessed values
    public let values: [T]

    /// Time taken for the operation in nanoseconds
    public let accessTimeNanos: UInt64

    /// Whether bounds checking was performed
    public let boundsChecked: Bool

    public init(values: [T], accessTimeNanos: UInt64, boundsChecked: Bool) {
        self.values = values
        self.accessTimeNanos = accessTimeNanos
        self.boundsChecked = boundsChecked
    }
}

// MARK: - SpanStatistics

/// @author Dambert Muñoz
/// Statistics about Span operations
public struct SpanStatistics: Sendable, Equatable {

    /// Number of elements accessed
    public let elementsAccessed: Int

    /// Number of bounds checks performed
    public let boundsChecks: Int

    /// Memory footprint in bytes
    public let memoryFootprint: Int

    /// Whether the span is currently valid
    public let isValid: Bool

    public init(
        elementsAccessed: Int,
        boundsChecks: Int,
        memoryFootprint: Int,
        isValid: Bool
    ) {
        self.elementsAccessed = elementsAccessed
        self.boundsChecks = boundsChecks
        self.memoryFootprint = memoryFootprint
        self.isValid = isValid
    }
}
