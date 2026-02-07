import SwiftUI

struct FilterSheetView: View {
    @Binding var selectedGenres: Set<VinylRecord.Genre>
    @Binding var selectedConditions: Set<VinylRecord.Condition>
    @Binding var sortOrder: SortOrder
    @Environment(\.dismiss) private var dismiss

    enum SortOrder: String, CaseIterable, Identifiable {
        case titleAsc = "Title A→Z"
        case titleDesc = "Title Z→A"
        case yearDesc = "Newest First"
        case yearAsc = "Oldest First"
        case artistAsc = "Artist A→Z"

        var id: String { rawValue }
    }

    var body: some View {
        NavigationStack {
            List {
                sortSection
                genreSection
                conditionSection
            }
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                        .fontWeight(.semibold)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Reset") { resetFilters() }
                        .foregroundStyle(.red)
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }

    // MARK: - Sections

    private var sortSection: some View {
        Section("Sort By") {
            ForEach(SortOrder.allCases) { order in
                Button {
                    sortOrder = order
                } label: {
                    HStack {
                        Text(order.rawValue)
                            .foregroundStyle(.primary)
                        Spacer()
                        if sortOrder == order {
                            Image(systemName: "checkmark")
                                .foregroundStyle(.accent)
                                .fontWeight(.semibold)
                        }
                    }
                }
            }
        }
    }

    private var genreSection: some View {
        Section("Genre") {
            ForEach(VinylRecord.Genre.allCases) { genre in
                Button {
                    toggleGenre(genre)
                } label: {
                    HStack {
                        Text(genre.rawValue)
                            .foregroundStyle(.primary)
                        Spacer()
                        if selectedGenres.contains(genre) {
                            Image(systemName: "checkmark")
                                .foregroundStyle(.accent)
                                .fontWeight(.semibold)
                        }
                    }
                }
            }
        }
    }

    private var conditionSection: some View {
        Section("Condition") {
            ForEach(VinylRecord.Condition.allCases) { condition in
                Button {
                    toggleCondition(condition)
                } label: {
                    HStack {
                        Text(condition.rawValue)
                            .foregroundStyle(.primary)
                        Spacer()
                        if selectedConditions.contains(condition) {
                            Image(systemName: "checkmark")
                                .foregroundStyle(.accent)
                                .fontWeight(.semibold)
                        }
                    }
                }
            }
        }
    }

    // MARK: - Actions

    private func toggleGenre(_ genre: VinylRecord.Genre) {
        if selectedGenres.contains(genre) {
            selectedGenres.remove(genre)
        } else {
            selectedGenres.insert(genre)
        }
    }

    private func toggleCondition(_ condition: VinylRecord.Condition) {
        if selectedConditions.contains(condition) {
            selectedConditions.remove(condition)
        } else {
            selectedConditions.insert(condition)
        }
    }

    private func resetFilters() {
        selectedGenres.removeAll()
        selectedConditions.removeAll()
        sortOrder = .titleAsc
    }
}

#Preview {
    FilterSheetView(
        selectedGenres: .constant([]),
        selectedConditions: .constant([]),
        sortOrder: .constant(.titleAsc)
    )
}
