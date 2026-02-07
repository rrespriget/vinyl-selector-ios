import Foundation
import SwiftUI

@Observable
final class CollectionViewModel {

    // MARK: - State

    var records: [VinylRecord] = VinylRecord.samples
    var searchText: String = ""
    var showFilters: Bool = false
    var selectedGenres: Set<VinylRecord.Genre> = []
    var selectedConditions: Set<VinylRecord.Condition> = []
    var sortOrder: FilterSheetView.SortOrder = .titleAsc

    // MARK: - Computed

    var filteredRecords: [VinylRecord] {
        var result = records

        // Search
        if !searchText.isEmpty {
            let query = searchText.lowercased()
            result = result.filter {
                $0.title.lowercased().contains(query) ||
                $0.artist.lowercased().contains(query)
            }
        }

        // Genre filter
        if !selectedGenres.isEmpty {
            result = result.filter { selectedGenres.contains($0.genre) }
        }

        // Condition filter
        if !selectedConditions.isEmpty {
            result = result.filter { selectedConditions.contains($0.condition) }
        }

        // Sort
        switch sortOrder {
        case .titleAsc:
            result.sort { $0.title.localizedCompare($1.title) == .orderedAscending }
        case .titleDesc:
            result.sort { $0.title.localizedCompare($1.title) == .orderedDescending }
        case .yearDesc:
            result.sort { $0.year > $1.year }
        case .yearAsc:
            result.sort { $0.year < $1.year }
        case .artistAsc:
            result.sort { $0.artist.localizedCompare($1.artist) == .orderedAscending }
        }

        return result
    }

    var activeFilterCount: Int {
        var count = 0
        if !selectedGenres.isEmpty { count += selectedGenres.count }
        if !selectedConditions.isEmpty { count += selectedConditions.count }
        if sortOrder != .titleAsc { count += 1 }
        return count
    }
}
