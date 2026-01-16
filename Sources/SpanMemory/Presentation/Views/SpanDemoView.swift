// MARK: - Presentation/Views/SpanDemoView.swift

import SwiftUI

/// @author Dambert Muñoz
/// Demo view showing Span operations
public struct SpanDemoView: View {

    // MARK: - State

    @State private var viewModel: SpanViewModel

    // MARK: - Init

    public init(viewModel: SpanViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    // MARK: - Body

    public var body: some View {
        NavigationStack {
            List {
                resultSection
                statisticsSection
                actionsSection
            }
            .navigationTitle("Span Memory Demo")
            .overlay {
                if viewModel.isProcessing {
                    ProgressView()
                        .scaleEffect(1.5)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.ultraThinMaterial)
                }
            }
        }
    }

    // MARK: - Sections

    @ViewBuilder
    private var resultSection: some View {
        Section("Result") {
            if !viewModel.lastResult.isEmpty {
                Text(viewModel.lastResult)
                    .font(.system(.body, design: .monospaced))
            } else {
                Text("No results yet")
                    .foregroundStyle(.secondary)
            }
        }
    }

    @ViewBuilder
    private var statisticsSection: some View {
        if let stats = viewModel.statistics {
            Section("Memory Statistics") {
                LabeledContent("Elements", value: "\(stats.elementsAccessed)")
                LabeledContent("Bounds Checks", value: "\(stats.boundsChecks)")
                LabeledContent("Memory Footprint", value: "\(stats.memoryFootprint) bytes")
                LabeledContent("Valid", value: stats.isValid ? "Yes" : "No")
            }
        }
    }

    @ViewBuilder
    private var actionsSection: some View {
        Section("Actions") {
            Button("Compute Sum (1...1000)") {
                Task {
                    await viewModel.computeSum(data: Array(1...1000))
                }
            }

            Button("Transform Elements") {
                Task {
                    await viewModel.transformData(
                        data: Array(1...100),
                        transform: { $0 * 2 }
                    )
                }
            }

            Button("Extract Range [10..<20]") {
                Task {
                    await viewModel.extractRange(
                        from: Array(0..<100),
                        range: 10..<20
                    )
                }
            }

            Button("Test Out of Bounds") {
                Task {
                    await viewModel.extractRange(
                        from: Array(0..<10),
                        range: 5..<20
                    )
                }
            }
            .foregroundStyle(.red)

            Button("Reset") {
                viewModel.reset()
            }
            .foregroundStyle(.secondary)
        }
    }
}
