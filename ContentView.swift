import SwiftUI

struct ContentView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    var body: some View {
        Group {
            if hasCompletedOnboarding {
                TodaySafetyView()
            } else {
                WelcomeView()
            }
        }
    }
}

#Preview {
    ContentView()
}
