import SwiftUI

struct AddActivityFormView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var store: ActivityStore

    let template: ActivityTemplate?

    @State private var name: String
    @State private var emoji: String
    @State private var selectedColor: Color
    @State private var activityType: ActivityType
    @State private var measurementType: MeasurementType
    @State private var preferredUnit: String
    @State private var showMeasurements: Bool
    @State private var weeklyGoal: String = ""
    @State private var goalUnit: String = ""
    @State private var hideWidgets = false
    @State private var selectedStacks: Set<String> = []
    @State private var recurringPlan: RecurringPlan?

    @State private var showingColorPicker = false
    @State private var showingEmojiPicker = false
    @State private var showingRecurringPlan = false
    @State private var showingStackPicker = false
    @State private var expandedSections: Set<String> = []

    init(template: ActivityTemplate? = nil) {
        self.template = template
        _name = State(initialValue: template?.name ?? "")
        _emoji = State(initialValue: template?.emoji ?? "🎯")
        _selectedColor = State(initialValue: Color(hex: template?.color ?? "#E85D75"))
        _activityType = State(initialValue: template?.type ?? .timed)
        _measurementType = State(initialValue: template?.measurementType ?? .distance)
        _preferredUnit = State(initialValue: template?.preferredUnit ?? "km")
        _showMeasurements = State(initialValue: template?.type == .measured)
    }

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    // Name
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Name")
                            .font(.subheadline)
                            .fontWeight(.medium)

                        TextField("Activity name", text: $name)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .font(.body)
                    }

                    // Symbol
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Symbol")
                            .font(.subheadline)
                            .fontWeight(.medium)

                        Button(action: { showingEmojiPicker = true }) {
                            HStack {
                                Text(emoji)
                                    .font(.largeTitle)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Theme.cardBackground)
                            .cornerRadius(12)
                        }
                    }

                    // Color
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Color")
                            .font(.subheadline)
                            .fontWeight(.medium)

                        Button(action: { showingColorPicker = true }) {
                            HStack {
                                Circle()
                                    .fill(selectedColor)
                                    .frame(width: 30, height: 30)

                                Text(selectedColor.toHex())
                                    .foregroundColor(.primary)

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundColor(.gray)
                            }
                            .padding()
                            .background(Theme.cardBackground)
                            .cornerRadius(12)
                        }
                    }

                    // Measurements (for measured type)
                    if activityType == .measured {
                        VStack(alignment: .leading, spacing: 12) {
                            Toggle("Measurements", isOn: $showMeasurements)
                                .font(.subheadline)
                                .fontWeight(.medium)

                            if showMeasurements {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Measuring Type")
                                        .font(.caption)
                                        .foregroundColor(.secondary)

                                    Picker("Type", selection: $measurementType) {
                                        ForEach(MeasurementType.allCases, id: \.self) { type in
                                            Text(type.rawValue).tag(type)
                                        }
                                    }
                                    .pickerStyle(.segmented)

                                    Text("Preferred Unit")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                        .padding(.top, 8)

                                    Picker("Unit", selection: $preferredUnit) {
                                        ForEach(measurementType.units, id: \.self) { unit in
                                            Text(unit).tag(unit)
                                        }
                                    }
                                    .pickerStyle(.segmented)
                                }
                                .padding()
                                .background(Theme.tan.opacity(0.2))
                                .cornerRadius(12)
                            }
                        }
                    }

                    // More Options
                    VStack(alignment: .leading, spacing: 16) {
                        Button(action: {
                            withAnimation {
                                if expandedSections.contains("more") {
                                    expandedSections.remove("more")
                                } else {
                                    expandedSections.insert("more")
                                }
                            }
                        }) {
                            HStack {
                                Text("More Options")
                                    .font(.headline)
                                Spacer()
                                Image(systemName: expandedSections.contains("more") ? "chevron.up" : "chevron.down")
                            }
                            .foregroundColor(.primary)
                        }

                        if expandedSections.contains("more") {
                            VStack(alignment: .leading, spacing: 16) {
                                // Goals
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Weekly Goal")
                                        .font(.subheadline)
                                        .fontWeight(.medium)

                                    HStack {
                                        TextField("Amount", text: $weeklyGoal)
                                            .keyboardType(.decimalPad)
                                            .textFieldStyle(RoundedBorderTextFieldStyle())

                                        TextField("Unit", text: $goalUnit)
                                            .textFieldStyle(RoundedBorderTextFieldStyle())
                                            .frame(width: 80)
                                    }
                                }

                                // Recurring Plan
                                Button(action: { showingRecurringPlan = true }) {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text("Create Recurring Plan")
                                                .font(.subheadline)
                                                .fontWeight(.medium)

                                            if let plan = recurringPlan {
                                                Text(plan.daysFormatted)
                                                    .font(.caption)
                                                    .foregroundColor(.secondary)
                                            }
                                        }

                                        Spacer()

                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.gray)
                                    }
                                    .foregroundColor(.primary)
                                    .padding()
                                    .background(Theme.cardBackground)
                                    .cornerRadius(12)
                                }

                                // Stacks
                                Button(action: { showingStackPicker = true }) {
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text("Stacks")
                                                .font(.subheadline)
                                                .fontWeight(.medium)

                                            if !selectedStacks.isEmpty {
                                                Text(selectedStacks.joined(separator: ", "))
                                                    .font(.caption)
                                                    .foregroundColor(.secondary)
                                            }
                                        }

                                        Spacer()

                                        Image(systemName: "chevron.right")
                                            .foregroundColor(.gray)
                                    }
                                    .foregroundColor(.primary)
                                    .padding()
                                    .background(Theme.cardBackground)
                                    .cornerRadius(12)
                                }

                                // Hide Widgets
                                Toggle("Hide Widgets", isOn: $hideWidgets)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                            }
                        }
                    }
                }
                .padding()
                .padding(.bottom, 100)
            }
        }
        .navigationTitle("New Activity")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Cancel") {
                    dismiss()
                }
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    saveActivity()
                }
                .disabled(name.isEmpty)
            }
        }
        .sheet(isPresented: $showingColorPicker) {
            ColorPickerSheet(selectedColor: $selectedColor)
        }
        .sheet(isPresented: $showingRecurringPlan) {
            RecurringPlanView(recurringPlan: $recurringPlan)
        }
        .sheet(isPresented: $showingStackPicker) {
            SelectStackView(selectedStacks: $selectedStacks)
        }
    }

    private func saveActivity() {
        let activity = Activity(
            name: name,
            emoji: emoji,
            color: selectedColor.toHex(),
            type: activityType,
            measurementType: showMeasurements ? measurementType : nil,
            preferredUnit: showMeasurements ? preferredUnit : nil,
            weeklyGoal: Double(weeklyGoal),
            goalUnit: goalUnit.isEmpty ? nil : goalUnit,
            hideWidgets: hideWidgets,
            stacks: Array(selectedStacks),
            recurringPlan: recurringPlan
        )

        store.addActivity(activity)
        dismiss()
    }
}

#Preview {
    NavigationView {
        AddActivityFormView()
    }
    .environmentObject(ActivityStore())
}
