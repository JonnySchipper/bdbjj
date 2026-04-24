import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        Group {
            if appState.hasSeenOnboarding {
                MainTabView()
            } else {
                OnboardingView()
            }
        }
        .tint(.bdGreen)
    }
}

private struct OnboardingView: View {
    @EnvironmentObject private var appState: AppState

    var body: some View {
        ZStack {
            LinearGradient.brandHero
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 24) {
                Spacer()

                Text("BD BJJ Academy")
                    .font(.system(size: 44, weight: .black, design: .rounded))
                    .foregroundStyle(.white)

                Text("Martial arts and summer camp in Clermont for all ages.")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white.opacity(0.9))

                VStack(alignment: .leading, spacing: 12) {
                    Label("Jiu-Jitsu, Muay Thai, Taekwondo, After School, and Summer Camp", systemImage: "checkmark.seal.fill")
                    Label("Portuguese and Spanish friendly", systemImage: "globe.americas.fill")
                    Label("Trial scheduling, WhatsApp, maps, and class reminders", systemImage: "iphone.gen2")
                }
                .font(.headline)
                .foregroundStyle(.white.opacity(0.92))

                Spacer()

                Button {
                    appState.hasSeenOnboarding = true
                } label: {
                    Text("Get Started")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .tint(.white)
                .foregroundStyle(.bdGreen)
            }
            .padding(28)
        }
    }
}

private struct MainTabView: View {
    @State private var selectedTab: AppTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem { Label("Home", systemImage: "house.fill") }
                .tag(AppTab.home)

            ProgramsView()
                .tabItem { Label("Programs", systemImage: "figure.martial.arts") }
                .tag(AppTab.programs)

            ScheduleView()
                .tabItem { Label("Schedule", systemImage: "calendar") }
                .tag(AppTab.schedule)

            GalleryView()
                .tabItem { Label("Gallery", systemImage: "photo.on.rectangle.angled") }
                .tag(AppTab.gallery)

            MoreView()
                .tabItem { Label("More", systemImage: "ellipsis.circle") }
                .tag(AppTab.more)
        }
        .onReceive(NotificationCenter.default.publisher(for: .navigateToPrograms)) { _ in
            selectedTab = .programs
        }
        .onReceive(NotificationCenter.default.publisher(for: .navigateToSchedule)) { _ in
            selectedTab = .schedule
        }
    }
}
