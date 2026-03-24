import SwiftUI

struct ActivityDetailView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var store: ActivityStore
    let activity: Activity

    @State private var selectedView = 0 // 0 = All Sessions, 1 = Activity Grid, 2 = Trends
    @State private var showingAllSessions = false

    var currentActivity: Activity {
        store.activities.first(where: { $0.id == activity.id }) ?? activity
    }

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    // Timer Ring (for timed activities)
                    if currentActivity.type == .timed {
                        timerRing
                    }

                    // Stats Card
                    statsCard

                    // Menu Card
                    menuCard

                    // Content based on selected view
                    if selectedView == 0 {
                        recentSessionsList
                    } else if selectedView == 1 {
                        activityGridView
                    } else {
                        trendsView
                    }
                }
                .padding()
                .padding(.bottom, 100)
            }
        }
        .navigationTitle(currentActivity.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {}) {
                    Image(systemName: "ellipsis.circle")
                        .foregroundColor(.black)
                }
            }
        }
        .sheet(isPresented: $showingAllSessions) {
            AllSessionsView(activity: currentActivity)
        }
    }

    private var timerRing: some View {
        let isRunning = store.currentTimer?.activityId == currentActivity.id
        let elapsed = isRunning ? store.currentTimerElapsed : 0

        return ZStack {
            // Outer ring with circular text
            ZStack {
                Circle()
                    .stroke(Color(hex: currentActivity.color).opacity(0.2), lineWidth: 8)
                    .frame(width: 200, height: 200)

                if isRunning {
                    Circle()
                        .trim(from: 0, to: min(elapsed / 3600, 1.0)) // Max 1 hour ring
                        .stroke(Color(hex: currentActivity.color), style: StrokeStyle(lineWidth: 8, lineCap: .round))
                        .frame(width: 200, height: 200)
                        .rotationEffect(.degrees(-90))
                }

                CircularText(text: "START SESSION  ", radius: 110, fontSize: 12)
            }

            // Play/Stop Button
            Button(action: {
                if isRunning {
                    store.stopTimer()
                } else {
                    store.startTimer(for: currentActivity)
                }
            }) {
                ZStack {
                    Circle()
                        .fill(Color(hex: currentActivity.color))
                        .frame(width: 80, height: 80)

                    Image(systemName: isRunning ? "stop.fill" : "play.fill")
                        .font(.system(size: 30))
                        .foregroundColor(.white)
                }
            }

            // Timer Display
            if isRunning {
                VStack {
                    Spacer()
                    Text(formatElapsed(elapsed))
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.top, 120)
                }
            }
        }
        .frame(height: 250)
    }

    private var statsCard: some View {
        HStack(spacing: 32) {
            VStack(spacing: 4) {
                Text(currentActivity.emoji)
                    .font(.largeTitle)

                Text(currentActivity.thisWeekFormatted)
                    .font(.title3)
                    .fontWeight(.bold)

                Text("This Week")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            VStack(spacing: 4) {
                Text("\(currentActivity.sessions.count)")
                    .font(.title3)
                    .fontWeight(.bold)

                Text("Total Sessions")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Theme.cardBackground)
        .cornerRadius(16)
    }

    private var menuCard: some View {
        HStack(spacing: 0) {
            ForEach(0..<3, id: \.self) { index in
                Button(action: {
                    selectedView = index
                }) {
                    Text(["All Sessions", "Activity Grid", "Trends"][index])
                        .font(.subheadline)
                        .fontWeight(selectedView == index ? .semibold : .regular)
                        .foregroundColor(selectedView == index ? .black : .gray)
                        .padding(.vertical, 12)
                        .frame(maxWidth: .infinity)
                        .background(
                            selectedView == index ?
                            Color(hex: currentActivity.color).opacity(0.2) : Color.clear
                        )
                }
            }
        }
        .background(Theme.cardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Theme.border, lineWidth: 1)
        )
    }

    private var recentSessionsList: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Recent Sessions")
                    .font(.headline)

                Spacer()

                if currentActivity.sessions.count > 5 {
                    Button("See All") {
                        showingAllSessions = true
                    }
                    .font(.subheadline)
                    .foregroundColor(Color(hex: currentActivity.color))
                }
            }

            VStack(spacing: 0) {
                ForEach(currentActivity.sessions.prefix(5)) { session in
                    SessionRow(session: session, activity: currentActivity)
                    if session.id != currentActivity.sessions.prefix(5).last?.id {
                        Divider()
                    }
                }
            }
            .padding()
            .background(Theme.cardBackground)
            .cornerRadius(12)
        }
    }

    private var activityGridView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Activity Heatmap")
                .font(.headline)

            HeatmapGrid(data: currentActivity.heatmapData(weeks: 12), color: Color(hex: currentActivity.color))
                .padding()
                .background(Theme.cardBackground)
                .cornerRadius(12)
        }
    }

    private var trendsView: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Trends")
                .font(.headline)

            Text("Coming soon")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity)
                .padding(40)
                .background(Theme.cardBackground)
                .cornerRadius(12)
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
    NavigationView {
        ActivityDetailView(activity: Templates.createSampleActivities()[0])
    }
    .environmentObject(ActivityStore())
}
