import SwiftUI

struct FavoritesView: View {
    @Environment(AppViewModel.self) private var appVM
    @Environment(ScheduleViewModel.self) private var scheduleVM
    @State private var showSettings = false

    var body: some View {
        NavigationStack {
            Group {
                if appVM.favoritePerformances.isEmpty {
                    ContentUnavailableView(
                        "No Favorites Yet",
                        systemImage: "heart.slash",
                        description: Text("Tap the heart icon on any performance to save it here.")
                    )
                } else {
                    favoritesList
                }
            }
            .navigationTitle("Favorites")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "person.circle")
                    }
                }
            }
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
        }
    }

    private var favoritesList: some View {
        List {
            ForEach(CompetitionDay.allCases) { day in
                let dayFavs = appVM.favoritePerformances.filter { $0.day == day }
                if !dayFavs.isEmpty {
                    Section(day.rawValue) {
                        ForEach(dayFavs) { perf in
                            NavigationLink {
                                PerformanceDetailView(performance: perf)
                            } label: {
                                PerformanceRowView(performance: perf)
                            }
                        }
                        .onDelete { indexSet in
                            for idx in indexSet {
                                appVM.toggleFavorite(dayFavs[idx])
                            }
                        }
                    }
                }
            }
        }
    }
}
