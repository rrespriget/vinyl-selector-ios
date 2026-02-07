import SwiftUI

struct VinylDetailView: View {
    let record: VinylRecord
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(spacing: 28) {
                coverSection
                infoSection
                detailsGrid
                Spacer(minLength: 40)
            }
            .padding(.horizontal, 24)
            .padding(.top, 8)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(record.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Cover

    private var coverSection: some View {
        Group {
            if let uiImage = UIImage(named: record.coverName) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFit()
            } else {
                ZStack {
                    LinearGradient(
                        colors: placeholderColors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    Image(systemName: "opticaldisc.fill")
                        .font(.system(size: 64))
                        .foregroundStyle(.white.opacity(0.6))
                }
                .aspectRatio(1, contentMode: .fit)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(
            color: .black.opacity(colorScheme == .dark ? 0.5 : 0.15),
            radius: 16, x: 0, y: 8
        )
        .padding(.top, 12)
    }

    // MARK: - Title & Artist

    private var infoSection: some View {
        VStack(spacing: 6) {
            Text(record.title)
                .font(.system(.title2, design: .serif, weight: .bold))
                .multilineTextAlignment(.center)

            Text(record.artist)
                .font(.system(.title3, design: .default, weight: .regular))
                .foregroundStyle(.secondary)
        }
    }

    // MARK: - Details grid

    private var detailsGrid: some View {
        LazyVGrid(
            columns: [GridItem(.flexible()), GridItem(.flexible())],
            spacing: 14
        ) {
            detailChip(label: "Year", value: "\(record.year)")
            detailChip(label: "Genre", value: record.genre.rawValue)
            detailChip(label: "Condition", value: record.condition.rawValue)
            detailChip(label: "Format", value: "12\" LP")
        }
    }

    private func detailChip(label: String, value: String) -> some View {
        VStack(spacing: 4) {
            Text(label.uppercased())
                .font(.system(.caption2, design: .rounded, weight: .semibold))
                .foregroundStyle(.secondary)
            Text(value)
                .font(.system(.callout, design: .default, weight: .medium))
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }

    private var placeholderColors: [Color] {
        switch record.genre {
        case .rock:        return [.orange, .red]
        case .jazz:        return [.blue, .indigo]
        case .electronic:  return [.cyan, .purple]
        case .hiphop:      return [.yellow, .orange]
        case .classical:   return [.gray, .brown]
        case .soul:        return [.pink, .purple]
        case .pop:         return [.mint, .teal]
        case .other:       return [.gray, .secondary]
        }
    }
}

#Preview {
    NavigationStack {
        VinylDetailView(record: VinylRecord.samples[0])
    }
}
