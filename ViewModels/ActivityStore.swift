import Foundation
import SwiftUI
import Combine

class ActivityStore: ObservableObject {
    @Published var activities: [Activity] = []
    @Published var stacks: [String] = []
    @Published var currentTimer: TimerState?

    private var timerCancellable: AnyCancellable?
    private let saveKey = "SavedActivities"
    private let stacksKey = "SavedStacks"

    init() {
        loadActivities()
        loadStacks()
    }

    // MARK: - Activity Management

    func addActivity(_ activity: Activity) {
        activities.append(activity)
        saveActivities()
    }

    func updateActivity(_ activity: Activity) {
        if let index = activities.firstIndex(where: { $0.id == activity.id }) {
            activities[index] = activity
            saveActivities()
        }
    }

    func deleteActivity(_ activity: Activity) {
        activities.removeAll { $0.id == activity.id }
        saveActivities()
    }

    func addSession(to activityId: UUID, session: Session) {
        if let index = activities.firstIndex(where: { $0.id == activityId }) {
            activities[index].sessions.insert(session, at: 0)
            saveActivities()
        }
    }

    // MARK: - Timer Management

    func startTimer(for activity: Activity) {
        currentTimer = TimerState(activityId: activity.id, startTime: Date())
        startTimerPublisher()
    }

    func stopTimer() {
        guard let timer = currentTimer,
              let activity = activities.first(where: { $0.id == timer.activityId }) else { return }

        let duration = Date().timeIntervalSince(timer.startTime)
        let session = Session(date: timer.startTime, duration: duration)
        addSession(to: activity.id, session: session)

        currentTimer = nil
        timerCancellable?.cancel()
    }

    private func startTimerPublisher() {
        timerCancellable = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self, self.currentTimer != nil else { return }
                self.objectWillChange.send()
            }
    }

    var currentTimerElapsed: TimeInterval {
        guard let timer = currentTimer else { return 0 }
        return Date().timeIntervalSince(timer.startTime)
    }

    var currentTimerActivity: Activity? {
        guard let timer = currentTimer else { return nil }
        return activities.first { $0.id == timer.activityId }
    }

    // MARK: - Stacks Management

    func addStack(_ name: String) {
        if !stacks.contains(name) {
            stacks.append(name)
            saveStacks()
        }
    }

    func deleteStack(_ name: String) {
        stacks.removeAll { $0 == name }
        // Also remove from all activities
        for i in activities.indices {
            activities[i].stacks.removeAll { $0 == name }
        }
        saveActivities()
        saveStacks()
    }

    // MARK: - Persistence

    private func saveActivities() {
        if let encoded = try? JSONEncoder().encode(activities) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }

    private func loadActivities() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Activity].self, from: data) {
            activities = decoded
        } else {
            // Load sample data on first launch
            activities = Templates.createSampleActivities()
        }
    }

    private func saveStacks() {
        UserDefaults.standard.set(stacks, forKey: stacksKey)
    }

    private func loadStacks() {
        stacks = UserDefaults.standard.stringArray(forKey: stacksKey) ?? []
    }

    // MARK: - Computed Properties

    var activitiesByType: [ActivityType: [Activity]] {
        Dictionary(grouping: activities, by: { $0.type })
    }

    var todaySessions: [Session] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        return activities.flatMap { activity in
            activity.sessions.filter { calendar.isDate($0.date, inSameDayAs: today) }
        }.sorted { $0.date > $1.date }
    }
}

struct TimerState {
    let activityId: UUID
    let startTime: Date
}
