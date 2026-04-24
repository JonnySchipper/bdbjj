import SwiftUI
import UserNotifications

struct HomeView: View {
    @EnvironmentObject private var notificationService: NotificationService
    @State private var notificationMessage = "Enable reminders"

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    hero
                    quickActions
                    programsPreview
                    news
                    whyChooseUs
                }
                .padding(.bottom, 28)
            }
            .background(AppColors.background)
            .navigationTitle("BD BJJ Academy")
        }
    }

    private var hero: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Led by Bruno Dias")
                .font(.headline)
                .foregroundStyle(.white.opacity(0.8))
            Text("Martial arts and summer camp in Clermont for all ages")
                .font(.system(size: 34, weight: .black, design: .rounded))
                .foregroundStyle(.white)
                .fixedSize(horizontal: false, vertical: true)
            Text("Jiu-Jitsu, Taekwondo, Muay Thai, After School, and Summer Camp in a structured environment for every level.")
                .font(.body)
                .foregroundStyle(.white.opacity(0.86))
            HStack(spacing: 12) {
                ActionButton(title: "View Programs", systemImage: "figure.martial.arts") {
                    NotificationCenter.default.post(name: .navigateToPrograms, object: nil)
                }
                Button {
                    NotificationCenter.default.post(name: .navigateToSchedule, object: nil)
                } label: {
                    Label("Today", systemImage: "calendar")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                }
                .buttonStyle(.bordered)
                .tint(.white)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(colors: [AppColors.deepBlue, AppColors.accentGreen], startPoint: .topLeading, endPoint: .bottomTrailing)
                .overlay(alignment: .bottomTrailing) {
                    Image(systemName: "figure.martial.arts")
                        .font(.system(size: 120, weight: .light))
                        .foregroundStyle(.white.opacity(0.15))
                        .padding()
                }
        )
        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
        .padding(.horizontal)
        .padding(.top, 10)
    }

    private var quickActions: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(eyebrow: "Dashboard", title: "Quick actions", subtitle: "Fast paths for prospects and students")
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                QuickActionCard(title: "Schedule Trial", icon: "sparkles", tint: AppColors.accentGreen) {
                    LinkService.openWhatsApp(message: "Hi BD BJJ Academy, I would like to schedule a trial class.")
                }
                QuickActionCard(title: "Talk to Instructor", icon: "message.fill", tint: .blue) {
                    LinkService.openWhatsApp(message: "Hi BD BJJ Academy, I have a question about classes.")
                }
                Button {
                    NotificationCenter.default.post(name: .navigateToSchedule, object: nil)
                } label: {
                    QuickActionContent(title: "See Schedule", icon: "calendar.badge.clock", tint: .orange)
                }
                .buttonStyle(.plain)
                Button {
                    Task {
                        await notificationService.requestAuthorization()
                        notificationMessage = notificationService.authorizationStatus == .authorized ? "Reminders enabled" : "Notifications not enabled"
                    }
                } label: {
                    QuickActionContent(title: notificationMessage, icon: "bell.badge.fill", tint: .purple)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal)
    }

    private var programsPreview: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(eyebrow: "Programs", title: "Featured programs", subtitle: "Where you start depends on you")
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach(AcademyContent.programs) { program in
                        ProgramMiniCard(program: program)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.horizontal, -16)
        }
        .padding(.horizontal)
    }

    private var news: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(eyebrow: "News", title: "Recent updates", subtitle: "Prototype feed for academy news")
            ForEach(AcademyContent.newsItems) { item in
                InfoCard(icon: item.icon, title: item.title, subtitle: item.summary, tint: item.tint)
            }
        }
        .padding(.horizontal)
    }

    private var whyChooseUs: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(eyebrow: "Why choose us", title: "Why Clermont chooses BD BJJ", subtitle: "Training, growth, and real results")
            ForEach(AcademyContent.reasons) { reason in
                VStack(alignment: .leading, spacing: 8) {
                    Label(reason.title, systemImage: reason.icon)
                        .font(.headline)
                        .foregroundStyle(AppColors.deepBlue)
                    Text(reason.body)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(.regularMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            }
        }
        .padding(.horizontal)
    }
}

struct ProgramMiniCard: View {
    let program: Program

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Image(systemName: program.icon)
                .font(.largeTitle)
                .foregroundStyle(program.tint)
            Text(program.name)
                .font(.headline)
            Text(program.subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(4)
            Spacer()
        }
        .padding()
        .frame(width: 210, height: 210, alignment: .leading)
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
    }
}

