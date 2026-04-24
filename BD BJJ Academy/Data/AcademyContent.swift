import Foundation
import SwiftUI

enum AcademyContent {
    static let whatsappNumber = "14077586453"
    static let phoneNumber = "3524323111"
    static let displayPhone = "(352) 432-3111"
    static let email = "info@bdbjjacademy.com"
    static let address = "1536 Sunrise Plaza Dr, Ste 104, Clermont, FL 34714"
    static let instagramURL = URL(string: "https://instagram.com/bdbjjacademy")!
    static let websiteURL = URL(string: "https://bdbjjacademy.com")!

    static let quickActions: [QuickAction] = [
        QuickAction(title: "View Programs", systemImage: "figure.martial.arts", tint: .academyGreen, destination: .programs),
        QuickAction(title: "See Schedule", systemImage: "calendar", tint: .academyBlue, destination: .schedule),
        QuickAction(title: "Talk to Instructor", systemImage: "message.fill", tint: .academyGold, destination: .whatsapp),
        QuickAction(title: "Join Now", systemImage: "person.crop.circle.badge.plus", tint: .academyGreen, destination: .contact)
    ]

    static let programs: [Program] = [
        Program(
            id: "jiu-jitsu",
            name: "Jiu-Jitsu",
            subtitle: "Technical growth and real progression",
            description: "Develop real skills, discipline, and confidence through structured jiu-jitsu training in Clermont. Classes support beginners through advanced students with clear coaching and mat-ready fundamentals.",
            benefits: ["Self-defense confidence", "Discipline and focus", "Beginner to advanced pathways", "Kids, teens, adults, and families"],
            ageGroups: ["Kids", "Teens", "Adults", "Families"],
            accent: .academyGreen,
            icon: "figure.martial.arts",
            sourceURL: websiteURL
        ),
        Program(
            id: "muay-thai",
            name: "Muay Thai",
            subtitle: "High-energy striking and conditioning",
            description: "High-intensity training that improves fitness, strength, and mental resilience while teaching practical striking skills in a structured environment.",
            benefits: ["Fitness and stamina", "Striking fundamentals", "Mental resilience", "Stress relief"],
            ageGroups: ["Teens", "Adults"],
            accent: .academyBlue,
            icon: "figure.strengthtraining.traditional",
            sourceURL: websiteURL
        ),
        Program(
            id: "taekwondo",
            name: "Taekwondo",
            subtitle: "Discipline, coordination, and respect",
            description: "A focused martial arts program for students who want to build control, agility, coordination, and strong fundamentals through taekwondo training in Clermont.",
            benefits: ["Coordination", "Respect and self-control", "Agility", "Strong fundamentals"],
            ageGroups: ["Kids", "Teens"],
            accent: .academyGold,
            icon: "figure.taichi",
            sourceURL: websiteURL
        ),
        Program(
            id: "after-school",
            name: "After School Program",
            subtitle: "Active structure after the school day",
            description: "A supervised environment where kids stay active, build discipline, and develop confidence after school with martial arts, homework-friendly structure, and positive coaching.",
            benefits: ["After-school structure", "Confidence", "Active routines", "Positive mentorship"],
            ageGroups: ["Kids"],
            accent: .academyGreen,
            icon: "backpack.fill",
            sourceURL: websiteURL
        ),
        Program(
            id: "summer-camp",
            name: "Summer Camp",
            subtitle: "Training, activities, friends, and fun",
            description: "More than a camp: kids stay active, make friends, and build discipline through training, games, activities, and supervised camp experiences.",
            benefits: ["Active days", "Teamwork", "Supervised activities", "Discipline through play"],
            ageGroups: ["Kids"],
            accent: .academyBlue,
            icon: "sun.max.fill",
            sourceURL: websiteURL
        )
    ]

    static let schedule: [ClassSession] = [
        ClassSession(day: .monday, time: "4:15 PM", title: "Kids Jiu-Jitsu Fundamentals", program: "Jiu-Jitsu", ageGroup: "Kids", room: "Main Mats"),
        ClassSession(day: .monday, time: "6:15 PM", title: "Adult Jiu-Jitsu All Levels", program: "Jiu-Jitsu", ageGroup: "Adults", room: "Main Mats"),
        ClassSession(day: .tuesday, time: "5:00 PM", title: "Taekwondo Youth", program: "Taekwondo", ageGroup: "Kids", room: "Studio"),
        ClassSession(day: .tuesday, time: "7:00 PM", title: "Muay Thai Conditioning", program: "Muay Thai", ageGroup: "Adults", room: "Striking Area"),
        ClassSession(day: .wednesday, time: "4:15 PM", title: "Kids Jiu-Jitsu Fundamentals", program: "Jiu-Jitsu", ageGroup: "Kids", room: "Main Mats"),
        ClassSession(day: .wednesday, time: "6:15 PM", title: "No-Gi Jiu-Jitsu", program: "Jiu-Jitsu", ageGroup: "Teens & Adults", room: "Main Mats"),
        ClassSession(day: .thursday, time: "5:00 PM", title: "Taekwondo Youth", program: "Taekwondo", ageGroup: "Kids", room: "Studio"),
        ClassSession(day: .thursday, time: "7:00 PM", title: "Muay Thai Technique", program: "Muay Thai", ageGroup: "Teens & Adults", room: "Striking Area"),
        ClassSession(day: .friday, time: "5:30 PM", title: "Family Open Mat", program: "Jiu-Jitsu", ageGroup: "Families", room: "Main Mats"),
        ClassSession(day: .saturday, time: "10:00 AM", title: "Competition Team", program: "Jiu-Jitsu", ageGroup: "Teens & Adults", room: "Main Mats")
    ]

    static let gallery: [GalleryItem] = [
        GalleryItem(title: "Kids confidence on the mats", category: "Kids", systemImage: "figure.2.and.child.holdinghands", color: .academyGreen),
        GalleryItem(title: "Adult jiu-jitsu training", category: "Jiu-Jitsu", systemImage: "figure.martial.arts", color: .academyBlue),
        GalleryItem(title: "Women on the mats", category: "Community", systemImage: "person.2.fill", color: .academyGold),
        GalleryItem(title: "No-gi rounds", category: "Jiu-Jitsu", systemImage: "figure.martial.arts", color: .academyBlue),
        GalleryItem(title: "Muay Thai striking", category: "Muay Thai", systemImage: "figure.strengthtraining.traditional", color: .academyGreen),
        GalleryItem(title: "Taekwondo fundamentals", category: "Taekwondo", systemImage: "figure.taichi", color: .academyGold),
        GalleryItem(title: "Summer camp activities", category: "Camp", systemImage: "sun.max.fill", color: .academyBlue),
        GalleryItem(title: "Team moments", category: "Community", systemImage: "camera.fill", color: .academyGreen)
    ]

    static let memberships: [MembershipLink] = [
        MembershipLink(title: "Hold Membership", description: "Need a break? Temporarily place your membership on hold.", url: URL(string: "https://bdbjjacademy.com")!, icon: "pause.circle.fill"),
        MembershipLink(title: "Cancel Membership", description: "Submit a cancellation request if you need to stop your plan.", url: URL(string: "https://bdbjjacademy.com")!, icon: "xmark.circle.fill"),
        MembershipLink(title: "SmartWaiver Forms", description: "Open required academy forms before your first visit.", url: URL(string: "https://www.smartwaiver.com")!, icon: "doc.text.fill")
    ]

    static let newsItems: [NewsItem] = [
        NewsItem(title: "Summer camp interest list", summary: "Families can message the academy to ask about summer camp dates and availability.", icon: "sun.max.fill", tint: .academyGold),
        NewsItem(title: "Trial classes available", summary: "New students can schedule a first visit through WhatsApp from the app.", icon: "sparkles", tint: .academyGreen),
        NewsItem(title: "Bilingual support", summary: "The academy welcomes English, Portuguese, and Spanish-speaking families.", icon: "globe.americas.fill", tint: .academyBlue)
    ]

    static let reasons: [Reason] = [
        Reason(title: "A serious training environment", body: "Clean, organized, and built for real training from the first class.", icon: "checkmark.seal.fill"),
        Reason(title: "Instructors who care", body: "Students receive attention, correction, and guidance instead of getting lost in the room.", icon: "person.2.fill"),
        Reason(title: "Confidence outside the mat", body: "Training builds discipline, respect, focus, and confidence for school, work, and daily life.", icon: "bolt.heart.fill")
    ]

    static let instructorBio = "Bruno Dias began training in martial arts at a young age and has dedicated his life to the discipline ever since. With over 15 years of experience, he has competed at high levels and earned multiple titles throughout his career. Today, he leads BD BJJ Academy alongside a team of instructors, creating a training environment focused on discipline, respect, and real development."

    static let achievements = [
        "2x World Champion",
        "4x Pan American Champion",
        "5x South American Champion",
        "92x IBJJF Open Champion",
        "#1 IBJJF World Ranking - Blue Belt",
        "#1 IBJJF World Ranking - Purple Belt",
        "#1 IBJJF World Ranking - Brown Belt"
    ]

    static let contact = ContactInfo(
        address: address,
        phone: phoneNumber,
        displayPhone: displayPhone,
        email: email,
        coordinate: CLLocationCoordinate2D(latitude: 28.5482, longitude: -81.7586)
    )
    static let coordinate = contact.coordinate
    static let phoneURL = URL(string: "tel://\(phoneNumber)")!
    static let emailURL = URL(string: "mailto:\(email)")!
    static var mapsURL: URL {
        var components = URLComponents(string: "http://maps.apple.com/")!
        components.queryItems = [URLQueryItem(name: "address", value: address)]
        return components.url!
    }

    static let shareText = "BD BJJ Academy in Clermont, FL - Jiu-Jitsu, Muay Thai, Taekwondo, After School, and Summer Camp. \(websiteURL.absoluteString)"

    static func whatsappURL(message: String? = nil) -> URL {
        var components = URLComponents(string: "https://wa.me/\(whatsappNumber)")!
        if let message {
            components.queryItems = [URLQueryItem(name: "text", value: message)]
        }
        return components.url!
    }

    static func shareableScheduleText(_ sessions: [ClassSession]) -> String {
        sessions
            .map { "\($0.day.rawValue) \($0.time) - \($0.title) (\($0.program))" }
            .joined(separator: "\n")
    }
}
