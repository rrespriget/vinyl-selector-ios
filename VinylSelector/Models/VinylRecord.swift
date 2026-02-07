import Foundation

struct VinylRecord: Identifiable, Hashable {
    let id: UUID
    let title: String
    let artist: String
    let coverName: String      // Asset image name or SF Symbol fallback
    let year: Int
    let genre: Genre
    let condition: Condition

    enum Genre: String, CaseIterable, Identifiable {
        case rock = "Rock"
        case jazz = "Jazz"
        case electronic = "Electronic"
        case hiphop = "Hip-Hop"
        case classical = "Classical"
        case soul = "Soul"
        case pop = "Pop"
        case other = "Other"

        var id: String { rawValue }
    }

    enum Condition: String, CaseIterable, Identifiable {
        case mint = "Mint"
        case nearMint = "Near Mint"
        case veryGood = "Very Good"
        case good = "Good"
        case fair = "Fair"

        var id: String { rawValue }

        var shortLabel: String {
            switch self {
            case .mint: return "M"
            case .nearMint: return "NM"
            case .veryGood: return "VG"
            case .good: return "G"
            case .fair: return "F"
            }
        }
    }
}

// MARK: - Sample Data

extension VinylRecord {
    static let samples: [VinylRecord] = [
        VinylRecord(id: UUID(), title: "Abbey Road", artist: "The Beatles", coverName: "cover_abbey_road", year: 1969, genre: .rock, condition: .nearMint),
        VinylRecord(id: UUID(), title: "Kind of Blue", artist: "Miles Davis", coverName: "cover_kind_of_blue", year: 1959, genre: .jazz, condition: .mint),
        VinylRecord(id: UUID(), title: "Random Access Memories", artist: "Daft Punk", coverName: "cover_ram", year: 2013, genre: .electronic, condition: .veryGood),
        VinylRecord(id: UUID(), title: "To Pimp a Butterfly", artist: "Kendrick Lamar", coverName: "cover_tpab", year: 2015, genre: .hiphop, condition: .mint),
        VinylRecord(id: UUID(), title: "Rumours", artist: "Fleetwood Mac", coverName: "cover_rumours", year: 1977, genre: .rock, condition: .good),
        VinylRecord(id: UUID(), title: "A Love Supreme", artist: "John Coltrane", coverName: "cover_love_supreme", year: 1965, genre: .jazz, condition: .nearMint),
        VinylRecord(id: UUID(), title: "What's Going On", artist: "Marvin Gaye", coverName: "cover_whats_going_on", year: 1971, genre: .soul, condition: .veryGood),
        VinylRecord(id: UUID(), title: "Homework", artist: "Daft Punk", coverName: "cover_homework", year: 1997, genre: .electronic, condition: .good),
        VinylRecord(id: UUID(), title: "The Dark Side of the Moon", artist: "Pink Floyd", coverName: "cover_dsotm", year: 1973, genre: .rock, condition: .mint),
        VinylRecord(id: UUID(), title: "Thriller", artist: "Michael Jackson", coverName: "cover_thriller", year: 1982, genre: .pop, condition: .nearMint),
        VinylRecord(id: UUID(), title: "Goldberg Variations", artist: "Glenn Gould", coverName: "cover_goldberg", year: 1956, genre: .classical, condition: .fair),
        VinylRecord(id: UUID(), title: "Innervisions", artist: "Stevie Wonder", coverName: "cover_innervisions", year: 1973, genre: .soul, condition: .veryGood),
    ]
}
