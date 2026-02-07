import SwiftUI

struct CollectionView: View {
    @State private var viewModel = CollectionViewModel()
    @Namespace private var namespace

    /// Two-column grid tuned for iPhone 15 (393pt width)
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                header
                grid
            }
            .background(Color(.systemGroupedBackground))
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Search title or artist…"
            )
            .navigationTitle("Collection")
            .toolbar { toolbarContent }
            .sheet(isPresented: $viewModel.showFilters) {
                FilterSheetView(
                    selectedGenres: $viewModel.selectedGenres,
                    selectedConditions: $viewModel.selectedConditions,
                    sortOrder: $viewModel.sortOrder
                )
            }
        }
    }

    // MARK: - Header

    private var header: some View {
        HStack {
            Text("\(viewModel.filteredRecords.count) records")
                .font(.system(.footnote, design: .rounded, weight: .medium))
                .foregroundStyle(.secondary)
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.top, 4)
        .padding(.bottom, 2)
    }

    // MARK: - Grid

    private var grid: some View {
        LazyVGrid(columns: columns, spacing: 20) {
            ForEach(viewModel.filteredRecords) { record in
                NavigationLink(value: record) {
                    VinylCardView(record: record)
                }
                .buttonStyle(.plain)
                .transition(.opacity.combined(with: .scale(scale: 0.95)))
            }
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 32)
        .animation(.smooth(duration: 0.3), value: viewModel.filteredRecords)
        .navigationDestination(for: VinylRecord.self) { record in
            VinylDetailView(record: record)
        }
    }

    // MARK: - Toolbar

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .topBarTrailing) {
            Button {
                viewModel.showFilters = true
            } label: {
                Image(systemName: viewModel.activeFilterCount > 0
                      ? "line.3.horizontal.decrease.circle.fill"
                      : "line.3.horizontal.decrease.circle")
                .symbolRenderingMode(.hierarchical)
                .font(.title3)
            }
            .overlay(filterBadge, alignment: .topTrailing)
        }
    }

    @ViewBuilder
    private var filterBadge: some View {
        if viewModel.activeFilterCount > 0 {
            Text("\(viewModel.activeFilterCount)")
                .font(.system(.caption2, design: .rounded, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 18, height: 18)
                .background(.red, in: Circle())
                .offset(x: 6, y: -6)
        }
    }
}

#Preview {
    CollectionView()
}
