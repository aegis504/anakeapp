import SwiftUI

struct ActivitiesListView: View {
    @EnvironmentObject var store: ActivityStore
    @State private var showingAddActivity = false
    @State private var selectedActivity: Activity?

    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.ignoresSafeArea()

                if store.activities.isEmpty {
                    emptyState
                } else {
                    activitiesList
                }
            }
            .navigationTitle("Activities")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddActivity = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            .foregroundColor(.black)
                    }
                }
            }
            .sheet(isPresented: $showingAddActivity) {
                NavigationView {
                    SelectActivityTypeView()
                }
            }
        }
    }

    private var emptyState: some View {
        EmptyStateView(
            emoji: "📊",
            title: "No Activities Yet!",
            subtitle: "Track timed activities, simple tallies, or measured progress.",
            buttonText: "Add Activity"
        ) {
            showingAddActivity = true
        }
    }

    private var activitiesList: some View {
        ScrollView {
            VStack(spacing: 16) {
                ForEach(store.activities) { activity in
                    ActivityCard(activity: activity)
                        .onTapGesture {
                            selectedActivity = activity
                        }
                }

                // Tip Cards
                TipCard(emoji: "🦊", text: "LONG PRESS TO EDIT")
                    .padding(.top, 24)

                TipCard(emoji: "🐻", text: "Default Widgets in Settings")
            }
            .padding()
            .padding(.bottom, 100)
        }
        .sheet(item: $selectedActivity) { activity in
            NavigationView {
                ActivityDetailView(activity: activity)
            }
        }
    }
}

struct ActivityCard: View {
    @EnvironmentObject var store: ActivityStore
    let activity: Activity

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Header
            HStack {
                Text(activity.emoji)
                    .font(.title)

                VStack(alignment: .leading, spacing: 2) {
                    Text(activity.name)
                        .font(.headline)

                    Text(activity.thisWeekFormatted)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Spacer()

                // Action button based on type
                actionButton
            }

            // Heatmap
            HeatmapGrid(data: activity.heatmapData(), color: Color(hex: activity.color))

            // Weekly Goal Widget (if set)
            if let goal = activity.weeklyGoal {
                weeklyGoalWidget(goal: goal)
            }
        }
        .padding()
        .background(Theme.cardBackground)
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }

    @ViewBuilder
    private var actionButton: some View {
        switch activity.type {
        case .timed:
            Button(action: {
                if store.currentTimer?.activityId == activity.id {
                    store.stopTimer()
                } else {
                    store.startTimer(for: activity)
                }
            }) {
                Image(systemName: store.currentTimer?.activityId == activity.id ? "stop.circle.fill" : "play.circle.fill")
                    .font(.largeTitle)
                    .foregroundColor(Color(hex: activity.color))
            }

        case .tally:
            Button(action: {
                let session = Session(date: Date())
                store.addSession(to: activity.id, session: session)
            }) {
                Image(systemName: "plus.circle.fill")
                    .font(.largeTitle)
                    .foregroundColor(Color(hex: activity.color))
            }

        case .measured:
            Button(action: {
                // TODO: Show value input sheet
            }) {
                Text("ADD")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Circle().fill(Color(hex: activity.color)))
            }
        }
    }

    private func weeklyGoalWidget(goal: Double) -> some View {
        let progress = activity.thisWeekTotal / goal

        return HStack(spacing: 16) {
            ZStack {
                GoalRing(progress: progress, color: Color(hex: activity.color), lineWidth: 8)
                    .frame(width: 50, height: 50)

                Text("\(Int(progress * 100))%")
                    .font(.caption2)
                    .fontWeight(.bold)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("Weekly Goal")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Text("\(activity.thisWeekFormatted) / \(String(format: "%.0f", goal)) \(activity.goalUnit ?? "")")
                    .font(.subheadline)
                    .fontWeight(.medium)
            }

            Spacer()
        }
        .padding()
        .background(Color(hex: activity.color).opacity(0.1))
        .cornerRadius(12)
    }
}

#Preview {
    ActivitiesListView()
        .environmentObject(ActivityStore())
}
