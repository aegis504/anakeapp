import SwiftUI

struct TodayView: View {
    @EnvironmentObject var store: ActivityStore

    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {
                        // Active Timer (if any)
                        if let timer = store.currentTimer,
                           let activity = store.currentTimerActivity {
                            activeTimerCard(activity: activity, elapsed: store.currentTimerElapsed)
                        }

                        // Today's Sessions
                        todaySessionsSection

                        // Quick Actions
                        quickActionsSection
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
            }
            .navigationTitle(todayTitle)
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private var todayTitle: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMM d"
        return formatter.string(from: Date())
    }

    private func activeTimerCard(activity: Activity, elapsed: TimeInterval) -> some View {
        VStack(spacing: 16) {
            HStack {
                Text(activity.emoji)
                    .font(.title)

                VStack(alignment: .leading, spacing: 4) {
                    Text(activity.name)
                        .font(.headline)

                    Text("In Progress")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()

                Button(action: {
                    store.stopTimer()
                }) {
                    Image(systemName: "stop.circle.fill")
                        .font(.largeTitle)
                        .foregroundColor(Color(hex: activity.color))
                }
            }

            // Timer Display
            Text(formatElapsed(elapsed))
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundColor(Color(hex: activity.color))
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(hex: activity.color).opacity(0.1))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color(hex: activity.color), lineWidth: 2)
        )
    }

    private var todaySessionsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Today's Sessions")
                .font(.headline)

            if store.todaySessions.isEmpty {
                VStack(spacing: 12) {
                    Text("📅")
                        .font(.system(size: 50))

                    Text("No sessions yet today")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(40)
                .background(Theme.cardBackground)
                .cornerRadius(16)
            } else {
                VStack(spacing: 12) {
                    ForEach(store.todaySessions) { session in
                        if let activity = store.activities.first(where: { $0.sessions.contains(where: { $0.id == session.id }) }) {
                            HStack {
                                Text(activity.emoji)
                                    .font(.title3)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(activity.name)
                                        .font(.subheadline)
                                        .fontWeight(.medium)

                                    Text(session.formattedTime)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }

                                Spacer()

                                if let duration = session.duration {
                                    Text(session.formattedDuration)
                                        .font(.subheadline)
                                        .foregroundColor(Color(hex: activity.color))
                                } else if let value = session.value {
                                    Text("\(String(format: "%.1f", value)) \(activity.preferredUnit ?? "")")
                                        .font(.subheadline)
                                        .foregroundColor(Color(hex: activity.color))
                                } else {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(Color(hex: activity.color))
                                }
                            }
                            .padding()
                            .background(Theme.cardBackground)
                            .cornerRadius(12)
                        }
                    }
                }
            }
        }
    }

    private var quickActionsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Quick Actions")
                .font(.headline)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(store.activities.prefix(4)) { activity in
                    Button(action: {
                        if activity.type == .timed {
                            store.startTimer(for: activity)
                        } else {
                            let session = Session(date: Date())
                            store.addSession(to: activity.id, session: session)
                        }
                    }) {
                        VStack(spacing: 8) {
                            Text(activity.emoji)
                                .font(.title)

                            Text(activity.name)
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.primary)
                                .lineLimit(1)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(hex: activity.color).opacity(0.1))
                        .cornerRadius(12)
                    }
                }
            }
        }
    }

    private func formatElapsed(_ seconds: TimeInterval) -> String {
        let hours = Int(seconds / 3600)
        let minutes = Int((seconds.truncatingRemainder(dividingBy: 3600)) / 60)
        let secs = Int(seconds.truncatingRemainder(dividingBy: 60))

        if hours > 0 {
            return String(format: "%02d:%02d:%02d", hours, minutes, secs)
        } else {
            return String(format: "%02d:%02d", minutes, secs)
        }
    }
}

#Preview {
    TodayView()
        .environmentObject(ActivityStore())
}
