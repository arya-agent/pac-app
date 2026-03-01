import Foundation

struct ScheduleData {

    // Creates a Date in Central Time (Sioux City, IA) for March 2026
    private static func t(_ day: Int, _ hour: Int, _ minute: Int) -> Date {
        var c = DateComponents()
        c.timeZone = TimeZone(identifier: "America/Chicago")
        c.year = 2026
        c.month = 3
        c.day = day
        c.hour = hour
        c.minute = minute
        c.second = 0
        return Calendar.current.date(from: c)!
    }

    // swiftlint:disable function_body_length
    static let allPerformances: [Performance] = {

        // FRIDAY MARCH 6
        let fri: [Performance] = [
            .init(id: "p126",  number: 126, title: "Shake It Up",
                  performers: ["Annie Badgley", "Kadence Baetsle", "Nora Corning"],
                  day: .friday, time: t(6, 16, 48), isEvent: false),
            .init(id: "fri-awards-mini", number: nil,
                  title: "Awards – Mini Solo, D-T / Petite Solo, D-T",
                  performers: [], day: .friday, time: t(6, 17, 0), isEvent: true),
            .init(id: "p205",  number: 205, title: "All I Ask",
                  performers: ["Rory Douglas"],
                  day: .friday, time: t(6, 17, 12), isEvent: false),
            .init(id: "fri-end-1807", number: nil, title: "Session End / Break",
                  performers: [], day: .friday, time: t(6, 18, 7), isEvent: true),
            .init(id: "p209",  number: 209, title: "I'm Legit",
                  performers: ["Zoey Olsen"],
                  day: .friday, time: t(6, 18, 19), isEvent: false),
            .init(id: "fri-break-1931", number: nil, title: "PAC Break",
                  performers: [], day: .friday, time: t(6, 19, 31), isEvent: true),
            .init(id: "fri-callback-senior", number: nil,
                  title: "PAC Attack Call Back – Senior",
                  performers: [], day: .friday, time: t(6, 20, 21), isEvent: true),
            .init(id: "fri-awards-senior", number: nil, title: "Awards – Senior Solo",
                  performers: [], day: .friday, time: t(6, 20, 31), isEvent: true),
        ]

        // SATURDAY MARCH 7
        let sat: [Performance] = [
            .init(id: "p302",  number: 302, title: "Cruella",
                  performers: ["Cece Schealler"],
                  day: .saturday, time: t(7, 8, 36), isEvent: false),
            .init(id: "p303",  number: 303, title: "Girls",
                  performers: ["Ava Turnball"],
                  day: .saturday, time: t(7, 8, 39), isEvent: false),
            .init(id: "p306",  number: 306, title: "Mama, I'm A Big Girl Now",
                  performers: ["Grace Clark", "Makenzie Mulford", "Evelynn Tingwald"],
                  day: .saturday, time: t(7, 8, 48), isEvent: false),
            .init(id: "p310",  number: 310, title: "These Boots Are Made For Walking",
                  performers: ["Lillian Thygesen"],
                  day: .saturday, time: t(7, 9, 0), isEvent: false),
            .init(id: "p315",  number: 315, title: "Get Up",
                  performers: ["Callie Loftus"],
                  day: .saturday, time: t(7, 9, 15), isEvent: false),
            .init(id: "p316",  number: 316, title: "The Middle",
                  performers: ["Sydney Wessels"],
                  day: .saturday, time: t(7, 9, 18), isEvent: false),
            .init(id: "p321",  number: 321, title: "Wildside",
                  performers: ["Grace Clark"],
                  day: .saturday, time: t(7, 9, 33), isEvent: false),
            .init(id: "p322",  number: 322, title: "No One",
                  performers: ["Kacedy Keller"],
                  day: .saturday, time: t(7, 9, 36), isEvent: false),
            .init(id: "sat-break-0939", number: nil, title: "PAC Break",
                  performers: [], day: .saturday, time: t(7, 9, 39), isEvent: true),
            .init(id: "p330",  number: 330, title: "I Hope You Dance",
                  performers: ["Evelyn Johnson"],
                  day: .saturday, time: t(7, 10, 5), isEvent: false),
            .init(id: "p331",  number: 331, title: "Whodunit",
                  performers: ["Mae Harshbarger"],
                  day: .saturday, time: t(7, 10, 8), isEvent: false),
            .init(id: "p332",  number: 332, title: "The Real Slim Shady",
                  performers: ["Savannah Schaffer"],
                  day: .saturday, time: t(7, 10, 11), isEvent: false),
            .init(id: "sat-break-1035", number: nil, title: "PAC Break",
                  performers: [], day: .saturday, time: t(7, 10, 35), isEvent: true),
            .init(id: "sat-callback-junior", number: nil,
                  title: "PAC Attack Call Back – Junior",
                  performers: [], day: .saturday, time: t(7, 11, 13), isEvent: true),
            .init(id: "sat-awards-junior", number: nil,
                  title: "Awards – Junior Solo, D-T",
                  performers: [], day: .saturday, time: t(7, 11, 23), isEvent: true),
            .init(id: "p408",  number: 408, title: "Loco Papi",
                  performers: ["Kacedy Keller", "Callie Loftus", "Eden Petersen",
                               "Savannah Schaffer", "Lillian Thygesen"],
                  day: .saturday, time: t(7, 12, 30), isEvent: false),
            .init(id: "p414",  number: 414, title: "Elevator",
                  performers: ["Hannah Boes", "Avery Brandt", "Chloe Long", "Seneca Steele"],
                  day: .saturday, time: t(7, 12, 50), isEvent: false),
            .init(id: "p418",  number: 418, title: "Purple Hat",
                  performers: ["Evelyn Johnson", "Callie Loftus", "Cece Schealler",
                               "Lillian Thygesen", "Ava Turnball", "Sydney Wessels"],
                  day: .saturday, time: t(7, 13, 4), isEvent: false),
            .init(id: "p420",  number: 420, title: "Like This",
                  performers: ["Kinley Baetsle", "Hannah Boes", "Avery Brandt",
                               "Chloe Long", "Madelyn Nelson", "Eden Petersen",
                               "Savannah Schaffer"],
                  day: .saturday, time: t(7, 13, 11), isEvent: false),
            .init(id: "sat-break-1320", number: nil, title: "PAC Break",
                  performers: [], day: .saturday, time: t(7, 13, 20), isEvent: true),
            .init(id: "p427",  number: 427, title: "Time",
                  performers: ["Lily Badgley", "Hannah Boes", "Avery Brandt",
                               "Rory Douglas", "Evelyn Johnson", "Kacedy Keller",
                               "Avian Landers", "Chloe Long", "Zoey Olsen",
                               "Savannah Schaffer", "Joshua Schellekens",
                               "Ayannah Schellekens", "Seneca Steele",
                               "Ava Turnball", "Sydney Wessels"],
                  day: .saturday, time: t(7, 13, 39), isEvent: false),
            .init(id: "sat-break-1438", number: nil, title: "PAC Break",
                  performers: [], day: .saturday, time: t(7, 14, 38), isEvent: true),
            .init(id: "p448",  number: 448, title: "The Baddies",
                  performers: ["Kadence Baetsle", "Isabella Bennett", "Grace Clark",
                               "Mae Harshbarger", "Makenzie Mulford", "Marley Schaffer",
                               "Cece Schealler", "Evelynn Tingwald"],
                  day: .saturday, time: t(7, 15, 0), isEvent: false),
            .init(id: "sat-break-1549", number: nil, title: "PAC Break",
                  performers: [], day: .saturday, time: t(7, 15, 49), isEvent: true),
            .init(id: "sat-challenge-12under", number: nil,
                  title: "PAC Attack Challenge – 12 & Under",
                  performers: [], day: .saturday, time: t(7, 17, 22), isEvent: true),
            .init(id: "sat-awards-groups-pm", number: nil,
                  title: "Awards – Mini/Petite Groups, Junior Groups, Pre-Teen Groups",
                  performers: [], day: .saturday, time: t(7, 18, 2), isEvent: true),
            .init(id: "p500",  number: 500, title: "Powerpuff Girls",
                  performers: ["Marley Schaffer", "Ayannah Schellekens", "Seneca Steele"],
                  day: .saturday, time: t(7, 18, 42), isEvent: false),
            .init(id: "p508",  number: 508, title: "Move",
                  performers: ["Chloe Long"],
                  day: .saturday, time: t(7, 19, 6), isEvent: false),
            .init(id: "p510",  number: 510, title: "Took The Night",
                  performers: ["Seneca Steele"],
                  day: .saturday, time: t(7, 19, 12), isEvent: false),
            .init(id: "p511",  number: 511, title: "Call Me",
                  performers: ["Kinley Baetsle", "Madelyn Nelson"],
                  day: .saturday, time: t(7, 19, 15), isEvent: false),
            .init(id: "p512",  number: 512, title: "Gnarly",
                  performers: ["Eden Petersen"],
                  day: .saturday, time: t(7, 19, 18), isEvent: false),
            .init(id: "sat-break-1939", number: nil, title: "PAC Break",
                  performers: [], day: .saturday, time: t(7, 19, 39), isEvent: true),
            .init(id: "sat-break-2050", number: nil, title: "PAC Break",
                  performers: [], day: .saturday, time: t(7, 20, 50), isEvent: true),
            .init(id: "sat-callback-preteen", number: nil,
                  title: "PAC Attack Call Back – Pre-Teen",
                  performers: [], day: .saturday, time: t(7, 21, 34), isEvent: true),
            .init(id: "sat-awards-preteen", number: nil,
                  title: "Awards – Pre-Teen Solo, D-T",
                  performers: [], day: .saturday, time: t(7, 21, 44), isEvent: true),
        ]

        // SUNDAY MARCH 8
        let sun: [Performance] = [
            .init(id: "p602",  number: 602, title: "I'm It",
                  performers: ["Avery Brandt"],
                  day: .sunday, time: t(8, 9, 36), isEvent: false),
            .init(id: "p607",  number: 607, title: "Somebody To Love",
                  performers: ["Lily Badgley"],
                  day: .sunday, time: t(8, 9, 51), isEvent: false),
            .init(id: "sun-callback-teen", number: nil,
                  title: "PAC Attack Call Back – Teen",
                  performers: [], day: .sunday, time: t(8, 12, 24), isEvent: true),
            .init(id: "sun-awards-teen-solo", number: nil,
                  title: "Awards – Teen Solo",
                  performers: [], day: .sunday, time: t(8, 12, 34), isEvent: true),
            .init(id: "sun-break-1508", number: nil, title: "PAC Break",
                  performers: [], day: .sunday, time: t(8, 15, 8), isEvent: true),
            .init(id: "sun-break-1546", number: nil, title: "PAC Break",
                  performers: [], day: .sunday, time: t(8, 15, 46), isEvent: true),
            .init(id: "p750",  number: 750, title: "East Coast Vs. West Coast",
                  performers: ["Lily Badgley", "Avian Landers"],
                  day: .sunday, time: t(8, 16, 26), isEvent: false),
            .init(id: "sun-break-1702", number: nil, title: "PAC Break",
                  performers: [], day: .sunday, time: t(8, 17, 2), isEvent: true),
            .init(id: "sun-challenge-13up", number: nil,
                  title: "PAC Attack Challenge – 13 & Up",
                  performers: [], day: .sunday, time: t(8, 18, 13), isEvent: true),
            .init(id: "sun-awards-teen-groups", number: nil,
                  title: "Awards – Teen D-T, Groups / Senior D-T, Groups",
                  performers: [], day: .sunday, time: t(8, 18, 53), isEvent: true),
        ]

        return (fri + sat + sun).sorted { $0.time < $1.time }
    }()
    // swiftlint:enable function_body_length

    // All unique performer names, sorted
    static let allPerformerNames: [String] = {
        var set = Set<String>()
        for p in allPerformances where !p.isEvent {
            set.formUnion(p.performers)
        }
        return set.sorted()
    }()
}
