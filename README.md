# BD BJJ Academy iOS Prototype

Native SwiftUI prototype for BD BJJ Academy in Clermont, FL. The app mirrors the academy website content and adds mobile-first actions for schedules, WhatsApp, maps, notifications, and membership links.

## Features

- Home dashboard with trial CTAs, program carousel, quick actions, and academy highlights
- Program detail screens for Jiu-Jitsu, Muay Thai, Taekwondo, After School Program, and Summer Camp
- Filterable class schedule using sample data that can later move to Firestore or a JSON feed
- Gallery grid with full-screen placeholder tiles ready for approved academy photos or Instagram imports
- About, instructor bio, membership, contact, Apple Maps, phone, email, WhatsApp, share sheet, and notification permission flows
- Localization-ready string catalog for English, Portuguese, and Spanish
- iOS 17+ SwiftUI target with dark mode-friendly colors

## Open in Xcode

1. Open `BD BJJ Academy.xcodeproj` in Xcode 16 or newer on macOS.
2. Select an iPhone simulator or a connected iPhone running iOS 17+.
3. Build and run the `BD BJJ Academy` scheme.

The current repository does not include Firebase credentials. The prototype keeps content local through `AcademyContent.swift`, with service boundaries ready for Firebase Analytics, Cloud Messaging, Firestore, and Storage.