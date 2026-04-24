import MapKit
import SwiftUI
import UserNotifications

final class AppState: ObservableObject {
    @AppStorage("hasSeenOnboarding") var hasSeenOnboarding = false
}

enum AppTab: String, Hashable {
    case home
    case programs
    case schedule
    case gallery
    case more
}

extension Notification.Name {
    static let navigateToPrograms = Notification.Name("navigateToPrograms")
    static let navigateToSchedule = Notification.Name("navigateToSchedule")
}

@MainActor
final class NotificationService: ObservableObject {
    @Published var authorizationStatus: UNAuthorizationStatus = .notDetermined

    func configurePrototypeCategories() async {
        let trialAction = UNNotificationAction(
            identifier: "SCHEDULE_TRIAL",
            title: "Schedule Trial",
            options: [.foreground]
        )
        let category = UNNotificationCategory(
            identifier: "CLASS_REMINDER",
            actions: [trialAction],
            intentIdentifiers: [],
            options: []
        )
        UNUserNotificationCenter.current().setNotificationCategories([category])
        await refreshAuthorizationStatus()
    }

    func refreshAuthorizationStatus() async {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        authorizationStatus = settings.authorizationStatus
    }

    func requestAuthorization() async {
        do {
            _ = try await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound])
        } catch {
            // Permission errors are non-blocking in the prototype.
        }
        await refreshAuthorizationStatus()
    }

    func scheduleTrialReminder() async {
        let content = UNMutableNotificationContent()
        content.title = "BD BJJ Academy"
        content.body = "Ready to schedule your trial class? Message the team today."
        content.sound = .default
        content.categoryIdentifier = "CLASS_REMINDER"

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 10, repeats: false)
        let request = UNNotificationRequest(identifier: "trial-reminder", content: content, trigger: trigger)
        try? await UNUserNotificationCenter.current().add(request)
    }
}

enum LinkService {
    static func whatsappURL(message: String = "Hi BD BJJ Academy, I would like to schedule a trial class.") -> URL {
        AcademyContent.whatsappURL(message: message)
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

struct AcademyMapView: View {
    private let coordinate = AcademyContent.coordinate

    var body: some View {
        Map(initialPosition: .region(region)) {
            Marker("BD BJJ Academy", coordinate: coordinate)
                .tint(.academyGreen)
        }
        .frame(height: 220)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var region: MKCoordinateRegion {
        MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.015, longitudeDelta: 0.015)
        )
    }
}
