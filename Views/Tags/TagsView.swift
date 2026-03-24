import SwiftUI

struct TagsView: View {
    @EnvironmentObject var store: ActivityStore

    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {
                        // By Type
                        ForEach(ActivityType.allCases, id: \.self) { type in
                            if let activities = store.activitiesByType[type], !activities.isEmpty {
                                typeSection(type: type, activities: activities)
                            }
                        }

                        // By Stack
                        ForEach(store.stacks, id: \.self) { stack in
                            let stackActivities = store.activities.filter { $0.stacks.contains(stack) }
                            if !stackActivities.isEmpty {
                                stackSection(stack: stack, activities: stackActivities)
                            }
                        }
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
            }
            .navigationTitle("Tags")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private func typeSection(type: ActivityType, activities: [Activity]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: type.icon)
                    .foregroundColor(type.color)

                Text(type.rawValue)
                    .font(.headline)

                Spacer()

                Text("\(activities.count)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(activities) { activity in
                    ActivityTagCard(activity: activity)
                }
            }
        }
        .padding()
        .background(Theme.cardBackground)
        .cornerRadius(16)
    }

    private func stackSection(stack: String, activities: [Activity]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "folder.fill")
                    .foregroundColor(Theme.tanDark)

                Text(stack)
                    .font(.headline)

                Spacer()

                Text("\(activities.count)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(activities) { activity in
                    ActivityTagCard(activity: activity)
                }
            }
        }
        .padding()
        .background(Theme.cardBackground)
        .cornerRadius(16)
    }
}

struct ActivityTagCard: View {
    let activity: Activity

    var body: some View {
        VStack(spacing: 8) {
            Text(activity.emoji)
                .font(.largeTitle)

            Text(activity.name)
                .font(.caption)
                .fontWeight(.medium)
                .lineLimit(1)

            Text(activity.thisWeekFormatted)
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(hex: activity.color).opacity(0.1))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color(hex: activity.color).opacity(0.3), lineWidth: 1)
        )
    }
}

#Preview {
    TagsView()
        .environmentObject(ActivityStore())
}
