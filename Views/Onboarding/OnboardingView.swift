import SwiftUI

struct OnboardingView: View {
    @Binding var hasCompletedOnboarding: Bool

    var body: some View {
        ZStack {
            Theme.background.ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer()

                // Letter from creator
                VStack(alignment: .leading, spacing: 16) {
                    Text("👋")
                        .font(.system(size: 60))

                    Text("Welcome to Ananke")
                        .font(.title)
                        .fontWeight(.bold)

                    Text("I built this app to help you track what matters most. Whether it's time spent reading, miles run, or daily habits you want to build - Ananke makes it simple and beautiful.\n\nNo accounts, no subscriptions, just you and your goals.\n\nLet's get started!")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .lineSpacing(6)
                }
                .padding(24)
                .background(Theme.cardBackground)
                .cornerRadius(20)
                .shadow(color: Color.black.opacity(0.05), radius: 10, x: 0, y: 5)
                .padding(.horizontal, 24)

                Spacer()

                // CTA Button
                Button(action: {
                    withAnimation {
                        hasCompletedOnboarding = true
                    }
                }) {
                    Text("Let's Go")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.black)
                        .cornerRadius(16)
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
    }
}

#Preview {
    OnboardingView(hasCompletedOnboarding: .constant(false))
}
