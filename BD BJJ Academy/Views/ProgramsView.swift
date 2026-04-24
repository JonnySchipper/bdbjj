import SwiftUI

struct ProgramsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(AcademyContent.programs) { program in
                        NavigationLink(value: program) {
                            ProgramRow(program: program)
                        }
                    }
                } header: {
                    Text("Choose your path")
                } footer: {
                    Text("Each program is designed with a clear purpose so students train with structure and make real progress.")
                }
            }
            .navigationTitle("Programs")
            .navigationDestination(for: Program.self) { program in
                ProgramDetailView(program: program)
            }
        }
    }
}

struct ProgramDetailView: View {
    let program: Program

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                HeroHeader(title: program.name, subtitle: program.subtitle, systemImage: program.icon)

                InfoSection(title: "Overview", bodyText: program.description)

                InfoSection(title: "Benefits", items: program.benefits)

                HStack(spacing: 12) {
                    Label(program.ageGroups.joined(separator: ", "), systemImage: "person.3.sequence.fill")
                    Label("Structured training", systemImage: "speedometer")
                }
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)

                CTAButton(title: "Schedule Trial") {
                    LinkService.openWhatsApp(message: "Hi BD BJJ Academy, I would like to schedule a trial for \(program.name).")
                }

                Link(destination: program.sourceURL) {
                    Label("Open website", systemImage: "safari")
                }
                .buttonStyle(.bordered)
            }
            .padding()
        }
        .navigationTitle(program.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct ProgramRow: View {
    let program: Program

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: program.icon)
                .font(.title3)
                .foregroundStyle(.white)
                .frame(width: 42, height: 42)
                .background(Color.academyGreen.gradient, in: RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 5) {
                Text(program.name)
                    .font(.headline)
                Text(program.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 5)
    }
}
