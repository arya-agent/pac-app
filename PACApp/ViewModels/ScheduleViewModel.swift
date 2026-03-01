import Foundation
import Observation

@Observable
final class ScheduleViewModel {
    var selectedDay: CompetitionDay = .friday
    var searchText: String = ""

    var isSearching: Bool { !searchText.isEmpty }

    var displayedPerformances: [Performance] {
        if isSearching {
            let q = searchText
            return ScheduleData.allPerformances.filter { p in
                p.performers.contains { $0.localizedCaseInsensitiveContains(q) }
                || p.title.localizedCaseInsensitiveContains(q)
            }
        }
        return ScheduleData.allPerformances.filter { $0.day == selectedDay }
    }

    var searchResultDays: [CompetitionDay] {
        guard isSearching else { return [] }
        return CompetitionDay.allCases.filter { day in
            displayedPerformances.contains { $0.day == day }
        }
    }

    func performances(for day: CompetitionDay) -> [Performance] {
        displayedPerformances.filter { $0.day == day }
    }

    func performancesForPerformer(_ name: String) -> [Performance] {
        ScheduleData.allPerformances
            .filter { $0.performers.contains(name) }
            .sorted { $0.time < $1.time }
    }
}
