import Foundation

struct Templates {
    // MARK: - Activity Templates

    static let timedTemplates: [ActivityTemplate] = [
        ActivityTemplate(name: "Walking", emoji: "🚶", type: .timed, color: "#2A9D8F", measurementType: nil, preferredUnit: nil),
        ActivityTemplate(name: "Reading", emoji: "📚", type: .timed, color: "#E9C46A", measurementType: nil, preferredUnit: nil),
        ActivityTemplate(name: "Dog Walking", emoji: "🐕", type: .timed, color: "#F4A261", measurementType: nil, preferredUnit: nil),
        ActivityTemplate(name: "Side Plank", emoji: "🧘", type: .timed, color: "#9B6BD8", measurementType: nil, preferredUnit: nil),
        ActivityTemplate(name: "Meditation", emoji: "🧘‍♀️", type: .timed, color: "#8B7355", measurementType: nil, preferredUnit: nil),
    ]

    static let tallyTemplates: [ActivityTemplate] = [
        ActivityTemplate(name: "Wake Up Early", emoji: "☀️", type: .tally, color: "#E9C46A", measurementType: nil, preferredUnit: nil),
        ActivityTemplate(name: "Water Plants", emoji: "🌱", type: .tally, color: "#2A9D8F", measurementType: nil, preferredUnit: nil),
        ActivityTemplate(name: "Cook at Home", emoji: "🍳", type: .tally, color: "#E85D75", measurementType: nil, preferredUnit: nil),
        ActivityTemplate(name: "Practice Gratitude", emoji: "🙏", type: .tally, color: "#BC4B51", measurementType: nil, preferredUnit: nil),
    ]

    static let measuredTemplates: [ActivityTemplate] = [
        ActivityTemplate(name: "Daily Hydration", emoji: "💧", type: .measured, color: "#4A90E2", measurementType: .volume, preferredUnit: "L"),
        ActivityTemplate(name: "Hiking", emoji: "⛰️", type: .measured, color: "#2A9D8F", measurementType: .distance, preferredUnit: "km"),
        ActivityTemplate(name: "Cycling", emoji: "🚴", type: .measured, color: "#F4A261", measurementType: .distance, preferredUnit: "km"),
        ActivityTemplate(name: "Running", emoji: "👟", type: .measured, color: "#E85D75", measurementType: .distance, preferredUnit: "mi"),
    ]

    // MARK: - Routine Packs

    static let routinePacks: [RoutinePack] = [
        RoutinePack(
            name: "Marcus Aurelius",
            imageName: "marcus_aurelius",
            quote: "The happiness of your life depends upon the quality of your thoughts.",
            bio: "Roman Emperor and Stoic philosopher (121-180 AD). Author of 'Meditations,' a series of personal writings on Stoic philosophy.",
            activities: [
                ActivityTemplate(name: "Plan the Day", emoji: "📝", type: .tally, color: "#8B7355", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Do the Hardest Thing First", emoji: "💪", type: .tally, color: "#BC4B51", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Practice Gratitude", emoji: "🙏", type: .tally, color: "#E9C46A", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Pause & Reflect", emoji: "🧘", type: .timed, color: "#9B6BD8", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Review the Day", emoji: "📖", type: .tally, color: "#2A9D8F", measurementType: nil, preferredUnit: nil),
            ]
        ),
        RoutinePack(
            name: "Maya Angelou",
            imageName: "maya_angelou",
            quote: "Do the best you can until you know better. Then when you know better, do better.",
            bio: "American poet, memoirist, and civil rights activist (1928-2014). Known for 'I Know Why the Caged Bird Sings.'",
            activities: [
                ActivityTemplate(name: "Morning Pages", emoji: "✍️", type: .timed, color: "#E9C46A", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Read Poetry", emoji: "📜", type: .timed, color: "#9B6BD8", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Creative Writing", emoji: "🖋️", type: .timed, color: "#E85D75", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Practice Kindness", emoji: "❤️", type: .tally, color: "#F4A261", measurementType: nil, preferredUnit: nil),
            ]
        ),
        RoutinePack(
            name: "Lee Kuan Yew",
            imageName: "lee_kuan_yew",
            quote: "If you deprive yourself of outsourcing and building up a network, you're going to be slower.",
            bio: "Founding Prime Minister of Singapore (1923-2015). Transformed Singapore into a modern developed nation.",
            activities: [
                ActivityTemplate(name: "Strategic Planning", emoji: "🎯", type: .timed, color: "#4A90E2", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Read News", emoji: "📰", type: .tally, color: "#8B7355", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Network Building", emoji: "🤝", type: .tally, color: "#2A9D8F", measurementType: nil, preferredUnit: nil),
            ]
        ),
        RoutinePack(
            name: "Mahatma Gandhi",
            imageName: "mahatma_gandhi",
            quote: "Be the change that you wish to see in the world.",
            bio: "Indian lawyer and activist (1869-1948). Led India to independence through nonviolent resistance.",
            activities: [
                ActivityTemplate(name: "Morning Prayer", emoji: "🙏", type: .timed, color: "#E9C46A", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Fasting", emoji: "🥗", type: .tally, color: "#2A9D8F", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Silent Reflection", emoji: "🤫", type: .timed, color: "#9B6BD8", measurementType: nil, preferredUnit: nil),
                ActivityTemplate(name: "Service to Others", emoji: "🤲", type: .tally, color: "#F4A261", measurementType: nil, preferredUnit: nil),
            ]
        ),
    ]

    // Sample data for demo
    static func createSampleActivities() -> [Activity] {
        [
            Activity(
                name: "Reading",
                emoji: "📚",
                color: "#E9C46A",
                type: .timed,
                weeklyGoal: 36000, // 10 hours in seconds
                goalUnit: "hours",
                sessions: generateSampleSessions(type: .timed, count: 15)
            ),
            Activity(
                name: "Running",
                emoji: "👟",
                color: "#E85D75",
                type: .measured,
                measurementType: .distance,
                preferredUnit: "mi",
                weeklyGoal: 20,
                goalUnit: "mi",
                sessions: generateSampleSessions(type: .measured, count: 12)
            ),
        ]
    }

    private static func generateSampleSessions(type: ActivityType, count: Int) -> [Session] {
        let calendar = Calendar.current
        var sessions: [Session] = []

        for i in 0..<count {
            let daysAgo = Int.random(in: 0...60)
            guard let date = calendar.date(byAdding: .day, value: -daysAgo, to: Date()) else { continue }

            switch type {
            case .timed:
                let duration = TimeInterval.random(in: 1800...7200) // 30min to 2 hours
                sessions.append(Session(date: date, duration: duration))
            case .measured:
                let value = Double.random(in: 1.0...5.0)
                sessions.append(Session(date: date, value: value))
            case .tally:
                sessions.append(Session(date: date))
            }
        }

        return sessions.sorted { $0.date > $1.date }
    }
}
