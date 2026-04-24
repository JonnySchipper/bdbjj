import SwiftUI

@main
struct BDBJJAcademyApp: App {
    @StateObject private var appState = AppState()
    @StateObject private var notificationManager = NotificationManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
                .environmentObject(notificationManager)
                .task {
                    await notificationManager.refreshAuthorizationStatus()
                }
        }
    }
}
