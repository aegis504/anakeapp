import SwiftUI

struct RoutinePackDetailView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var store: ActivityStore
    let pack: RoutinePack

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    // Portrait
                    RoundedRectangle(cornerRadius: 20)
                        .fill(LinearGradient(
                            colors: [Theme.tanDark, Theme.tan],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ))
                        .frame(height: 300)
                        .overlay(
                            VStack {
                                Text(String(pack.name.prefix(1)))
                                    .font(.system(size: 120, weight: .bold))
                                    .foregroundColor(.white.opacity(0.3))
                            }
                        )

                    // Quote
                    VStack(spacing: 8) {
                        Text("\"\(pack.quote)\"")
                            .font(.title3)
                            .fontWeight(.medium)
                            .italic()
                            .multilineTextAlignment(.center)

                        Text("— \(pack.name)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()

                    // Bio
                    VStack(alignment: .leading, spacing: 8) {
                        Text("About")
                            .font(.headline)

                        Text(pack.bio)
                            .font(.body)
                            .foregroundColor(.secondary)
                            .lineSpacing(6)
                    }
                    .padding()
                    .background(Theme.cardBackground)
                    .cornerRadius(16)

                    // Activities List
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Activities")
                            .font(.headline)

                        VStack(spacing: 12) {
                            ForEach(pack.activities) { template in
                                HStack {
                                    Text(template.emoji)
                                        .font(.title2)

                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(template.name)
                                            .font(.subheadline)
                                            .fontWeight(.medium)

                                        Text(template.type.rawValue)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }

                                    Spacer()

                                    Circle()
                                        .fill(Color(hex: template.color))
                                        .frame(width: 12, height: 12)
                                }
                                .padding()
                                .background(Theme.cardBackground)
                                .cornerRadius(12)
                            }
                        }
                    }

                    // Add All Button
                    Button(action: addAllActivities) {
                        Text("Add All Activities")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.black)
                            .cornerRadius(12)
                    }
                }
                .padding()
                .padding(.bottom, 100)
            }
        }
        .navigationTitle(pack.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
    }

    private func addAllActivities() {
        for template in pack.activities {
            let activity = template.toActivity()
            store.addActivity(activity)
        }
        dismiss()
    }
}

#Preview {
    NavigationView {
        RoutinePackDetailView(pack: Templates.routinePacks[0])
    }
    .environmentObject(ActivityStore())
}
