import SwiftUI

struct NowPlayingView: View {
    @State private var now = Date()
    @Environment(AppViewModel.self) private var appVM

    private let timer = Timer.publish(every: 30, on: .main, in: .common).autoconnect()

    private var currentPerformance: Performance? {
        let sorted = ScheduleData.allPerformances
        for (i, perf) in sorted.enumerated() {
            guard !perf.isEvent else { continue }
            let nextTime = sorted.dropFirst(i + 1).first(where: { !$0.isEvent })?.time
                ?? perf.time.addingTimeInterval(10 * 60)
            if now >= perf.time && now < nextTime {
                return perf
            }
        }
        return nil
    }

    private var upcomingPerformances: [Performance] {
        ScheduleData.allPerformances
            .filter { !$0.isEvent && $0.time > now }
            .prefix(8)
            .map { $0 }
    }

    private var nextEvent: Performance? {
        ScheduleData.allPerformances.first { $0.time > now }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    currentCard
                    upcomingSection
                }
                .padding()
            }
            .navigationTitle("Now Playing")
            .onReceive(timer) { _ in now = Date() }
        }
    }

    @ViewBuilder
    private var currentCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("On Stage Now", systemImage: "music.note")
                .font(.headline)
                .foregroundStyle(.secondary)

            if let perf = currentPerformance {
                VStack(alignment: .leading, spacing: 6) {
                    Text("\"\(perf.title)\"")
                        .font(.title2.bold())
                    if let num = perf.number {
                        Text("Performance #\(num)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    if !perf.performers.isEmpty {
                        Text(perf.performerList)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    HStack {
                        Image(systemName: "clock")
                        Text(perf.timeString)
                    }
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            } else if let next = nextEvent {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Nothing on stage right now")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                    Text("Next: \(next.displayTitle)")
                        .font(.subheadline)
                    Text("at \(next.timeString)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            } else {
                Text("Competition has ended – see you next year!")
                    .font(.title3)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    @ViewBuilder
    private var upcomingSection: some View {
        if !upcomingPerformances.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                Label("Coming Up", systemImage: "clock.arrow.circlepath")
                    .font(.headline)
                    .foregroundStyle(.secondary)

                ForEach(upcomingPerformances) { perf in
                    NavigationLink {
                        PerformanceDetailView(performance: perf)
                            .environment(appVM)
                            .environment(ScheduleViewModel())
                    } label: {
                        HStack(spacing: 12) {
                            Text(perf.timeString)
                                .font(.caption.monospacedDigit())
                                .foregroundStyle(.secondary)
                                .frame(width: 64, alignment: .trailing)

                            VStack(alignment: .leading, spacing: 2) {
                                Text("\"\(perf.title)\"")
                                    .font(.subheadline.weight(.medium))
                                    .foregroundStyle(.primary)
                                if !perf.performers.isEmpty {
                                    Text(perf.performerList)
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                        .lineLimit(1)
                                }
                            }

                            Spacer()

                            if appVM.isFavorite(perf) {
                                Image(systemName: "heart.fill")
                                    .foregroundStyle(.red)
                                    .font(.caption)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                    .buttonStyle(.plain)

                    if perf.id != upcomingPerformances.last?.id {
                        Divider()
                    }
                }
            }
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}
