// MARK: - Core/Protocols/SafeMemoryAccessible.swift

/// @author Dambert Muñoz
/// Protocol for types that provide safe memory access
public protocol SafeMemoryAccessible {

    associatedtype Element

    /// Number of elements
    var count: Int { get }

    /// Whether the memory is valid for access
    var isValid: Bool { get }

    /// Safely access element at index with bounds checking
    func element(at index: Int) throws -> Element

    /// Iterate over all elements safely
    func forEach(_ body: (Element) throws -> Void) rethrows
}

// MARK: - ContiguousMemoryProvider

/// @author Dambert Muñoz
/// Protocol for types that can provide contiguous memory access
public protocol ContiguousMemoryProvider {

    associatedtype Element

    /// Size of each element in bytes
    var elementStride: Int { get }

    /// Total memory footprint in bytes
    var memoryFootprint: Int { get }

    /// Whether elements are stored contiguously
    var isContiguous: Bool { get }
}
