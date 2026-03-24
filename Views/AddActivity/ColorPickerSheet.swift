import SwiftUI

struct ColorPickerSheet: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedColor: Color

    @State private var selectedTab = 0
    @State private var hue: Double = 0.5
    @State private var saturation: Double = 0.5
    @State private var brightness: Double = 0.5
    @State private var opacity: Double = 1.0

    let gridColors: [Color] = Theme.activityColors + [
        Color(hex: "#264653"),
        Color(hex: "#287271"),
        Color(hex: "#8AB17D"),
        Color(hex: "#EFB366"),
        Color(hex: "#E76F51"),
        Color(hex: "#6A4C93"),
        Color(hex: "#1982C4"),
        Color(hex: "#FF6B6B"),
    ]

    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.ignoresSafeArea()

                VStack(spacing: 20) {
                    // Tab Selector
                    Picker("Mode", selection: $selectedTab) {
                        Text("Grid").tag(0)
                        Text("Spectrum").tag(1)
                        Text("Sliders").tag(2)
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    // Color Preview
                    VStack(spacing: 12) {
                        Circle()
                            .fill(selectedColor)
                            .frame(width: 80, height: 80)
                            .overlay(
                                Circle()
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )

                        Text(selectedColor.toHex())
                            .font(.headline)
                            .fontWeight(.medium)
                    }
                    .padding(.vertical)

                    // Picker Content
                    TabView(selection: $selectedTab) {
                        gridPicker
                            .tag(0)

                        spectrumPicker
                            .tag(1)

                        slidersPicker
                            .tag(2)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))

                    // Opacity Slider
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Opacity")
                            .font(.subheadline)
                            .fontWeight(.medium)

                        HStack {
                            Slider(value: $opacity, in: 0...1)
                                .onChange(of: opacity) { _, newValue in
                                    updateColorWithOpacity(newValue)
                                }

                            Text("\(Int(opacity * 100))%")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .frame(width: 50)
                        }
                    }
                    .padding(.horizontal)

                    Spacer()
                }
                .padding(.top)
            }
            .navigationTitle("Color Picker")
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

    private var gridPicker: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 16) {
            ForEach(gridColors, id: \.self) { color in
                Button(action: {
                    selectedColor = color.opacity(opacity)
                }) {
                    Circle()
                        .fill(color)
                        .frame(width: 60, height: 60)
                        .overlay(
                            Circle()
                                .stroke(selectedColor.toHex() == color.toHex() ? Color.black : Color.clear, lineWidth: 3)
                        )
                }
            }
        }
        .padding()
    }

    private var spectrumPicker: some View {
        VStack {
            ColorPicker("Select Color", selection: $selectedColor, supportsOpacity: false)
                .labelsHidden()
                .frame(height: 200)

            Spacer()
        }
        .padding()
    }

    private var slidersPicker: some View {
        VStack(spacing: 20) {
            // RGB Sliders would go here
            // For simplicity, using ColorPicker
            ColorPicker("Custom Color", selection: $selectedColor)
                .padding()

            Text("Hex: \(selectedColor.toHex())")
                .font(.caption)
                .foregroundColor(.secondary)

            Spacer()
        }
        .padding()
    }

    private func updateColorWithOpacity(_ newOpacity: Double) {
        let components = UIColor(selectedColor).cgColor.components ?? [0, 0, 0, 1]
        selectedColor = Color(
            red: components[0],
            green: components[1],
            blue: components[2],
            opacity: newOpacity
        )
    }
}

#Preview {
    ColorPickerSheet(selectedColor: .constant(Color(hex: "#E85D75")))
}
