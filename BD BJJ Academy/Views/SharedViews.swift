import SwiftUI

struct BrandGradient: View {
    var body: some View {
        LinearGradient(
            colors: [Color.bdNavy, Color.bdGreen.opacity(0.95)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}

struct SectionHeader: View {
    var eyebrow: String = "BD BJJ"
    let title: String
    var subtitle: String? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(eyebrow.uppercased())
                .font(.caption.weight(.bold))
                .foregroundStyle(Color.bdGreen)
                .tracking(1.4)
            Text(title)
                .font(.title2.weight(.bold))
                .foregroundStyle(.primary)
            if let subtitle {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct ActionButton: View {
    let title: String
    let systemImage: String
    var tint: Color = .bdGreen
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label(title, systemImage: systemImage)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
        }
        .buttonStyle(.borderedProminent)
        .tint(tint)
        .controlSize(.large)
    }
}

struct ContentCard<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        content
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(Color.primary.opacity(0.08))
            }
    }
}

struct ProgramCard: View {
    let program: Program
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            ContentCard {
                VStack(alignment: .leading, spacing: 14) {
                    HStack(alignment: .top) {
                        Image(systemName: program.systemImage)
                            .font(.title2.weight(.bold))
                            .foregroundStyle(Color.bdGreen)
                            .frame(width: 42, height: 42)
                            .background(Color.bdGreen.opacity(0.12), in: Circle())
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(.secondary)
                    }
                    Text(program.name)
                        .font(.title3.weight(.bold))
                        .foregroundStyle(.primary)
                    Text(program.description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(4)
                    FlowLayout(items: program.ageGroups) { item in
                        Text(item)
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(Color.bdNavy.opacity(0.08), in: Capsule())
                    }
                }
            }
        }
        .buttonStyle(.plain)
    }
}

struct QuickActionContent: View {
    let title: String
    let icon: String
    let tint: Color

    var body: some View {
        Label(title, systemImage: icon)
            .font(.headline)
            .foregroundStyle(.primary)
            .frame(maxWidth: .infinity, minHeight: 74, alignment: .leading)
            .padding()
            .background(tint.opacity(0.14), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }
}

struct QuickActionCard: View {
    let title: String
    let icon: String
    let tint: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            QuickActionContent(title: title, icon: icon, tint: tint)
        }
        .buttonStyle(.plain)
    }
}

struct InfoCard: View {
    let icon: String
    let title: String
    let subtitle: String
    let tint: Color

    var body: some View {
        ContentCard {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: icon)
                    .foregroundStyle(tint)
                    .frame(width: 34, height: 34)
                    .background(tint.opacity(0.12), in: Circle())
                VStack(alignment: .leading, spacing: 5) {
                    Text(title)
                        .font(.headline)
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

struct HeroHeader: View {
    let title: String
    let subtitle: String
    let systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Image(systemName: systemImage)
                .font(.system(size: 52, weight: .bold))
                .foregroundStyle(.white)
            Text(title)
                .font(.largeTitle.weight(.black))
                .foregroundStyle(.white)
            Text(subtitle)
                .font(.headline)
                .foregroundStyle(.white.opacity(0.86))
        }
        .padding(24)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(LinearGradient.brandHero)
        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
    }
}

struct InfoSection: View {
    let title: String
    var bodyText: String? = nil
    var items: [String] = []

    var body: some View {
        ContentCard {
            VStack(alignment: .leading, spacing: 12) {
                Text(title)
                    .font(.headline)
                if let bodyText {
                    Text(bodyText)
                        .font(.body)
                        .foregroundStyle(.secondary)
                }
                ForEach(items, id: \.self) { item in
                    Label(item, systemImage: "checkmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

struct CTAButton: View {
    let title: String
    var systemImage: String = "arrow.right.circle.fill"
    let action: () -> Void

    var body: some View {
        ActionButton(title: title, systemImage: systemImage, action: action)
    }
}

struct ScheduleRow: View {
    let item: ClassSession

    var body: some View {
        ContentCard {
            HStack(alignment: .top, spacing: 14) {
                VStack(spacing: 2) {
                    Text(item.day.prefix(3).uppercased())
                        .font(.caption2.weight(.bold))
                        .foregroundStyle(Color.bdGreen)
                    Text(item.time)
                        .font(.caption.weight(.semibold))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                }
                .frame(width: 72)
                .padding(.vertical, 8)
                .background(Color.bdGreen.opacity(0.1), in: RoundedRectangle(cornerRadius: 16))

                VStack(alignment: .leading, spacing: 6) {
                    Text(item.title)
                        .font(.headline)
                    Text("\(item.program) • \(item.ageGroups.joined(separator: ", "))")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Text(item.room)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
            }
        }
    }
}

struct StatPill: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(value)
                .font(.title3.weight(.black))
                .foregroundStyle(Color.bdGreen)
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Color.primary.opacity(0.05), in: RoundedRectangle(cornerRadius: 18))
    }
}

struct FlowLayout<Data: RandomAccessCollection, Content: View>: View where Data.Element: Hashable {
    let items: Data
    let content: (Data.Element) -> Content

    init(items: Data, @ViewBuilder content: @escaping (Data.Element) -> Content) {
        self.items = items
        self.content = content
    }

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 92), spacing: 8)], alignment: .leading, spacing: 8) {
            ForEach(Array(items), id: \.self) { item in
                content(item)
            }
        }
    }
}

extension Color {
    static let bdNavy = Color(red: 0.04, green: 0.11, blue: 0.18)
    static let bdGreen = Color(red: 0.0, green: 0.57, blue: 0.38)
    static let bdSky = Color(red: 0.12, green: 0.48, blue: 0.78)
    static let academyNavy = Color.bdNavy
    static let academyGreen = Color.bdGreen
    static let academyBlue = Color.bdSky
    static let academyGold = Color(red: 0.93, green: 0.74, blue: 0.32)
    static let academyBackground = Color(.systemGroupedBackground)
}

enum AppColors {
    static let background = Color(.systemGroupedBackground)
    static let accentGreen = Color.bdGreen
    static let academyBlue = Color.bdSky
    static let academyGold = Color.academyGold
    static let deepBlue = Color.bdNavy
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.bdGreen.opacity(configuration.isPressed ? 0.75 : 1), in: Capsule())
    }
}

struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(.white.opacity(configuration.isPressed ? 0.14 : 0.22), in: Capsule())
    }
}
