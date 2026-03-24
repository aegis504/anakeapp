import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                TodayView()
                    .tag(0)

                ActivitiesListView()
                    .tag(1)

                TagsView()
                    .tag(2)

                SettingsView()
                    .tag(3)
            }
            .tabViewStyle(.automatic)

            // Custom Tab Bar
            CustomTabBar(selectedTab: $selectedTab)
                .padding(.horizontal)
                .padding(.bottom, 20)
        }
        .background(Theme.background.ignoresSafeArea())
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: Int

    let tabs = [
        ("Today", "clock.fill"),
        ("Activities", "chart.bar.fill"),
        ("Tags", "tag.fill"),
        ("Settings", "gearshape.fill")
    ]

    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<tabs.count, id: \.self) { index in
                Button(action: {
                    selectedTab = index
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: tabs[index].1)
                            .font(.system(size: 20))
                        Text(tabs[index].0)
                            .font(.caption2)
                    }
                    .foregroundColor(selectedTab == index ? .black : .gray)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(
                        selectedTab == index ?
                        Capsule()
                            .fill(Theme.tan)
                            .padding(.horizontal, 8) : nil
                    )
                }
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 8)
        .background(
            Capsule()
                .fill(Theme.cardBackground)
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
        )
    }
}

#Preview {
    MainTabView()
        .environmentObject(ActivityStore())
}
