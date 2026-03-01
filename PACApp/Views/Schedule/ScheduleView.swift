import SwiftUI

struct ScheduleView: View {
    @Environment(ScheduleViewModel.self) private var vm
    @Environment(AppViewModel.self) private var appVM

    var body: some View {
        @Bindable var vm = vm
        NavigationStack {
            VStack(spacing: 0) {
                // Day picker (hidden when searching across all days)
                if !vm.isSearching {
                    Picker("Day", selection: $vm.selectedDay) {
                        ForEach(CompetitionDay.allCases) { day in
                            Text(day.shortName).tag(day)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                }

                if vm.displayedPerformances.isEmpty {
                    ContentUnavailableView.search(text: vm.searchText)
                } else if vm.isSearching {
                    searchResultsList
                } else {
                    performanceList(for: vm.selectedDay)
                }
            }
            .navigationTitle("PAC 2026 Schedule")
            .searchable(text: $vm.searchText,
                        prompt: "Search by song, performer…")
        }
    }

    private func performanceList(for day: CompetitionDay) -> some View {
        List {
            ForEach(vm.displayedPerformances) { perf in
                NavigationLink {
                    PerformanceDetailView(performance: perf)
                } label: {
                    PerformanceRowView(performance: perf)
                }
                .listRowBackground(rowBackground(for: perf))
            }
        }
        .listStyle(.plain)
    }

    private var searchResultsList: some View {
        List {
            ForEach(vm.searchResultDays) { day in
                Section(day.rawValue) {
                    ForEach(vm.performances(for: day)) { perf in
                        NavigationLink {
                            PerformanceDetailView(performance: perf)
                        } label: {
                            PerformanceRowView(performance: perf)
                        }
                        .listRowBackground(rowBackground(for: perf))
                    }
                }
            }
        }
        .listStyle(.insetGrouped)
    }

    private func rowBackground(for perf: Performance) -> Color? {
        perf.isEvent ? Color(.systemGroupedBackground) : nil
    }
}
