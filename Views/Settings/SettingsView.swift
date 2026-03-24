import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var store: ActivityStore
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = true

    @State private var showingResetConfirmation = false

    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.ignoresSafeArea()

                List {
                    // App Section
                    Section("App") {
                        HStack {
                            Label("Version", systemImage: "info.circle")
                            Spacer()
                            Text("1.0.0")
                                .foregroundColor(.secondary)
                        }

                        Button(action: {
                            hasCompletedOnboarding = false
                        }) {
                            Label("Show Onboarding", systemImage: "hand.wave")
                        }
                    }

                    // Data Section
                    Section("Data") {
                        HStack {
                            Label("Activities", systemImage: "chart.bar")
                            Spacer()
                            Text("\(store.activities.count)")
                                .foregroundColor(.secondary)
                        }

                        HStack {
                            Label("Total Sessions", systemImage: "calendar")
                            Spacer()
                            Text("\(totalSessions)")
                                .foregroundColor(.secondary)
                        }

                        HStack {
                            Label("Stacks", systemImage: "folder")
                            Spacer()
                            Text("\(store.stacks.count)")
                                .foregroundColor(.secondary)
                        }

                        Button(role: .destructive, action: {
                            showingResetConfirmation = true
                        }) {
                            Label("Reset All Data", systemImage: "trash")
                        }
                    }

                    // Customization Section
                    Section("Customization") {
                        Label("Default Widgets", systemImage: "square.stack")
                        Label("Theme", systemImage: "paintbrush")
                    }

                    // About Section
                    Section("About") {
                        Link(destination: URL(string: "https://github.com/ananke-app")!) {
                            Label("GitHub", systemImage: "link")
                        }

                        Label("Privacy Policy", systemImage: "hand.raised")
                        Label("Terms of Service", systemImage: "doc.text")
                    }
                }
                .listStyle(.insetGrouped)
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .alert("Reset All Data", isPresented: $showingResetConfirmation) {
                Button("Cancel", role: .cancel) {}
                Button("Reset", role: .destructive) {
                    resetAllData()
                }
            } message: {
                Text("This will permanently delete all your activities, sessions, and stacks. This action cannot be undone.")
            }
        }
    }

    private var totalSessions: Int {
        store.activities.reduce(0) { $0 + $1.sessions.count }
    }

    private func resetAllData() {
        store.activities.removeAll()
        store.stacks.removeAll()
        UserDefaults.standard.removeObject(forKey: "SavedActivities")
        UserDefaults.standard.removeObject(forKey: "SavedStacks")
    }
}

#Preview {
    SettingsView()
        .environmentObject(ActivityStore())
}
