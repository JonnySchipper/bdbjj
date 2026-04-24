import SwiftUI

struct ScheduleView: View {
    @State private var selectedProgram: String = "All"
    @State private var selectedAgeGroup: String = "All"
    @State private var showingShareSheet = false

    private var programs: [String] {
        ["All"] + Array(Set(AcademyContent.schedule.map(\.program))).sorted()
    }

    private var ageGroups: [String] {
        ["All"] + Array(Set(AcademyContent.schedule.flatMap(\.ageGroups))).sorted()
    }

    private var filteredClasses: [ClassSession] {
        AcademyContent.schedule.filter { session in
            (selectedProgram == "All" || session.program == selectedProgram) &&
            (selectedAgeGroup == "All" || session.ageGroups.contains(selectedAgeGroup))
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    SectionHeader(title: "Schedule", subtitle: "Prototype class list with filters for program, day, and age group.")

                    VStack(spacing: 12) {
                        FilterPicker(title: "Program", selection: $selectedProgram, options: programs)
                        FilterPicker(title: "Age", selection: $selectedAgeGroup, options: ageGroups)
                    }

                    VStack(spacing: 12) {
                        ForEach(Weekday.allCases) { day in
                            let sessions = filteredClasses.filter { $0.day == day }
                            if !sessions.isEmpty {
                                ScheduleDaySection(day: day, sessions: sessions)
                            }
                        }
                    }

                    CTAButton(title: "Share Schedule", systemImage: "square.and.arrow.up") {
                        showingShareSheet = true
                    }
                }
                .padding()
            }
            .navigationTitle("Schedule")
            .sheet(isPresented: $showingShareSheet) {
                ShareSheet(items: [AcademyContent.shareableScheduleText(filteredClasses)])
            }
        }
    }
}

private struct FilterPicker: View {
    let title: String
    @Binding var selection: String
    let options: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
            Picker(title, selection: $selection) {
                ForEach(options, id: \.self) { option in
                    Text(option).tag(option)
                }
            }
            .pickerStyle(.segmented)
        }
    }
}

private struct ScheduleDaySection: View {
    let day: Weekday
    let sessions: [ClassSession]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(day.rawValue)
                .font(.headline)
            ForEach(sessions) { session in
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(session.title)
                            .font(.subheadline.weight(.bold))
                        Spacer()
                        Text(session.time)
                            .font(.caption.weight(.semibold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.bdGreen.opacity(0.15), in: Capsule())
                    }
                    Text(session.program)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(session.ageGroups.joined(separator: " • "))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            }
        }
    }
}
