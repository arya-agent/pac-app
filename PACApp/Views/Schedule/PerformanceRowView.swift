import SwiftUI

struct PerformanceRowView: View {
    let performance: Performance
    @Environment(AppViewModel.self) private var appVM

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Time column
            VStack(alignment: .trailing, spacing: 2) {
                Text(performance.timeString)
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(.secondary)
                    .frame(width: 64, alignment: .trailing)
                if let num = performance.number {
                    Text("#\(num)")
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                        .frame(width: 64, alignment: .trailing)
                }
            }
            .padding(.top, 2)

            // Content column
            VStack(alignment: .leading, spacing: 3) {
                if performance.isEvent {
                    Text(performance.title)
                        .font(.subheadline)
                        .italic()
                        .foregroundStyle(.secondary)
                } else {
                    Text("\"\(performance.title)\"")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)
                    if !performance.performers.isEmpty {
                        Text(performance.performerList)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(2)
                    }
                }
            }

            Spacer()

            // Favorite button (only for actual performances)
            if !performance.isEvent {
                Button {
                    appVM.toggleFavorite(performance)
                } label: {
                    Image(systemName: appVM.isFavorite(performance) ? "heart.fill" : "heart")
                        .foregroundStyle(appVM.isFavorite(performance) ? .red : .secondary)
                        .font(.system(size: 18))
                }
                .buttonStyle(.plain)
                .padding(.top, 2)
            }
        }
        .padding(.vertical, 4)
        .contentShape(Rectangle())
    }
}
