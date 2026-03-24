import SwiftUI

struct SelectActivityTypeView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedType: ActivityType?
    @State private var showingTemplates = false
    @State private var showingHabits = false
    @State private var selectedTemplate: ActivityTemplate?

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    // Activity Types
                    VStack(spacing: 16) {
                        Text("Select Activity Type")
                            .font(.title2)
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        ForEach(ActivityType.allCases, id: \.self) { type in
                            ActivityTypeCard(
                                type: type,
                                examples: examplesFor(type),
                                isSelected: selectedType == type
                            ) {
                                selectedType = type
                            }
                        }
                    }

                    // Inspiration Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Inspiration")
                            .font(.title3)
                            .fontWeight(.semibold)

                        Button(action: { showingTemplates = true }) {
                            HStack {
                                Text("Browse Activity Templates")
                                    .font(.headline)
                                Spacer()
                                Image(systemName: "chevron.right")
                            }
                            .foregroundColor(.black)
                            .padding()
                            .background(Theme.cardBackground)
                            .cornerRadius(12)
                        }
                    }

                    // Habits & Routine Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Habits & Routine")
                            .font(.title3)
                            .fontWeight(.semibold)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(Templates.routinePacks) { pack in
                                    RoutinePackCard(pack: pack)
                                }
                            }
                        }
                    }
                }
                .padding()
                .padding(.bottom, 100)
            }
        }
        .navigationTitle("Add Activity")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Next") {
                    if selectedType != nil {
                        // Navigate to form
                    }
                }
                .disabled(selectedType == nil)
            }
        }
        .sheet(isPresented: $showingTemplates) {
            NavigationView {
                TemplatesListView(selectedTemplate: $selectedTemplate)
            }
        }
        .sheet(item: $selectedTemplate) { template in
            NavigationView {
                AddActivityFormView(template: template)
            }
        }
    }

    private func examplesFor(_ type: ActivityType) -> [String] {
        switch type {
        case .timed:
            return ["Walking", "Reading", "Meditation"]
        case .tally:
            return ["Wake Up Early", "Water Plants", "Cook at Home"]
        case .measured:
            return ["Running (mi)", "Hydration (L)", "Cycling (km)"]
        }
    }
}

struct RoutinePackCard: View {
    let pack: RoutinePack
    @State private var showingDetail = false

    var body: some View {
        Button(action: { showingDetail = true }) {
            VStack(alignment: .leading, spacing: 12) {
                // Placeholder for portrait image
                RoundedRectangle(cornerRadius: 12)
                    .fill(LinearGradient(
                        colors: [Theme.tanDark, Theme.tan],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 140, height: 180)
                    .overlay(
                        VStack {
                            Text(String(pack.name.prefix(1)))
                                .font(.system(size: 60, weight: .bold))
                                .foregroundColor(.white.opacity(0.3))
                        }
                    )

                VStack(alignment: .leading, spacing: 4) {
                    Text(pack.name)
                        .font(.headline)
                        .foregroundColor(.primary)

                    Text("\(pack.activities.count) activities")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .frame(width: 140)
        }
        .sheet(isPresented: $showingDetail) {
            NavigationView {
                RoutinePackDetailView(pack: pack)
            }
        }
    }
}

struct TemplatesListView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedTemplate: ActivityTemplate?

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    templateSection(title: "Timed Activities", templates: Templates.timedTemplates)
                    templateSection(title: "Simple Tallies", templates: Templates.tallyTemplates)
                    templateSection(title: "Measured Tallies", templates: Templates.measuredTemplates)
                }
                .padding()
            }
        }
        .navigationTitle("Templates")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
    }

    private func templateSection(title: String, templates: [ActivityTemplate]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(templates) { template in
                    Button(action: {
                        selectedTemplate = template
                        dismiss()
                    }) {
                        VStack(spacing: 8) {
                            Text(template.emoji)
                                .font(.system(size: 40))

                            Text(template.name)
                                .font(.caption)
                                .fontWeight(.medium)
                                .foregroundColor(.primary)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Theme.cardBackground)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color(hex: template.color), lineWidth: 1)
                        )
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationView {
        SelectActivityTypeView()
    }
    .environmentObject(ActivityStore())
}
