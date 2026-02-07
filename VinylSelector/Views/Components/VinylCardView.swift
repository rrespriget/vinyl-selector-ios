import SwiftUI

struct VinylCardView: View {
    let record: VinylRecord
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Cover artwork — 1:1 ratio
            coverImage
                .frame(maxWidth: .infinity)
                .aspectRatio(1, contentMode: .fit)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                .overlay(conditionBadge, alignment: .topTrailing)
                .shadow(
                    color: .black.opacity(colorScheme == .dark ? 0.4 : 0.12),
                    radius: 8, x: 0, y: 4
                )

            // Title + Artist
            VStack(alignment: .leading, spacing: 3) {
                Text(record.title)
                    .font(.system(.subheadline, design: .serif, weight: .semibold))
                    .lineLimit(1)
                    .foregroundStyle(.primary)

                Text(record.artist)
                    .font(.system(.caption, design: .default, weight: .regular))
                    .lineLimit(1)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 2)
        }
        .padding(6)
        .background(cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    // MARK: - Sub-views

    @ViewBuilder
    private var coverImage: some View {
        if let uiImage = UIImage(named: record.coverName) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
        } else {
            // Fallback gradient placeholder with vinyl icon
            ZStack {
                LinearGradient(
                    colors: placeholderColors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                Image(systemName: "opticaldisc.fill")
                    .font(.system(size: 36))
                    .foregroundStyle(.white.opacity(0.7))
            }
        }
    }

    private var conditionBadge: some View {
        Text(record.condition.shortLabel)
            .font(.system(.caption2, design: .rounded, weight: .bold))
            .padding(.horizontal, 7)
            .padding(.vertical, 3)
            .background(.ultraThinMaterial, in: Capsule())
            .padding(8)
    }

    private var cardBackground: some View {
        RoundedRectangle(cornerRadius: 18, style: .continuous)
            .fill(colorScheme == .dark
                  ? Color(.systemGray6)
                  : Color.white)
            .shadow(
                color: .black.opacity(colorScheme == .dark ? 0.3 : 0.06),
                radius: 4, x: 0, y: 2
            )
    }

    /// Deterministic gradient based on the record's genre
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

// MARK: - Preview

#Preview("Light") {
    VinylCardView(record: VinylRecord.samples[0])
        .frame(width: 180)
        .padding()
}

#Preview("Dark") {
    VinylCardView(record: VinylRecord.samples[2])
        .frame(width: 180)
        .padding()
        .preferredColorScheme(.dark)
}
