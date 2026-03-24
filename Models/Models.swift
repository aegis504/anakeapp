import Foundation
import SwiftUI

// MARK: - Activity Types
enum ActivityType: String, Codable, CaseIterable {
    case timed = "Timed Activity"
    case tally = "Simple Tally"
    case measured = "Measured Tally"

    var icon: String {
        switch self {
        case .timed: return "timer"
        case .tally: return "plus.circle"
        case .measured: return "chart.bar"
        }
    }

    var color: Color {
        switch self {
        case .timed: return Theme.timedPurple
        case .tally: return Theme.tallyRed
        case .measured: return Theme.measuredBlue
        }
    }
}

enum MeasurementType: String, Codable, CaseIterable {
    case weight = "Weight"
    case volume = "Volume"
    case distance = "Distance"

    var units: [String] {
        switch self {
        case .weight: return ["kg", "lbs", "g"]
        case .volume: return ["L", "mL", "gal", "oz"]
        case .distance: return ["km", "mi", "m", "ft"]
        }
    }
}

// MARK: - Activity Model
struct Activity: Identifiable, Codable {
    let id: UUID
    var name: String
    var emoji: String
    var color: String
    var type: ActivityType
    var measurementType: MeasurementType?
    var preferredUnit: String?
    var weeklyGoal: Double?
    var goalUnit: String?
    var hideWidgets: Bool
    var stacks: [String]
    var recurringPlan: RecurringPlan?
    var sessions: [Session]

    init(
        id: UUID = UUID(),
        name: String,
        emoji: String,
        color: String,
        type: ActivityType,
        measurementType: MeasurementType? = nil,
        preferredUnit: String? = nil,
        weeklyGoal: Double? = nil,
        goalUnit: String? = nil,
        hideWidgets: Bool = false,
        stacks: [String] = [],
        recurringPlan: RecurringPlan? = nil,
        sessions: [Session] = []
    ) {
        self.id = id
        self.name = name
        self.emoji = emoji
        self.color = color
        self.type = type
        self.measurementType = measurementType
        self.preferredUnit = preferredUnit
        self.weeklyGoal = weeklyGoal
        self.goalUnit = goalUnit
        self.hideWidgets = hideWidgets
        self.stacks = stacks
        self.recurringPlan = recurringPlan
        self.sessions = sessions
    }

    var thisWeekTotal: Double {
        let calendar = Calendar.current
        let weekStart = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date()))!
        let thisWeekSessions = sessions.filter { $0.date >= weekStart }

        switch type {
        case .timed:
            return thisWeekSessions.reduce(0) { $0 + ($1.duration ?? 0) }
        case .tally:
            return Double(thisWeekSessions.count)
        case .measured:
            return thisWeekSessions.reduce(0) { $0 + ($1.value ?? 0) }
        }
    }

    var thisWeekFormatted: String {
        switch type {
        case .timed:
            let hours = Int(thisWeekTotal / 3600)
            let minutes = Int((thisWeekTotal.truncatingRemainder(dividingBy: 3600)) / 60)
            return "\(hours)h \(minutes)m"
        case .tally:
            return "\(Int(thisWeekTotal))"
        case .measured:
            return "\(String(format: "%.1f", thisWeekTotal)) \(preferredUnit ?? "")"
        }
    }

    func heatmapData(weeks: Int = 12) -> [[Int]] {
        let calendar = Calendar.current
        let today = Date()
        var grid: [[Int]] = Array(repeating: Array(repeating: 0, count: 7), count: weeks)

        for session in sessions {
            guard let weeksDiff = calendar.dateComponents([.weekOfYear], from: session.date, to: today).weekOfYear,
                  weeksDiff >= 0 && weeksDiff < weeks else { continue }

            let dayOfWeek = calendar.component(.weekday, from: session.date) - 1 // 0 = Sunday
            grid[weeks - 1 - weeksDiff][dayOfWeek] += 1
        }

        return grid
    }
}

// MARK: - Session Model
struct Session: Identifiable, Codable {
    let id: UUID
    var date: Date
    var duration: TimeInterval? // For timed activities (in seconds)
    var value: Double? // For measured tallies
    var note: String?

    init(id: UUID = UUID(), date: Date, duration: TimeInterval? = nil, value: Double? = nil, note: String? = nil) {
        self.id = id
        self.date = date
        self.duration = duration
        self.value = value
        self.note = note
    }

    var formattedTime: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: date)
    }

    var formattedDuration: String {
        guard let duration = duration else { return "" }
        let hours = Int(duration / 3600)
        let minutes = Int((duration.truncatingRemainder(dividingBy: 3600)) / 60)
        let seconds = Int(duration.truncatingRemainder(dividingBy: 60))

        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else if minutes > 0 {
            return "\(minutes)m \(seconds)s"
        } else {
            return "\(seconds)s"
        }
    }
}

// MARK: - Recurring Plan
struct RecurringPlan: Codable {
    var days: Set<Int> // 0 = Sunday, 6 = Saturday
    var remindMe: Bool
    var reminderTime: Date?

    var daysFormatted: String {
        let dayNames = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
        return days.sorted().map { dayNames[$0] }.joined(separator: ", ")
    }
}

// MARK: - Activity Templates
struct ActivityTemplate: Identifiable {
    let id = UUID()
    let name: String
    let emoji: String
    let type: ActivityType
    let color: String
    let measurementType: MeasurementType?
    let preferredUnit: String?

    func toActivity() -> Activity {
        Activity(
            name: name,
            emoji: emoji,
            color: color,
            type: type,
            measurementType: measurementType,
            preferredUnit: preferredUnit
        )
    }
}

// MARK: - Routine Pack
struct RoutinePack: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let quote: String
    let bio: String
    let activities: [ActivityTemplate]
}
