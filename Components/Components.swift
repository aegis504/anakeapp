import SwiftUI

// MARK: - Heatmap Grid
struct HeatmapGrid: View {
    let data: [[Int]]
    let color: Color
    let cellSize: CGFloat = 8
    let spacing: CGFloat = 4

    var body: some View {
        VStack(spacing: spacing) {
            ForEach(0..<data.count, id: \.self) { week in
                HStack(spacing: spacing) {
                    ForEach(0..<7, id: \.self) { day in
                        let count = data[week][day]
                        RoundedRectangle(cornerRadius: 2)
                            .fill(cellColor(for: count))
                            .frame(width: cellSize, height: cellSize)
                    }
                }
            }
        }
    }

    private func cellColor(for count: Int) -> Color {
        if count == 0 {
            return Theme.tan.opacity(0.2)
        } else if count == 1 {
            return color.opacity(0.4)
        } else if count == 2 {
            return color.opacity(0.7)
        } else {
            return color
        }
    }
}

// MARK: - Circular Text (for timer ring)
struct CircularText: View {
    let text: String
    let radius: CGFloat
    let fontSize: CGFloat

    var body: some View {
        ZStack {
            ForEach(Array(text.enumerated()), id: \.offset) { index, character in
                Text(String(character))
                    .font(.system(size: fontSize, weight: .medium))
                    .foregroundColor(.gray)
                    .offset(y: -radius)
                    .rotationEffect(.degrees(Double(index) * (360.0 / Double(text.count))))
            }
        }
        .rotationEffect(.degrees(-90))
    }
}

// MARK: - Empty State
struct EmptyStateView: View {
    let emoji: String
    let title: String
    let subtitle: String?
    let buttonText: String
    let action: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Text(emoji)
                .font(.system(size: 80))

            VStack(spacing: 8) {
                Text(title)
                    .font(.title2)
                    .fontWeight(.semibold)

                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
            }

            Button(action: action) {
                Text(buttonText)
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Theme.tanDark)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 40)
        }
        .padding()
    }
}

// MARK: - Pill Button (Tab Bar Style)
struct PillButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 16))
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.medium)
            }
            .foregroundColor(isSelected ? .white : .gray)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(isSelected ? Color.black : Color.clear)
            )
        }
    }
}

// MARK: - Card View
struct CardView<Content: View>: ViewBuilder {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .background(Theme.cardBackground)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

// MARK: - Goal Ring
struct GoalRing: View {
    let progress: Double // 0.0 to 1.0
    let color: Color
    let lineWidth: CGFloat

    var body: some View {
        ZStack {
            Circle()
                .stroke(color.opacity(0.2), lineWidth: lineWidth)

            Circle()
                .trim(from: 0, to: min(progress, 1.0))
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut, value: progress)
        }
    }
}

// MARK: - Tip Card
struct TipCard: View {
    let emoji: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Text(emoji)
                .font(.title2)

            Text(text)
                .font(.subheadline)
                .foregroundColor(.secondary)

            Spacer()
        }
        .padding()
        .background(Theme.cardBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Theme.border, lineWidth: 1)
        )
    }
}

// MARK: - Activity Type Card (for selection)
struct ActivityTypeCard: View {
    let type: ActivityType
    let examples: [String]
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: type.icon)
                        .font(.title3)
                    Text(type.rawValue)
                        .font(.headline)
                    Spacer()
                }
                .foregroundColor(type.color)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(examples, id: \.self) { example in
                            Text(example)
                                .font(.caption)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(type.color.opacity(0.1))
                                .foregroundColor(type.color)
                                .cornerRadius(12)
                        }
                    }
                }
            }
            .padding()
            .background(Theme.cardBackground)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isSelected ? type.color : Theme.border, lineWidth: isSelected ? 2 : 1)
            )
        }
    }
}

// MARK: - Session Row
struct SessionRow: View {
    let session: Session
    let activity: Activity

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(session.formattedTime)
                    .font(.subheadline)
                    .fontWeight(.medium)

                if let duration = session.duration {
                    Text(session.formattedDuration)
                        .font(.caption)
                        .foregroundColor(.secondary)
                } else if let value = session.value {
                    Text("\(String(format: "%.1f", value)) \(activity.preferredUnit ?? "")")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }

            Spacer()

            if let note = session.note {
                Text(note)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }
        }
        .padding(.vertical, 8)
    }
}

// MARK: - Day Picker (for recurring plan)
struct DayPicker: View {
    @Binding var selectedDays: Set<Int>

    let days = ["S", "M", "T", "W", "T", "F", "S"]

    var body: some View {
        HStack(spacing: 12) {
            ForEach(0..<7, id: \.self) { day in
                Button(action: {
                    if selectedDays.contains(day) {
                        selectedDays.remove(day)
                    } else {
                        selectedDays.insert(day)
                    }
                }) {
                    Text(days[day])
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(selectedDays.contains(day) ? .white : .gray)
                        .frame(width: 40, height: 40)
                        .background(
                            Circle()
                                .fill(selectedDays.contains(day) ? Color.black : Theme.tan.opacity(0.3))
                        )
                }
            }
        }
    }
}
