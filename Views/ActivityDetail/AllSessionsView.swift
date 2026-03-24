import SwiftUI

struct AllSessionsView: View {
    @Environment(\.dismiss) var dismiss
    let activity: Activity

    var sessionsByDate: [(String, [Session])] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: activity.sessions) { session in
            calendar.startOfDay(for: session.date)
        }

        return grouped
            .sorted { $0.key > $1.key }
            .map { (date, sessions) in
                let formatter = DateFormatter()
                if calendar.isDateInToday(date) {
                    return ("Today", sessions.sorted { $0.date > $1.date })
                } else if calendar.isDateInYesterday(date) {
                    return ("Yesterday", sessions.sorted { $0.date > $1.date })
                } else {
                    formatter.dateFormat = "EEEE, MMM d"
                    return (formatter.string(from: date), sessions.sorted { $0.date > $1.date })
                }
            }
    }

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            List {
                ForEach(sessionsByDate, id: \.0) { dateString, sessions in
                    Section {
                        ForEach(sessions) { session in
                            SessionRow(session: session, activity: activity)
                        }
                    } header: {
                        HStack {
                            Text(dateString)
                                .font(.headline)

                            Spacer()

                            Text(dailyTotal(sessions))
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .listStyle(.plain)
        }
        .navigationTitle("All Sessions")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
    }

    private func dailyTotal(_ sessions: [Session]) -> String {
        switch activity.type {
        case .timed:
            let total = sessions.reduce(0) { $0 + ($1.duration ?? 0) }
            let hours = Int(total / 3600)
            let minutes = Int((total.truncatingRemainder(dividingBy: 3600)) / 60)
            return "\(hours)h \(minutes)m"

        case .tally:
            return "\(sessions.count) tallies"

        case .measured:
            let total = sessions.reduce(0) { $0 + ($1.value ?? 0) }
            return "\(String(format: "%.1f", total)) \(activity.preferredUnit ?? "")"
        }
    }
}

#Preview {
    NavigationView {
        AllSessionsView(activity: Templates.createSampleActivities()[0])
    }
}
