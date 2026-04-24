import CoreLocation
import Foundation
import SwiftUI

struct Program: Identifiable, Hashable {
    let id: String
    let name: String
    let subtitle: String
    let description: String
    let benefits: [String]
    let ageGroups: [String]
    let accent: Color
    let systemImage: String
    let sourceURL: URL
}

struct ClassSession: Identifiable, Hashable {
    let id = UUID()
    let day: Weekday
    let time: String
    let title: String
    let program: String
    let ageGroups: [String]
    let level: String
    let room: String

    init(day: Weekday, time: String, title: String, program: String, ageGroup: String, level: String, room: String) {
        self.day = day
        self.time = time
        self.title = title
        self.program = program
        self.ageGroups = [ageGroup]
        self.level = level
        self.room = room
    }
}

enum Weekday: String, CaseIterable, Identifiable {
    case monday = "Monday"
    case tuesday = "Tuesday"
    case wednesday = "Wednesday"
    case thursday = "Thursday"
    case friday = "Friday"
    case saturday = "Saturday"

    var id: String { rawValue }
}

struct GalleryItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let category: String
    let systemImage: String
    let color: Color
}

struct MembershipLink: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let description: String
    let url: URL
    let icon: String
}

struct NewsItem: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let summary: String
    let icon: String
    let tint: Color
}

struct Reason: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let body: String
    let icon: String
}

struct ContactInfo {
    let address: String
    let phone: String
    let displayPhone: String
    let email: String
    let coordinate: CLLocationCoordinate2D
}

struct QuickAction: Identifiable {
    let id = UUID()
    let title: String
    let systemImage: String
    let tint: Color
    let destination: QuickActionDestination
}

enum QuickActionDestination {
    case programs
    case schedule
    case whatsapp
    case contact
}
