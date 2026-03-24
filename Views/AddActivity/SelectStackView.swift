import SwiftUI

struct SelectStackView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var store: ActivityStore
    @Binding var selectedStacks: Set<String>

    @State private var newStackName = ""

    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.ignoresSafeArea()

                VStack(spacing: 20) {
                    // Add New Stack
                    HStack {
                        TextField("Stack name", text: $newStackName)
                            .textFieldStyle(RoundedBorderTextFieldStyle())

                        Button(action: addStack) {
                            Image(systemName: "plus.circle.fill")
                                .font(.title2)
                                .foregroundColor(.black)
                        }
                        .disabled(newStackName.isEmpty)
                    }
                    .padding(.horizontal)
                    .padding(.top)

                    // Existing Stacks
                    if store.stacks.isEmpty {
                        Spacer()

                        VStack(spacing: 12) {
                            Text("📚")
                                .font(.system(size: 60))

                            Text("No stacks yet")
                                .font(.headline)
                                .foregroundColor(.secondary)

                            Text("Create a stack to organize related activities")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                        }
                        .padding()

                        Spacer()
                    } else {
                        List {
                            ForEach(store.stacks, id: \.self) { stack in
                                Button(action: {
                                    toggleStack(stack)
                                }) {
                                    HStack {
                                        Text(stack)
                                            .foregroundColor(.primary)

                                        Spacer()

                                        if selectedStacks.contains(stack) {
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundColor(.black)
                                        } else {
                                            Image(systemName: "circle")
                                                .foregroundColor(.gray)
                                        }
                                    }
                                }
                            }
                            .onDelete(perform: deleteStacks)
                        }
                        .listStyle(.plain)
                    }
                }
            }
            .navigationTitle("Select Stacks")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }

    private func addStack() {
        guard !newStackName.isEmpty else { return }
        store.addStack(newStackName)
        selectedStacks.insert(newStackName)
        newStackName = ""
    }

    private func toggleStack(_ stack: String) {
        if selectedStacks.contains(stack) {
            selectedStacks.remove(stack)
        } else {
            selectedStacks.insert(stack)
        }
    }

    private func deleteStacks(at offsets: IndexSet) {
        for index in offsets {
            let stack = store.stacks[index]
            store.deleteStack(stack)
            selectedStacks.remove(stack)
        }
    }
}

#Preview {
    SelectStackView(selectedStacks: .constant([]))
        .environmentObject(ActivityStore())
}
