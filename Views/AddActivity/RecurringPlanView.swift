import SwiftUI

struct RecurringPlanView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var recurringPlan: RecurringPlan?

    @State private var selectedDays: Set<Int> = []
    @State private var remindMe = false
    @State private var reminderTime = Date()
    @State private var showingTimePicker = false

    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {
                        // Day Picker
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Select Days")
                                .font(.headline)

                            DayPicker(selectedDays: $selectedDays)
                        }

                        // Remind Me Toggle
                        if !selectedDays.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Toggle("Remind Me", isOn: $remindMe)
                                    .font(.headline)

                                if remindMe {
                                    Button(action: { showingTimePicker = true }) {
                                        HStack {
                                            Text("Time")
                                                .foregroundColor(.secondary)

                                            Spacer()

                                            Text(timeFormatter.string(from: reminderTime))
                                                .foregroundColor(.primary)

                                            Image(systemName: "chevron.right")
                                                .foregroundColor(.gray)
                                        }
                                        .padding()
                                        .background(Theme.cardBackground)
                                        .cornerRadius(12)
                                    }
                                }
                            }
                            .padding()
                            .background(Theme.cardBackground)
                            .cornerRadius(16)

                            // Remove Button
                            if recurringPlan != nil {
                                Button(action: {
                                    recurringPlan = nil
                                    dismiss()
                                }) {
                                    Text("Remove Recurring Plan")
                                        .font(.headline)
                                        .foregroundColor(.red)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(Theme.cardBackground)
                                        .cornerRadius(12)
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Recurring Plan")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveRecurringPlan()
                    }
                    .disabled(selectedDays.isEmpty)
                }
            }
            .sheet(isPresented: $showingTimePicker) {
                TimePickerSheet(selectedTime: $reminderTime)
            }
            .onAppear {
                if let plan = recurringPlan {
                    selectedDays = plan.days
                    remindMe = plan.remindMe
                    if let time = plan.reminderTime {
                        reminderTime = time
                    }
                }
            }
        }
    }

    private func saveRecurringPlan() {
        recurringPlan = RecurringPlan(
            days: selectedDays,
            remindMe: remindMe,
            reminderTime: remindMe ? reminderTime : nil
        )
        dismiss()
    }

    private var timeFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter
    }
}

struct TimePickerSheet: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedTime: Date

    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.ignoresSafeArea()

                VStack {
                    DatePicker(
                        "Time",
                        selection: $selectedTime,
                        displayedComponents: .hourAndMinute
                    )
                    .datePickerStyle(.wheel)
                    .labelsHidden()

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Select Time")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    RecurringPlanView(recurringPlan: .constant(nil))
}
