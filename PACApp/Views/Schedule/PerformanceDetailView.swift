import SwiftUI

struct PerformanceDetailView: View {
    let performance: Performance
    @Environment(AppViewModel.self) private var appVM
    @Environment(ScheduleViewModel.self) private var scheduleVM

    var body: some View {
        List {
            Section {
                if let num = performance.number {
                    LabeledContent("Number", value: "#\(num)")
                }
                LabeledContent("Day", value: performance.day.rawValue)
                LabeledContent("Time", value: performance.timeString)
            }

            if !performance.performers.isEmpty {
                Section("Performers") {
                    ForEach(performance.performers, id: \.self) { name in
                        NavigationLink {
                            PerformerScheduleView(name: name)
                        } label: {
                            Label(name, systemImage: "person")
                        }
                    }
                }
            }

            if !performance.isEvent {
                Section {
                    Button {
                        appVM.toggleFavorite(performance)
                    } label: {
                        Label(
                            appVM.isFavorite(performance) ? "Remove from Favorites" : "Add to Favorites",
                            systemImage: appVM.isFavorite(performance) ? "heart.slash" : "heart"
                        )
                        .foregroundStyle(appVM.isFavorite(performance) ? .red : .accentColor)
                    }
                }
            }
        }
        .navigationTitle(performance.isEvent ? performance.title : "\"\(performance.title)\"")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            if !performance.isEvent {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        appVM.toggleFavorite(performance)
                    } label: {
                        Image(systemName: appVM.isFavorite(performance) ? "heart.fill" : "heart")
                            .foregroundStyle(appVM.isFavorite(performance) ? .red : .primary)
                    }
                }
            }
        }
    }
}

struct PerformerScheduleView: View {
    let name: String
    @Environment(ScheduleViewModel.self) private var scheduleVM

    var performances: [Performance] {
        scheduleVM.performancesForPerformer(name)
    }

    var body: some View {
        List {
            ForEach(CompetitionDay.allCases) { day in
                let dayPerfs = performances.filter { $0.day == day }
                if !dayPerfs.isEmpty {
                    Section(day.rawValue) {
                        ForEach(dayPerfs) { perf in
                            NavigationLink {
                                PerformanceDetailView(performance: perf)
                            } label: {
                                PerformanceRowView(performance: perf)
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle(name)
        .overlay {
            if performances.isEmpty {
                ContentUnavailableView(
                    "No Performances",
                    systemImage: "calendar.badge.exclamationmark",
                    description: Text("\(name) has no listed performances.")
                )
            }
        }
    }
}
