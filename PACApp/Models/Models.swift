import Foundation
import UIKit

// MARK: - Competition Day

enum CompetitionDay: String, CaseIterable, Identifiable, Codable {
    case friday = "Friday, March 6"
    case saturday = "Saturday, March 7"
    case sunday = "Sunday, March 8"

    var id: String { rawValue }

    var shortName: String {
        switch self {
        case .friday: return "Fri 3/6"
        case .saturday: return "Sat 3/7"
        case .sunday: return "Sun 3/8"
        }
    }

    var date: Date {
        let calendar = Calendar.current
        var c = DateComponents()
        c.year = 2026; c.month = 3
        switch self {
        case .friday:   c.day = 6
        case .saturday: c.day = 7
        case .sunday:   c.day = 8
        }
        return calendar.date(from: c)!
    }
}

// MARK: - Performance

struct Performance: Identifiable, Hashable {
    let id: String
    let number: Int?
    let title: String
    let performers: [String]
    let day: CompetitionDay
    let time: Date
    let isEvent: Bool

    var timeString: String {
        let f = DateFormatter()
        f.dateFormat = "h:mm a"
        f.amSymbol = "AM"
        f.pmSymbol = "PM"
        return f.string(from: time)
    }

    var displayTitle: String {
        if let n = number {
            return "#\(n) \"\(title)\""
        }
        return title
    }

    var performerList: String {
        performers.joined(separator: ", ")
    }

    static func == (lhs: Performance, rhs: Performance) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

// MARK: - Message

struct Message: Identifiable {
    let id: String
    let authorName: String
    let text: String
    let timestamp: Date

    var timeString: String {
        let f = DateFormatter()
        f.dateStyle = .none
        f.timeStyle = .short
        return f.string(from: timestamp)
    }
}

// MARK: - Shared Photo

struct SharedPhoto: Identifiable {
    let id: String
    let authorName: String
    let caption: String
    let timestamp: Date
    var image: UIImage?
    var isLoading: Bool = false

    var timeString: String {
        let f = DateFormatter()
        f.dateStyle = .short
        f.timeStyle = .short
        return f.string(from: timestamp)
    }
}
