import SwiftUI
import WebKit

struct MoreView: View {
    @EnvironmentObject private var notificationService: NotificationService
    @Environment(\.openURL) private var openURL
    @State private var webDestination: WebDestination?

    var body: some View {
        NavigationStack {
            List {
                Section {
                    aboutCard
                }
                .listRowBackground(Color.clear)

                Section("Membership") {
                    ForEach(AcademyContent.memberships) { item in
                        Button {
                            webDestination = WebDestination(url: item.url)
                        } label: {
                            Label(item.title, systemImage: item.icon)
                        }
                    }
                }

                Section("Contact & location") {
                    AcademyMapView()
                        .listRowInsets(EdgeInsets())
                        .padding(.vertical, 8)
                    Label(AcademyContent.address, systemImage: "mappin.and.ellipse")
                    Button {
                        openURL(AcademyContent.phoneURL)
                    } label: {
                        Label(AcademyContent.displayPhone, systemImage: "phone.fill")
                    }
                    Link(destination: AcademyContent.emailURL) {
                        Label(AcademyContent.email, systemImage: "envelope.fill")
                    }
                    Button {
                        openURL(AcademyContent.whatsAppURL(message: "Hi BD BJJ Academy, I would like to schedule a trial class."))
                    } label: {
                        Label("Message on WhatsApp", systemImage: "message.fill")
                    }
                    Button {
                        openURL(AcademyContent.mapsURL)
                    } label: {
                        Label("Open directions", systemImage: "map.fill")
                    }
                }

                Section("Mobile features") {
                    Button {
                        Task { await notificationService.requestAuthorization() }
                    } label: {
                        Label("Enable class reminders", systemImage: "bell.badge.fill")
                    }
                    Button {
                        webDestination = WebDestination(url: AcademyContent.instagramURL)
                    } label: {
                        Label("Open Instagram", systemImage: "camera.fill")
                    }
                    Label("Offline-ready static pages", systemImage: "wifi.slash")
                    Label("Firebase-ready content service", systemImage: "bolt.horizontal.circle")
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.academyBackground)
            .navigationTitle("More")
            .sheet(item: $webDestination) { destination in
                InAppWebView(url: destination.url)
            }
        }
    }

    private var aboutCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("About Bruno Dias")
                .font(.title2.weight(.bold))
            Text(AcademyContent.instructorBio)
                .foregroundStyle(.secondary)
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                ForEach(AcademyContent.achievements, id: \.self) { achievement in
                    Text(achievement)
                        .font(.caption.weight(.bold))
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity, minHeight: 58)
                        .padding(8)
                        .background(.regularMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
            Text("Why families choose BD BJJ")
                .font(.headline)
            ForEach(AcademyContent.reasons) { reason in
                VStack(alignment: .leading, spacing: 4) {
                    Text(reason.title)
                        .font(.subheadline.weight(.semibold))
                    Text(reason.body)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding()
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

struct InAppWebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        WKWebView()
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        webView.load(URLRequest(url: url))
    }
}

struct WebDestination: Identifiable {
    let id = UUID()
    let url: URL
}
